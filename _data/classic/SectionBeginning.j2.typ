{#
  Overrides RenderCV's built-in typst/SectionBeginning.j2.typ for the `classic` theme.
  Difference from the built-in: a section of publications opens with one note on equal
  contribution, so it is not repeated on every entry. "skip-content-area" tells RenderCV
  not to wrap the section in one block, which could not break across pages.
#}
== {{section_title}}
{% if entry_type == "PublicationEntry" %}
#metadata("skip-content-area")
#block(
  sticky: true,
  inset: (left: {{ design.entries.side_space }}),
  below: {{ design.sections.space_between_regular_entries }} / 2 + {{ design.typography.line_spacing }},
)[
  #text(fill: {{ design.colors.connections.as_rgb() }})[\* Equal contribution]
]
{% endif %}
{% if entry_type in ["ReversedNumberedEntry"] %}

#reversed-numbered-entries(
  [
{% endif %}
