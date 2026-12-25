// Статьи BibLaTeX с полями в фигурных скобках, одно поле на строку.
#let records = {
  let records = (:)
  let current = none
  let fields = (:)
  for line in read("../editorial.bib").split("\n").map(it => it.trim()) {
    if line == "" or line.starts-with("%") { continue }
    if current == none {
      let m = line.match(regex("^@article\\{([A-Za-z]+[0-9]{4}[a-z]?),$"))
      assert(m != none, message: line)
      current = m.captures.first()
      assert(not (current in records))
    } else if line == "}" {
      records.insert(current, fields)
      current = none
      fields = (:)
    } else {
      let m = line.match(regex("^([a-z]+)\\s*=\\s*\\{(.+)\\},?$"))
      assert(m != none, message: line)
      let (name, value) = m.captures
      assert(not (name in fields))
      fields.insert(name, value)
    }
  }
  assert(current == none)
  records
}
#let bib-label(key) = label("bib:" + key)
#let bib-labels = records.keys().map(bib-label)
#let mention(key) = (kind: "editorial-citation", key: key)
#let bib-ref(target, loc) = {
  let key = records.keys().find(k => bib-label(k) == target)
  assert(key != none)
  let number = records.keys().position(k => k == key) + 1
  metadata(mention(key))
  link(loc, [\[#number\]])
}

#let mentions(key) = context {
  let hits = query(metadata.where(value: mention(key)))
  let seen = ()
  let pages = ()
  for hit in hits {
    let loc = hit.location()
    let pos = loc.position()
    if pos.page in seen { continue }
    seen.push(pos.page)
    let target = (page: pos.page, x: 0pt, y: calc.max(0pt, pos.y - 16pt))
    pages.push(link(target, str(counter(page).at(loc).first())))
  }
  assert(pages.len() > 0)
  [Цитируется на с.~#pages.join(", ")]
}

#let paper(key) = block(
  width: 100%,
  breakable: false,
  above: 1.3em,
  {
    let item = records.at(key)
    let number = records.keys().position(k => k == key) + 1
    let authors = item
      .author
      .split(" and ")
      .map(name => {
        let (surname, forenames) = name.split(", ")
        let initials = forenames
          .split(" ")
          .map(n => n.first() + ".")
          .join("\u{a0}")
        [#surname~#initials]
      })
    let journal = item.at("shortjournal", default: item.journaltitle)
    if not journal.ends-with(".") { journal += "." }
    let publication = if "date" in item {
      item.date.split("-").rev().join(".") + "."
    } else {
      let range = item.pages.replace("--", "–")
      [#item.year. #strong(item.volume)~(#item.number). С.~#range.]
    }
    let source = if "doi" in item {
      let uri = "https://doi.org/" + item.doi
      link(uri, uri)
    } else {
      link(item.url, item.note)
    }
    set par(first-line-indent: 0pt, leading: .52em)
    grid(
      columns: (2.1em, 1fr),
      strong([\[#number\]]),
      [
        #emph(authors.join(", ")) #item.title. #journal #publication \
        #text(size: 10pt, source) \
        #text(size: 10pt, mentions(key))
      ],
    )
  },
)
