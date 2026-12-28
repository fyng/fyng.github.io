{#
  Overrides RenderCV's built-in typst/entries/PublicationEntry.j2.typ for the `classic`
  theme: a numbered, run-on citation in Nature style, with venue and year in italics and
  no DOI or URL:
    1. Miller, B. F., Huang, F. & Fan, J. Title. Nat. Commun. 13, 2339 (2022).
  From cv.yml it uses `authors` (given name first; turned into "Surname, I. I." here),
  `title`, `date` (the year), `type` (Preprint and Abstract are marked, Paper is not) and
  `citation_venue` (falls back to `journal`). Values arrive already converted from Markdown
  to Typst, so bold and the equal-contribution star are unwrapped, then put back.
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
{% set kind = {"Preprint": "#strong[Preprint] at ", "Abstract": "#strong[Abstract] in "}.get(entry.type, "") %}
{% set venue = entry.citation_venue or "#emph[" ~ entry.journal ~ "]" %}
+ #block(breakable: false, inset: (bottom: {{ design.sections.space_between_regular_entries }} / 2))[{{ author_list(entry.authors) }} {{ entry.title }}. {{ kind }}{{ venue }} (#emph[{{ (entry.date | string)[:4] }}]).]
