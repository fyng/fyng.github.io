{#
  Overrides RenderCV's built-in typst/entries/EducationEntry.j2.typ for the `classic` theme.
  Institution and location share the first line; degree and dates sit under them, slightly
  smaller; topic keywords follow after a small gap:
    Institution                                              City, ST
    PhD Candidate in Area, Summary                     2023 – Present
    Each highlight on a line of its own, without a bullet
    Topics: first, second, third
  `topics` in cv.yml is our own key. The right column is RenderCV's (location, then date).
#}
{% set right = entry.date_and_location_column.splitlines() | select | list %}
#block(
  breakable: false,
  width: 100%,
  below: {{ design.sections.space_between_regular_entries }} + {{ design.typography.line_spacing }},
)[
  #set par(leading: {{ design.typography.line_spacing }}, spacing: {{ design.typography.line_spacing }})
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.4cm,
    row-gutter: {{ design.typography.line_spacing }},
    align: (left, right),
    [#strong[{{ entry.institution }}]], [{{ right[0] }}],
    text(size: 0.94em)[
      {{ entry.degree ~ " in " if entry.degree }}{{ entry.area }}{{ ", " ~ entry.summary if entry.summary }}
{% for line in entry.highlights or [] %}

      {{ line }}
{% endfor %}
    ],
    text(size: 0.94em)[{{ right[1:] | join(" ") }}],
  )
{% if entry.topics %}
  #v(0.35em)
  Topics: {{ entry.topics }}
{% endif %}
]
