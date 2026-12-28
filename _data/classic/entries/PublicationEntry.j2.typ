{#
  Overrides RenderCV's built-in typst/entries/PublicationEntry.j2.typ for the `classic`
  theme: a numbered, run-on citation in Nature style, with venue and year in italics and
  no DOI or URL:
    1. Miller, B. F., Huang, F. & Fan, J. Title. Nat. Commun. 13, 2339 (2022).
  Each citation is a block of its own, so the list can break between pages but a citation
  cannot. Abstracts and posters are marked after the venue:
    2. Guo, X. A. & Huang, F. Title. J. Clin. Oncol. (Abstract) 44, 11132 (2026).
  From cv.yml it uses `authors` (given name first; turned into "Surname, I. I." here),
  `title`, `date` (the year), `type`, `citation_venue` (falls back to `journal`) and
  `citation_details` (joined by a space if it opens with a bold volume, else by a comma).
  Values arrive already converted from Markdown to Typst, so bold and the
  equal-contribution star are unwrapped, then put back.
#}
{% set star = "#sym.ast.basic" %}
{% set particles = ["de", "del", "della", "der", "den", "di", "du", "la", "le", "van", "von"] %}
{% macro initials(names) %}
{%- for name in names -%}
{%- if not loop.first %} {% endif -%}
{%- if name | length > 1 and name == name | upper and "-" not in name -%}
{{ name | replace(".", "") | list | join(". ") }}.
{%- else -%}
{%- for part in name.split("-") %}{% if not loop.first %}-{% endif %}{{ part[0] }}.{% endfor -%}
{%- endif -%}
{%- endfor -%}
{% endmacro %}
{% macro author(raw) %}
{%- set plain = raw | replace("#strong[", "") | replace("]", "") | replace(star ~ "#h(0pt, weak: true)", "") | replace(star, "") | trim -%}
{%- set words = plain.split() -%}
{%- set n = 2 if words | length > 2 and words[-2] | lower in particles else 1 -%}
{%- set name = words[-n:] | join(" ") ~ (", " ~ initials(words[:-n]) if words | length > n else "") ~ ("\\*" if star in raw else "") -%}
{{ "#strong[" ~ name ~ "]" if "#strong[" in raw else name }}
{%- endmacro %}
{% macro author_list(authors) %}
{%- for raw in authors -%}
{%- if raw == "et al." -%}
{{ " " if not loop.first }}et al.
{%- else -%}
{%- if not loop.first %}{{ " & " if loop.last and loop.previtem != "et al." else ", " }}{% endif -%}
{{ author(raw) }}
{%- endif -%}
{%- endfor -%}
{% endmacro %}
{% set venue = "#emph[" ~ (entry.citation_venue or entry.journal) ~ "]" ~ (" (" ~ entry.type ~ ")" if entry.type else "") %}
{% if entry.citation_details %}
{% set venue = venue ~ (" " if entry.citation_details.startswith("#strong[") else ", ") ~ entry.citation_details %}
{% endif %}
#block(
  breakable: false,
  width: 100%,
  inset: (left: {{ design.entries.side_space }}, right: {{ design.entries.side_space }}),
  below: {{ design.sections.space_between_regular_entries }} / 2 + {{ design.typography.line_spacing }},
)[
  #set par(leading: {{ design.typography.line_spacing }})
  #counter("publication").step()
  #grid(
    columns: (1.4em, 1fr),
    column-gutter: 0.2em,
    align: left,
    context counter("publication").display("1."),
    [{{ author_list(entry.authors) }} {{ entry.title }}. {{ venue }} (#emph[{{ (entry.date | string)[:4] }}]).],
  )
]
