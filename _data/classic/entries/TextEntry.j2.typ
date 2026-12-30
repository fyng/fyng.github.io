{#
  Overrides RenderCV's built-in typst/entries/TextEntry.j2.typ for the `classic` theme.
  A text entry that names .bib files (in _bibliography/, separated by commas) becomes their
  bibliography, formatted by Typst's citation engine with nature-cv.csl. Any other text
  entry is printed as it is.
  "skip-content-area" tells RenderCV not to wrap the section in one block, which could not
  break across pages.
#}
{% if entry.endswith(".bib") %}
#metadata("skip-content-area")
#block(inset: (left: {{ design.entries.side_space }}, right: {{ design.entries.side_space }}))[
  #block(sticky: true, below: {{ design.sections.space_between_regular_entries }} / 2 + {{ design.typography.line_spacing }})[
    #text(fill: {{ design.colors.connections.as_rgb() }})[\* Equal contribution]
  ]
  #set par(leading: {{ design.typography.line_spacing }}, spacing: {{ design.sections.space_between_regular_entries }} / 2 + {{ design.typography.line_spacing }})
  #set grid.cell(breakable: false)
{% set given, family = cv.name.split()[0], cv.name.split()[-1] %}
  // The .bib marks equal contribution on the surname ("Guo*, X. A."); print "Guo, X. A.*".
  #show regex("\\*, \\p{Lu}\\.([\\s-]\\p{Lu}\\.)*"): it => it.text.slice(1) + "*"
  // Only the CV owner's name is bold.
  #show regex("{{ family }}\\*, {{ given[0] }}\\."): text(weight: "bold")[{{ family }}, {{ given[0] }}.\*]
  #show regex("{{ family }}, {{ given[0] }}\\."): set text(weight: "bold")
  // Two fields go by other names in papers.bib: the abbreviated journal, and the website's
  // Preprint badge.
  #let rename(bib) = bib.replace("shortjournal", "journal").replace("abbr={Preprint}", "type={Preprint}")
  // Ten or more authors: the first six, an ellipsis, then the senior authors, who are the
  // last one or as many as the entry's `seniorauthors` says.
  #let shorten(entry) = {
    let senior = entry.match(regex("seniorauthors=\\{(\\d+)\\}"))
    let last = if senior == none { 1 } else { int(senior.captures.first()) }
    entry.replace(regex("(?m)^(\\s*author=)\\{(.*)\\}"), m => {
      let names = m.captures.at(1).split(" and ")
      if names.len() > 9 { names = names.slice(0, 6) + ("{…}",) + names.slice(-last) }
      m.captures.first() + "{" + names.join(" and ") + "}"
    })
  }
  #show regex("… &|…,"): "…"
  #let source(file) = bytes(rename(read(file).split("\n@").map(shorten).join("\n@")))
  #bibliography(
    ({% for file in entry.split(",") %}source("{{ file.strip() }}"), {% endfor %}),
    style: "nature-cv.csl",
    full: true,
    title: none,
  )
]
{% else %}
{{ entry }}
{% endif %}
