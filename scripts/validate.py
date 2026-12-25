"""Проверки двухтомного издания, включая интервалы на контрольной полосе."""
from collections import Counter
import json
from pathlib import Path
import re
import sys
import pymupdf

from build import ROOT, CONFIG


def included():
    folder = ROOT / 'content'
    main = (folder / 'main.typ').read_text()
    return [(folder / name).read_text() for name in
            re.findall(r'#include\s+"([^"]+)"', main)] + [main]


def source():
    bodies = included()
    book = '\n'.join(bodies)
    labels = Counter(re.findall(r'[\])]\s*<([a-z][\w-]*:[\w:.-]+)>', book))
    assert all(v == 1 for v in labels.values()), {k:v for k,v in labels.items() if v != 1}
    defined = set(labels)
    style = (ROOT / 'content/book-style.typ').read_text()
    short = re.findall(r'"(ii:[\w-]+)"\s*:', style)
    assert len(set(short)) == len(short)
    if CONFIG['stage'] == 'final':
        assert set(short) <= defined, set(short) - defined
    refs = set(x.rstrip('.:') for x in re.findall(
        r'@([a-z][\w-]*:[\w:.-]+)', book))
    missing = refs - defined
    if missing:
        print("Unresolved references:", ', '.join(sorted(missing)))
        assert CONFIG['stage'] == 'draft'
    for m in re.finditer(r'@ii:note-\d+-\d+\[', book):
        assert not book[m.end():].startswith('@ii:note-')
    records = json.loads((ROOT / 'corrections.json').read_text())['entries']
    keys = {'id', 'printed_page', 'section', 'place', 'original',
            'corrected', 'reason', 'verified_by'}
    for n, item in enumerate(records, 1):
        assert item.keys() == keys and all(item.values()), item
        assert item["id"] == f'C{n:03}' and item['original'] != item['corrected']
    assert len({tuple(row.values()) for row in records}) == len(records)
    for it in json.loads((ROOT / 'checks/lean-proofs.json').read_text()):
        assert set(it['passages']) <= defined
    print(len(bodies), "texts,", len(refs), "reference targets,",
          len(records), "corrections")


def spacing(page):
    # Две строки перед вторым абзацем, затем сам абзац с отступом.
    rows = [line["spans"][0] for block in page.get_text("dict")["blocks"]
            for line in block.get("lines", []) if line["spans"]]
    i = next(i for i, a in enumerate(rows) if 'Разумеется,' in a['text'])
    a, b, c = [s['origin'] for s in rows[i-2:i+1]]
    regular = b[1] - a[1]
    between = c[1] - b[1]
    assert 12.6 < regular < 13.1 and .45 < between - regular < 1.1
    assert 13.4 < c[0] - b[0] < 14.2
    print(f"Line spacing {regular:.2f} pt, new paragraph {between:.2f} pt")


def check_footnote_placements(doc):
    """Check links in both directions. A formula may split the link rectangle."""
    count = 0
    misplaced = []
    bad_links = []
    for page in doc:
        links = [l for l in page.get_links() if l['kind'] == pymupdf.LINK_GOTO]
        for link in links:
            r = link['from']
            if not (56.9 < r.x0 < 57.5 and 9.5 < r.height < 10.5):
                continue
            count += 1
            if link['page'] != page.number:
                misplaced.append((1+link['page'], 1+page.number))
                continue
            pt = link['to']
            if not any(other['page'] == page.number
                       and abs(other['from'].x0 - pt.x) < 1
                       and abs(other['from'].y0 - pt.y) < 4
                       and abs(other['to'].y - r.y0 + 8) < 2 for other in links):
                bad_links.append((page.number+1, round(pt.x), round(pt.y)))
    print(count, "footnote pairs,", len(misplaced), "on different pages,",
          len(bad_links), "detached markers")
    assert not misplaced and not bad_links, (misplaced, bad_links)
    return count


def check_breaks(doc):
    """The closing paragraph and each short introduction stay with their text."""
    anchors = [
        ('Сходным образом объясняется и блеск', 'линейной подстановке'),
        ('или в развернутом виде', '𝜕2𝑢'),
        ('для соответствующих 𝜑-форм', 'Φ = 𝑐1𝜑1'),
        ('В этом числовом поле имеются четыре единицы', '𝜆 = 0, 1, 2, 3'),
    ]

    def compact(text):
        return re.sub(r'\s|\u00ad', '', text)

    pages = [compact(page.get_text()) for page in doc]
    for start, follow in anchors:
        a, b = map(compact, (start, follow))
        hits = [p for p in pages if a in p]
        assert len(hits) == 1 and b in hits[0].split(a, 1)[1], (start, follow)


def check_item_spacing(doc, toc):
    """Проверить видимые отступы и интервалы по базовым линиям."""
    def rows(page, left=40, right=420):
        by_y = {}
        for block in page.get_text("dict", flags=0)["blocks"]:
            for line in block.get("lines", []):
                for span in line["spans"]:
                    x, y = span["origin"]
                    if left <= x < right and 42 < y < 600 and span["text"].strip():
                        by_y.setdefault(round(y, 2), []).append((x, span["text"]))
        return [(y, sorted(v)) for y, v in sorted(by_y.items())]

    def pitch(lines, anchor, within, after, offset=0, step=0):
        i = next(i for i, (_, v) in enumerate(lines) if
                 any(text.startswith(anchor) for _, text in v))
        (a, v), (b, w), (c, z) = lines[i+step:i+step+3]
        assert abs(b-a-within) < .24 and abs(c-b-after) < .24, (anchor, b-a, c-b)
        assert abs(w[0][0]-v[0][0]-offset) < .15, (anchor, v, w)
        assert abs(z[0][0]-v[0][0]) < .15, (anchor, v, z)
        return v, w

    def section(name):
        return [n-1 for _, t, n in toc if name == t]

    gauss = next(n-1 for level, title, n in toc
                 if level == 2 and title.startswith("Глава I."))
    page = next(doc[i] for i in range(gauss, gauss+5)
                if "Разыскание Цереры" in doc[i].get_text())
    v, w = pitch(rows(page), "Разыскание Цереры", 12.85, 13.40, 13.04)
    assert v[0][1].startswith('1.') and abs(v[1][0]-w[0][0]) < .1
    pitch(rows(doc[section('Оглавление')[0]]), 'О втором томе', 11.55, 16.38)
    first, second = section('Именной указатель')
    pitch(rows(doc[first]), 'Абель', 11.09, 12.52, 12.65)
    pitch(rows(doc[second], right=225), 'Грассман', 10.08, 11.38, 11.5)
    pitch(rows(doc[second], left=225), 'Кристоффель', 10.08, 11.38, 11.5)
    literature = section('Литература к редакционным примечаниям')[0]
    entries = rows(doc[literature], left=65)
    v, _ = pitch(entries, 'Цитируется на с.', 12.3, 21.55, step=-1)
    assert abs(v[0][0]-71.29) < .1
    print("List, contents, name indexes and bibliography spacing checked.")


def check_navigation(doc):
    """Match printed numbers, destination pages and the order of both contents."""
    outline = doc.get_toc(simple=False)
    first, second = [n for level, _, n, _ in outline if level == 1]
    expected = doc[0].rect.width - 17 * 72 / 25.4
    height = doc[0].rect.height
    counts = []
    for lo, hi in [(first, second), (second, len(doc) + 1)]:
        entries = [(p, title, action['to'].y) for level, title, p, action in outline
                   if lo <= p < hi and level > 1]
        contents = next(p for p, title, _ in entries
                        if title in ('Указатель содержания', 'Оглавление'))
        names = next(p for p, title, _ in entries if title == 'Именной указатель')
        until = next((p for p, _, _ in entries if p > contents), hi - 1)
        end = next((p for p, _, _ in entries if p > names), hi - 1)
        rows, people = [], 0
        for n in [*range(contents, until), *range(names, end)]:
            page = doc[n - 1]
            chars = [(ch["c"], (x + u) / 2, (y + v) / 2)
                     for b in page.get_text("rawdict", flags=0)["blocks"]
                     for line in b.get("lines", []) for span in line["spans"]
                     for ch in span["chars"] if ch["c"].isdecimal()
                     for x, y, u, v in [ch["bbox"]]]
            inside = contents <= n < until
            for link in page.get_links():
                if link["kind"] not in (pymupdf.LINK_GOTO, pymupdf.LINK_NAMED):
                    continue
                page_number = link["page"] + 1
                rect = link["from"]
                if inside and abs(rect.x1 - expected) > .3:
                    continue
                if not inside and page_number == names:
                    continue  # Примечание переводчика и обратная ссылка.
                in_link = [(x, c) for c, x, y in chars
                           if rect.x0 < x < rect.x1 and rect.y0 < y < rect.y1]
                if inside:
                    # In a contents row the page is in a separate right-hand
                    # column. The title may contain a number of its own.
                    in_link.sort(reverse=True)
                    assert in_link and rect.x1 - in_link[0][0] < 4, (n, rect)
                    right = []
                    for x, c in in_link:
                        if right and right[-1][0] - x > 6:
                            break
                        right.append((x, c))
                    in_link = reversed(right)
                text = ''.join(c for _, c in in_link)
                assert lo <= page_number < hi, (n, page_number)
                number = page_number - (2 if lo == first else lo - 1)
                assert text == str(number), (n, text, number, rect)
                if inside:
                    # Named destinations provide coordinates in PDF space.
                    y = link["to"].y
                    if link["kind"] == pymupdf.LINK_NAMED:
                        y = height - y
                    rows.append((page_number, y))
                else:
                    people += 1
        targets = [(p, t, y) for p, t, y in entries if p != contents]
        for (page, y), (p, title, top) in zip(rows, targets, strict=True):
            assert p == page and (top == 0 or abs(top - y) < .02), (p, title, y)
        assert people
        counts.append((len(rows), people))
    print("Contents and index links in each volume:", counts)


def check_literature(doc, headings):
    """Match printed numbers, DOI links and links to the actual note lines."""
    section = next(n-1 for d, t, n in headings
                   if t == 'Литература к редакционным примечаниям')
    end = next(n-1 for d, t, n in headings if d == 2 and n-1 > section)
    data = (ROOT / 'editorial.bib').read_text()
    keys = re.findall(r'(?m)^@article\{(\w+),', data)
    sources = re.findall(r'(?m)^  (doi|url) = \{([^{}]+)\}', data)
    assert len(set(keys)) == len(keys) == len(sources) > 0
    body = '\n'.join(included())
    assert re.findall(r'#paper\("(\w+)"\)\s*<bib:\1>', body) == keys
    counts = Counter(re.findall(r'@bib:(\w+)', body))
    assert set(counts) == set(keys)

    def digits(page, rect):
        return ''.join(char['c']
                       for block in page.get_text('rawdict', flags=0)['blocks']
                       for line in block.get('lines', []) for span in line['spans']
                       for char in span['chars'] if char['c'].isdecimal()
                       for x, y, u, v in [char['bbox']]
                       if pymupdf.Point((x+u)/2, (y+v)/2) in rect)

    marks, urls, back = {}, [], []
    for i in range(section, end):
        page = doc[i]
        for x, y, _, _, word, *_ in page.get_text('words'):
            if x < 60 and re.fullmatch(r'\[\d+\]', word):
                marks[int(word[1:-1])] = (i, y)
        previous = None
        for link in page.get_links():
            if link['kind'] == pymupdf.LINK_URI:
                # A change of alphabet may split one link into adjacent rectangles.
                r = link['from']
                if not (previous and link['uri'] == urls[-1]
                        and abs(previous.y0 - r.y0) < .02
                        and abs(previous.x1 - r.x0) < .02):
                    urls.append(link['uri'])
                previous = r
            else:
                index = max(k for k, (p, y) in marks.items()
                            if p == i and y < link['from'].y0)
                n = link['page']
                assert digits(page, link['from']) == doc[n].get_label().split('-')[-1]
                back.append((index, n, link['to'].y))
    assert urls == ['https://doi.org/'+value if kind == 'doi' else value
                    for kind, value in sources]
    assert sorted(marks) == list(range(1, len(keys)+1))
    first = {}
    actual = Counter()
    for i in range(section):
        page = doc[i]
        for link in page.get_links():
            p = link.get('page', -1)
            if not section <= p < end:
                continue
            j = int(digits(page, link['from']))
            target, y = marks[j]
            assert target == p and -2 < y-link['to'].y < 15, (p, y, link)
            actual[keys[j-1]] += 1
            first.setdefault((j, i), link['from'].y0)
    assert actual == counts, (actual, counts)
    assert [(j, i) for j, i, _ in back] == sorted(first)
    for j, i, y in back:
        assert 12 < first[j, i] - y < 25
    print(len(keys), 'editorial sources,', len(back), 'backlinks')


def pages():
    with pymupdf.open(ROOT / CONFIG["output"]) as doc:
        toc = doc.get_toc()
        top = [(s, p) for depth, s, p in toc if depth == 1]
        assert [x[0] for x in top] == ['Том I', 'Том II'] and top[0][1] == 1
        second = top[1][1] - 1
        expected = ['I-i', 'I-ii'] + [f'I-{i-1}' for i in range(2,second)]
        expected += [f'II-{i+1-second}' for i in range(second,len(doc))]
        assert [p.get_label() for p in doc] == expected
        spacing(doc[next(n for d,t,n in toc if t == 'От переводчика') - 1])
        openings = {p-1 for d,_,p in toc if d == 2}
        if CONFIG['stage'] == 'final':
            assert sum(t.startswith("Глава ") for d,t,n in toc if d==2) == 11
            assert sum(t == 'Именной указатель' for d,t,n in toc) == 2
        assert 'Указатель содержания' in doc[next(
            p-1 for _,t,p in toc if t == 'Указатель содержания')].get_text()
        assert 'Оглавление' in doc[second+4].get_text()
        refs = Counter()
        for i,page in enumerate(doc):
            words = page.get_text('words')
            assert not any(w[4].endswith('Раздел') for w in words), i+1
            if i in (0,1,2,3,second-1,second,second+1,second+2,second+3):
                continue
            folio = expected[i].split('-')[-1]
            bottom = [w for w in words if w[1] > 600]
            head = [w for w in words if w[1] < 40]
            if i < second:
                assert not head and len(bottom) == 1, (i+1, head, bottom)
                numbered = bottom
            elif i in openings:
                assert not head and not bottom, (i+1, head, bottom)
                numbered = []
            else:
                assert not bottom and head, (i+1, bottom)
                assert all(22 <= w[1] <= 29 for w in head), (i+1, head)
                numbered = head[-1:] if int(folio) % 2 else head[:1]
            if i < second or i not in openings:
                w, = numbered
                assert w[4] == folio, (i+1, w)
                edge = page.rect.width - w[2] if int(folio) % 2 else w[0]
                assert abs(edge - 17 * 72 / 25.4) < 1, (i+1, edge)
            for w in words:
                assert w[0] >= 45 and w[2] <= page.rect.width-45, (i+1,w)
            for link in page.get_links():
                if link['kind'] in (pymupdf.LINK_GOTO, pymupdf.LINK_NAMED):
                    assert 0 <= link['page'] < len(doc)
                    refs[link['page']] += 1
        assert refs
        if sum(t == 'Именной указатель' for d, t, n in toc) == 2:
            check_navigation(doc)
            assert check_footnote_placements(doc) > 0
            check_breaks(doc)
            check_item_spacing(doc, toc)
            check_literature(doc, toc)
    with pymupdf.open(ROOT / CONFIG['corrections_output']) as doc:
        text = '\n'.join(page.get_text() for page in doc)
        assert '$' not in text, 'Literal math delimiter in the corrections'
        records = json.loads((ROOT / 'corrections.json').read_text())['entries']
        expected_dois = []
        for item in records:
            assert text.count(item['id']) == 1, item['id']
            if 'DOI ' in item['verified_by']:
                doi = item['verified_by'].split('DOI ')[1].rstrip('.')
                expected_dois.append('https://doi.org/'+doi)
        assert [link['uri'] for p in doc for link in p.get_links()
                if link['kind'] == pymupdf.LINK_URI] == expected_dois
        for p in doc:
            assert len(p.get_text('words')) > 4
            bottom = [w for w in p.get_text('words') if w[1] > 600]
            n = p.number + 1
            assert bottom[-1 if n % 2 else 0][4] == str(n), (n, bottom)
            for w in p.get_text('words'):
                assert w[0] > 44 and w[2] < p.rect.width-44, (p.number+1,w)
    print("Page labels, navigation, margins and corrections checked.")


if __name__ == '__main__':
    if '--source' in sys.argv:
        source()
    if '--pdf' in sys.argv:
        pages()
