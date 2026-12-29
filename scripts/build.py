"""Assemble the two volumes and verify the actual destinations in the PDF."""
from collections import defaultdict
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import struct
import subprocess
import sys
import tempfile

import pymupdf
from pypdf import PdfReader, PdfWriter
from pypdf.generic import (ArrayObject, FloatObject, NameObject, NullObject,
                           NumberObject, TextStringObject, DictionaryObject)

ROOT = Path(__file__).resolve().parents[1]
SUBSET_TAG = re.compile(r'^[A-Z]{6}\+')
CONFIG = json.loads((ROOT / "config/project.json").read_text())
def book_font_names():
    """PostScript names (OpenType name ID 6) of the font files of the book."""
    names = set()
    for directory in settings()['font_paths']:
        for path in sorted((ROOT/directory).rglob('*')):
            if path.suffix.lower() not in {'.otf', '.ttf'}:
                continue
            data = path.read_bytes()
            for index in range(struct.unpack_from('>H', data, 4)[0]):
                tag, _, table, _ = struct.unpack_from('>4sIII', data,
                                                      12 + 16*index)
                if tag != b'name':
                    continue
                _, count, strings = struct.unpack_from('>3H', data, table)
                for record in range(count):
                    platform, _, _, name_id, length, offset = \
                        struct.unpack_from('>6H', data, table + 6 + 12*record)
                    if name_id == 6:
                        start = table + strings + offset
                        names.add(data[start:start+length].decode(
                            'utf-16-be' if platform in (0, 3) else 'latin-1'))
    if not names:
        raise ValueError('No fonts found in '
                         + ', '.join(settings()['font_paths']))
    return names


def check_fonts(pdf, label):
    """Fail if the PDF has a font outside the book's fonts or a missing
    glyph."""
    allowed = book_font_names()
    found = defaultdict(dict)  # problem -> {PDF page: text set in the font}
    for page in pymupdf.open(pdf):
        number, foreign = page.number + 1, {}
        for _, _, kind, name, _, encoding, *_ in page.get_fonts(full=True):
            name = SUBSET_TAG.sub('', name)
            if kind == 'Type0':  # a composite font's name ends in its encoding
                name = name.removesuffix(f'-{encoding}')
            if name not in allowed:
                foreign[name] = found[f'font {name} is not a book font']
                foreign[name][number] = ''
        text = ''
        for span in page.get_texttrace():
            chars = ''.join(chr(c) if c > 0 else '?'
                            for c, *_ in span['chars'])
            chars = chars.replace('\xad', '-')
            # MuPDF shortens the font names of spans.
            for name, pages in foreign.items():
                if name.startswith(span['font']):
                    pages[number] += chars
            if any(name.startswith(span['font']) for name in allowed):
                for index, (_, glyph, *_) in enumerate(span['chars']):
                    if glyph == 0:
                        context = (text + chars[:index])[-40:]
                        found['no book font has the glyph after '
                              f'"{context}"'][number] = ''
            text += chars
    if found:
        raise ValueError(f'{label}:' + ''.join(
            f'\n  {problem}: ' + ', '.join(
                f'PDF page {page}' + (f' "{sample[:30]}"' if sample else '')
                for page, sample in list(pages.items())[:8]
            ) + (f' and {len(pages) - 8} more pages' if len(pages) > 8
                 else '')
            for problem, pages in found.items()))




def settings():
    return CONFIG


def nodes(root, depth=1):
    ptr = root.get('/First')
    while ptr:
        item = ptr.get_object()
        yield depth, item
        yield from nodes(item, depth + 1)
        ptr = item.get('/Next')


def destination(item):
    if '/A' in item:
        assert item['/A']['/S'] == '/GoTo'
        return item['/A'], NameObject('/D')
    return item, NameObject('/Dest')


def bookmark_text(title):
    """Preserve the mathematical sense of two-dimensional setting in one line."""
    notation = {
        "C3": "C₃", "C4": "C₄", "Cn": "Cₙ",
        "G∞": "G_∞", "K(n−1)": "K⁽ⁿ⁻¹⁾", "KR": "K_R",
        "d s2": "ds²", "ti k": "tᵢₖ",
        "(∂ F∂ x)2+(∂ F∂ y)2+(∂ F∂ z)2−1c2(∂ F∂ t)2=0":
            "(∂F/∂x)² + (∂F/∂y)² + (∂F/∂z)² − (1/c²)(∂F/∂t)² = 0",
        "∂2 F∂ x2+…−1c2∂2 F∂ t2=0":
            "∂²F/∂x² + … − (1/c²)∂²F/∂t² = 0",
    }
    for old, new in notation.items():
        title = title.replace(old, new)
    return title


def write_increment(raw, target, src, writer):
    """Continue Typst's classic xref table for compatibility with PDFKit."""
    original = raw.read_bytes()
    marker = re.search(rb'startxref\s+(\d+)\s+%%EOF\s*$', original)
    previous = int(marker[1])
    assert original.startswith(b'xref', previous)
    trailer = DictionaryObject(src.trailer)
    trailer[NameObject('/Prev')] = NumberObject(previous)
    offsets = {}
    with target.open('wb') as out:
        out.write(original)
        out.write(b'\n')
        for ref in writer.list_objects_in_increment():
            assert ref.generation == 0 and 0 < ref.idnum < trailer['/Size']
            offsets[ref.idnum] = out.tell()
            out.write(f'{ref.idnum} 0 obj\n'.encode('ascii'))
            ref.get_object().write_to_stream(out)
            out.write(b'\nendobj\n')
        assert offsets
        start = out.tell()
        out.write(b'xref\n')
        for index, position in sorted(offsets.items()):
            out.write(f'{index} 1\n{position:010d} 00000 n\r\n'.encode('ascii'))
        out.write(b'trailer\n')
        trailer.write_to_stream(out)
        out.write(f'\nstartxref\n{start}\n%%EOF\n'.encode('ascii'))


def normalize(raw, target, book):
    src = PdfReader(raw)
    writer = PdfWriter(raw, incremental=True)
    page_ids = {p.indirect_reference.idnum: i for i, p in enumerate(src.pages)}
    expected = []
    for depth, item in nodes(writer.root_object['/Outlines']):
        if book:
            title = bookmark_text(str(item['/Title']))
            item[NameObject('/Title')] = TextStringObject(title)
        owner, key = destination(item)
        dest = owner[key]
        if isinstance(dest, str):
            dest = src.named_destinations[dest].dest_array
        assert dest[1] == '/XYZ' and len(dest) == 5
        n = page_ids[dest[0].idnum]
        page = src.pages[n]
        assert page.rotation == 0 and page.cropbox == page.mediabox
        assert float(page.cropbox.left) == 0
        y = float(page.cropbox.top if depth <= 2 else dest[3])
        assert 0 < y <= float(page.cropbox.top) + .01
        owner[key] = ArrayObject([dest[0], NameObject('/XYZ'),
                                 NumberObject(0), FloatObject(y), NullObject()])
        expected.append((depth, str(item['/Title']), n, y))
    if book:
        volumes = [i for depth, name, i, _ in expected if depth == 1]
        assert len(volumes) == 2 and volumes[0] == 0 < volumes[1]
        labels = ArrayObject()
        last = None
        for n, label in enumerate(src.page_labels):
            prefix = "I-" if n < volumes[1] else "II-"
            if n < 2:
                label = ('i', 'ii')[n]
            if not label.isdecimal():
                last = None
                rule = DictionaryObject({NameObject('/P'): TextStringObject(
                    prefix + (label or 'обложка'))})
            else:
                number = int(label)
                if (prefix, number) == last:
                    last = (prefix, number + 1)
                    continue
                rule = DictionaryObject({
                    NameObject('/P'): TextStringObject(prefix),
                    NameObject('/S'): NameObject('/D'),
                    NameObject('/St'): NumberObject(number),
                })
                last = (prefix, number + 1)
            labels.extend([NumberObject(n), rule])
        writer.root_object[NameObject('/PageLabels')] = DictionaryObject({
            NameObject('/Nums'): labels,
        })
    write_increment(raw, target, src, writer)
    result = PdfReader(target)
    assert '/OpenAction' not in result.root_object
    assert len(result.pages) == len(src.pages)
    for old, new in zip(src.pages, result.pages, strict=True):
        assert old.mediabox == new.mediabox and old.rotation == new.rotation
        assert old.get_contents().get_data() == new.get_contents().get_data()
    items = list(nodes(result.root_object['/Outlines']))
    for (depth, item), (d, name, n, y) in zip(items, expected, strict=True):
        assert depth == d and str(item['/Title']) == name
        holder, key = destination(item)
        dest = holder[key]
        assert len(dest) == 5 and dest[1] == '/XYZ'
        assert dest[2] == 0 and isinstance(dest[4], NullObject)
        assert abs(float(dest[3]) - y) < .02
        assert dest[0].idnum == result.pages[n].indirect_reference.idnum
    check_fonts(target, target.name)
    with pymupdf.open(target) as pdf:
        assert [x[:3] for x in pdf.get_toc()] == [
            [d, name, n + 1] for d, name, n, y in expected]
        for page in pdf:
            assert not page.get_images(), page.number
            assert page.get_text().strip() or page.get_drawings(), page.number
            for link in page.get_links():
                if link['kind'] in (pymupdf.LINK_GOTO, pymupdf.LINK_NAMED):
                    assert 0 <= link['page'] < len(pdf)
        print(f'{len(pdf)} pages, {len(expected)} bookmarks, '
              f'{sum(len(p.get_links()) for p in pdf)} links')


def build(book=True):
    key = '' if book else 'corrections_'
    target = ROOT / CONFIG[key + 'output']
    target.parent.mkdir(exist_ok=True, parents=True)
    temp_root = os.getenv('BOOK_CACHE', target.parent / '.cache')
    Path(temp_root).mkdir(exist_ok=True, parents=True)
    with tempfile.TemporaryDirectory(dir=temp_root) as tmp:
        raw = Path(tmp) / 'text.pdf'
        pdf = Path(tmp) / 'verified.pdf'
        cmd = ['typst', 'compile', '--root', '.', '--ignore-system-fonts',
               '--font-path', 'assets/fonts', '--input', 'stage='+CONFIG['stage'],
               CONFIG[key + 'entry'], raw]
        run = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True)
        # Typst also reports package download progress on standard error.
        sys.stderr.write(run.stderr)
        if run.returncode or re.search(r'^\s*(?:warning|error):', run.stderr, re.M):
            sys.exit(run.returncode or 1)
        normalize(raw, pdf, book)
        staging = target.with_suffix('.partial')
        shutil.copyfile(pdf, staging)
        staging.replace(target)


if __name__ == '__main__':
    build('--corrections' not in sys.argv)
