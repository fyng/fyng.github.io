{#
  Overrides RenderCV's built-in typst/SectionBeginning.j2.typ for the `classic` theme.
  Difference from the built-in: a section of publications opens with one note that covers
  equal contribution and entry types, so neither is repeated on every entry.
#}
== {{section_title}}
{% if entry_type == "PublicationEntry" %}
#block(inset: (bottom: {{ design.sections.space_between_regular_entries }} / 2))[
  #text(fill: {{ design.colors.connections.as_rgb() }})[\* Equal contribution. Peer-reviewed papers unless marked as a preprint or an abstract.]
]
{% endif %}
{% if entry_type in ["ReversedNumberedEntry"] %}

#reversed-numbered-entries(
  [
{% endif %}
