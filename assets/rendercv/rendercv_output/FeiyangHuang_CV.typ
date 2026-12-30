// Import the rendercv function and all the refactored components
#import "@preview/rendercv:0.3.0": *

// Apply the rendercv template with custom configuration
#show: rendercv.with(
  name: "Feiyang Huang",
  title: "Feiyang Huang - CV",
  footer: context { [#emph[Feiyang Huang · #str(here().page())\/#str(counter(page).final().first())]] },
  top-note: [ #emph[Updated Dec 2026] ],
  locale-catalog-language: "en",
  text-direction: ltr,
  page-size: "us-letter",
  page-top-margin: 0.55in,
  page-bottom-margin: 0.55in,
  page-left-margin: 0.75in,
  page-right-margin: 0.75in,
  page-show-footer: true,
  page-show-top-note: true,
  colors-body: rgb(22, 24, 29),
  colors-name: rgb(22, 24, 29),
  colors-headline: rgb(112, 116, 128),
  colors-connections: rgb(112, 116, 128),
  colors-section-titles: rgb(31, 78, 121),
  colors-links: rgb(31, 78, 121),
  colors-footer: rgb(150, 150, 150),
  colors-top-note: rgb(150, 150, 150),
  typography-line-spacing: 0.5em,
  typography-alignment: "left",
  typography-date-and-location-column-alignment: right,
  typography-font-family-body: "Libertinus Serif",
  typography-font-family-name: "Libertinus Serif",
  typography-font-family-headline: "Libertinus Serif",
  typography-font-family-connections: "Libertinus Serif",
  typography-font-family-section-titles: "Libertinus Serif",
  typography-font-size-body: 10pt,
  typography-font-size-name: 28pt,
  typography-font-size-headline: 11.5pt,
  typography-font-size-connections: 10pt,
  typography-font-size-section-titles: 1.3em,
  typography-small-caps-name: false,
  typography-small-caps-headline: false,
  typography-small-caps-connections: false,
  typography-small-caps-section-titles: true,
  typography-bold-name: false,
  typography-bold-headline: false,
  typography-bold-connections: false,
  typography-bold-section-titles: false,
  links-underline: false,
  links-show-external-link-icon: false,
  header-alignment: left,
  header-photo-width: 3.5cm,
  header-space-below-name: 0.45cm,
  header-space-below-headline: 0.35cm,
  header-space-below-connections: 0.7cm,
  header-connections-hyperlink: true,
  header-connections-show-icons: true,
  header-connections-display-urls-instead-of-usernames: false,
  header-connections-separator: "",
  header-connections-space-between-connections: 0.45cm,
  section-titles-type: "with_full_line",
  section-titles-line-thickness: 0.4pt,
  section-titles-space-above: 0.45cm,
  section-titles-space-below: 0.2cm,
  sections-allow-page-break: true,
  sections-space-between-text-based-entries: 0.3em,
  sections-space-between-regular-entries: 0.7em,
  entries-date-and-location-width: 3.3cm,
  entries-side-space: 0.2cm,
  entries-space-between-columns: 0.1cm,
  entries-allow-page-break: false,
  entries-short-second-row: false,
  entries-degree-width: 1cm,
  entries-summary-space-left: 0cm,
  entries-summary-space-above: 0cm,
  entries-highlights-bullet:  "•" ,
  entries-highlights-nested-bullet:  "•" ,
  entries-highlights-space-left: 0.15cm,
  entries-highlights-space-above: 0cm,
  entries-highlights-space-between-items: 0cm,
  entries-highlights-space-between-bullet-and-text: 0.5em,
  date: datetime(
    year: 2026,
    month: 12,
    day: 30,
  ),
)

#grid(
  columns: (1fr, auto),
  align: (left + bottom, right + bottom),
  [
= Feiyang Huang
    #headline([PhD Candidate, Computational Biology & Medicine])
  ],
  [
    #set par(spacing: 0.3cm)
    #set text(fill: rgb(112, 116, 128), font: "Libertinus Serif", size: 10pt)
    #text(size: 12pt)[
      #link("mailto:feh4005@med.cornell.edu", icon: false, if-underline: false, if-color: false)[#fa-icon("envelope")]#h(0.3cm)
      #link("https://scholar.google.com/citations?user=MFllmkIAAAAJ", icon: false, if-underline: false, if-color: false)[#fa-icon("graduation-cap")]#h(0.3cm)
      #link("https://orcid.org/0000-0002-7241-1509", icon: false, if-underline: false, if-color: false)[#fa-icon("orcid")]#h(0.3cm)
      #link("https://github.com/fyng", icon: false, if-underline: false, if-color: false)[#fa-icon("github")]#h(0.3cm)
      #link("https://linkedin.com/in/feiyang-huang", icon: false, if-underline: false, if-color: false)[#fa-icon("linkedin")]
    ]

    #connection-with-icon("location-dot")[New York, NY]

    #connection-with-icon("language")[English, Mandarin]

  ],
)
#v(0.35cm)

== Education

#block(
  breakable: false,
  width: 100%,
  below: 0.7em + 0.5em,
)[
  #set par(leading: 0.5em, spacing: 0.5em)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.4cm,
    row-gutter: 0.5em,
    align: (left, right),
    [#strong[Weill Cornell Graduate School of Medical Sciences]], [New York, NY],
    text(size: 0.94em)[
      PhD Candidate in Computational Biology & Medicine, Tri-Institutional PhD Program

      Advised by Wesley Tansey, Memorial Sloan Kettering Cancer Center
    ],
    text(size: 0.94em)[2023 – Present],
  )
  #v(0.35em)
  Topics: EHR foundation model, drug-related adverse events, treatment selection, oncology
]

#block(
  breakable: false,
  width: 100%,
  below: 0.7em + 0.5em,
)[
  #set par(leading: 0.5em, spacing: 0.5em)
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.4cm,
    row-gutter: 0.5em,
    align: (left, right),
    [#strong[Johns Hopkins University]], [Baltimore, MD],
    text(size: 0.94em)[
      BS in Computer Science and Biomedical Engineering, GPA 3.96
    ],
    text(size: 0.94em)[2020 – 2023],
  )
]

== Publications
#metadata("skip-content-area")
#block(
  sticky: true,
  inset: (left: 0.2cm),
  below: 0.7em / 2 + 0.5em,
)[
  #text(fill: rgb(112, 116, 128))[\* Equal contribution]
]

#block(
  breakable: false,
  width: 100%,
  inset: (left: 0.2cm, right: 0.2cm),
  below: 0.7em / 2 + 0.5em,
)[
  #set par(leading: 0.5em)
  #counter("publication").step()
  #grid(
    columns: (1.4em, 1fr),
    column-gutter: 0.2em,
    align: left,
    context counter("publication").display("1."),
    [Bakouny, Z.\*, Guo, X. A.\*, #strong[Huang, F.\*], Mohan, S.\*, Walser, R.\* et al., Tansey, W., Carrot-Zhang, J. & Reznik, E. Population-Scale Precision Safety in Oncology Reveals Clinical and Genetic Determinants of Systemic Therapy Toxicity. #emph[medRxiv] (#emph[2026]).],
  )
]

#block(
  breakable: false,
  width: 100%,
  inset: (left: 0.2cm, right: 0.2cm),
  below: 0.7em / 2 + 0.5em,
)[
  #set par(leading: 0.5em)
  #counter("publication").step()
  #grid(
    columns: (1.4em, 1fr),
    column-gutter: 0.2em,
    align: left,
    context counter("publication").display("1."),
    [Bakouny, Z., Guo, X. A., Walser, R., #strong[Huang, F.] et al. Pan-cancer discovery of clinical and genomic determinants of immune-related adverse events. #emph[J. Clin. Oncol.] (Abstract) #strong[44] (16\_suppl), 11132; ASCO (#emph[2026]).],
  )
]

#block(
  breakable: false,
  width: 100%,
  inset: (left: 0.2cm, right: 0.2cm),
  below: 0.7em / 2 + 0.5em,
)[
  #set par(leading: 0.5em)
  #counter("publication").step()
  #grid(
    columns: (1.4em, 1fr),
    column-gutter: 0.2em,
    align: left,
    context counter("publication").display("1."),
    [Pichotta, K., White, J. B., Quinn, J. F., Markus, A., Tosh, C., De Mathelin, A., Coyne, E., #strong[Huang, F.] & Tansey, W. A Pan-Cancer Ex Vivo Drug Screen Atlas for Functional Precision Oncology. #emph[bioRxiv] (#emph[2026]).],
  )
]

#block(
  breakable: false,
  width: 100%,
  inset: (left: 0.2cm, right: 0.2cm),
  below: 0.7em / 2 + 0.5em,
)[
  #set par(leading: 0.5em)
  #counter("publication").step()
  #grid(
    columns: (1.4em, 1fr),
    column-gutter: 0.2em,
    align: left,
    context counter("publication").display("1."),
    [#strong[Huang, F.] OncoState: Learning patient states from clinical trajectories in cancer. #emph[45th Vincent du Vigneaud Research Symposium] (Poster), Weill Cornell Medicine, New York, NY (#emph[2026]).],
  )
]

#block(
  breakable: false,
  width: 100%,
  inset: (left: 0.2cm, right: 0.2cm),
  below: 0.7em / 2 + 0.5em,
)[
  #set par(leading: 0.5em)
  #counter("publication").step()
  #grid(
    columns: (1.4em, 1fr),
    column-gutter: 0.2em,
    align: left,
    context counter("publication").display("1."),
    [Wu, S., Pejic, B., Roy, S., #strong[Huang, F.] et al. Development of a computational model of SBS scores in critically ill children. #emph[Pediatr. Crit. Care Med.] (Abstract) #strong[25] (11S), e87 (#emph[2024]).],
  )
]

#block(
  breakable: false,
  width: 100%,
  inset: (left: 0.2cm, right: 0.2cm),
  below: 0.7em / 2 + 0.5em,
)[
  #set par(leading: 0.5em)
  #counter("publication").step()
  #grid(
    columns: (1.4em, 1fr),
    column-gutter: 0.2em,
    align: left,
    context counter("publication").display("1."),
    [#strong[Huang, F.] Towards point-of-care internal hemorrhage detection through a syndecan-1 lateral flow assay. #emph[Military Health System Research Symposium] (Poster), Kissimmee, FL (#emph[2022]).],
  )
]

#block(
  breakable: false,
  width: 100%,
  inset: (left: 0.2cm, right: 0.2cm),
  below: 0.7em / 2 + 0.5em,
)[
  #set par(leading: 0.5em)
  #counter("publication").step()
  #grid(
    columns: (1.4em, 1fr),
    column-gutter: 0.2em,
    align: left,
    context counter("publication").display("1."),
    [Miller, B. F., #strong[Huang, F.], Atta, L., Sahoo, A. & Fan, J. Reference-free cell type deconvolution of multi-cellular pixel-resolution spatially resolved transcriptomics data. #emph[Nat. Commun.] #strong[13], 2339 (#emph[2022]).],
  )
]

#block(
  breakable: false,
  width: 100%,
  inset: (left: 0.2cm, right: 0.2cm),
  below: 0.7em / 2 + 0.5em,
)[
  #set par(leading: 0.5em)
  #counter("publication").step()
  #grid(
    columns: (1.4em, 1fr),
    column-gutter: 0.2em,
    align: left,
    context counter("publication").display("1."),
    [Luo, X., Wang, J., Han, Z., Yu, Y., Chen, Z., #strong[Huang, F.] et al., Yu, H. Artificial intelligence-enhanced white-light colonoscopy with attention guidance predicts colorectal cancer invasion depth. #emph[Gastrointest. Endosc.] #strong[94], 627–638 (#emph[2021]).],
  )
]

#block(
  breakable: false,
  width: 100%,
  inset: (left: 0.2cm, right: 0.2cm),
  below: 0.7em / 2 + 0.5em,
)[
  #set par(leading: 0.5em)
  #counter("publication").step()
  #grid(
    columns: (1.4em, 1fr),
    column-gutter: 0.2em,
    align: left,
    context counter("publication").display("1."),
    [Lim, L. J., Wong, S. Y. S., #strong[Huang, F.] et al., Lee, C. G. Roles and regulation of long noncoding RNAs in hepatocellular carcinoma. #emph[Cancer Res.] #strong[79], 5131–5139 (#emph[2019]).],
  )
]

== Patents

#strong[Granted:] US 12,105,099 B2; Methods and devices for quantitatively estimating syndecan-1

#strong[Pending:] US 19\/240,058; Methods and devices for quantitatively estimating thrombomodulin

== Honors and Awards

#regular-entry(
  [
    #strong[NIH DEBUT Challenge, Healthcare Technologies for Low-Resource Settings Prize]

  ],
  [
    2023

  ],
  main-column-second-row: [
  ],
)

#regular-entry(
  [
    #strong[VentureWell e-Fest Prize]

  ],
  [
    2023

  ],
  main-column-second-row: [
  ],
)

== Research Experience

#regular-entry(
  [
    #strong[Memorial Sloan Kettering Cancer Center], PhD Rotations

  ],
  [
    Aug 2023 – May 2024

  ],
  main-column-second-row: [
    - #strong[Tansey Lab]: Bayesian active learning for nominating combination therapies from ex vivo drug screens.

    - #strong[Chodera Lab]: Equivariant graph neural networks for small-molecule property prediction (#link("https://github.com/choderalab/mtenn")[mtenn]).

    - #strong[CMO Innovation Lab]: Computational pipeline for bisulfite- and enzyme-based DNA methylation sequencing of tumors.

    - #strong[Morris Lab]: BERT representation learning from tumor mutation profiles.

  ],
)

#regular-entry(
  [
    #strong[Johns Hopkins University, Fan Lab], Undergraduate Researcher

  ],
  [
    Jan 2021 – May 2023

  ],
  main-column-second-row: [
    - Reference-free deconvolution of spot-based spatial transcriptomics using LDA topic modeling.

    - Quantification of subcellular mRNA polarization using a torque framework.

  ],
)

#regular-entry(
  [
    #strong[Johns Hopkins University, Institute for NanoBioTechnology], Research Intern

  ],
  [
    May 2021 – Aug 2021

  ],
  main-column-second-row: [
    #summary[Microfluidic chip platform for rapid (\<10 min) point-of-care PCR diagnostics.]

  ],
)

#regular-entry(
  [
    #strong[National University of Singapore, Yu Lab], Research Intern

  ],
  [
    Nov 2019 – Dec 2020

  ],
  main-column-second-row: [
    #summary[Lesion invasion depth prediction from endoscopic images using a CNN.]

  ],
)

== Teaching

#regular-entry(
  [
    #strong[Course Assistant, Mathematical Foundations for Computer Science]

  ],
  [
    Fall 2022

  ],
  main-column-second-row: [
    #summary[Johns Hopkins University]

  ],
)

== Work and Entrepreneurship Experience

#regular-entry(
  [
    #strong[DioTeX Diagnostics], Co-Founder

  ],
  [
    Nov 2020 – Aug 2023

  ],
  main-column-second-row: [
    - Developed a lateral flow test for internal hemorrhage.

    - Raised over \$60,000 in nondilutive funding.

  ],
)

#regular-entry(
  [
    #strong[BME Design Team], Team Leader

  ],
  [
    Aug 2022 – May 2023

  ],
  main-column-second-row: [
    - Developed a continuous monitoring solution using accelerometry and vitals for sedative dosage adjustment in the pediatric ICU.

    - Led a team of 7 undergraduates and managed the project.

    - Launched an IRB study to generate a dataset of regular interval, nurse annotated clinical sedation score.

    - Obtained \$100,000 in competitive internal grant funding.

    - Interviewed 20 clinicians for needs discovery.

  ],
)

#regular-entry(
  [
    #strong[Hologic], Software Engineering Intern

  ],
  [
    May 2022 – Aug 2022

  ],
  main-column-second-row: [
    - Built an internal work history search tool and automated release note generation.

  ],
)

== Leadership and Service

#regular-entry(
  [
    #strong[Singapore Students' Association, Johns Hopkins University], President

  ],
  [
    2021 – 2023

  ],
  main-column-second-row: [
  ],
)

#regular-entry(
  [
    #strong[Theta Tau Professional Engineering Fraternity, Johns Hopkins University], Member

  ],
  [
    2020 – 2022

  ],
  main-column-second-row: [
  ],
)

#regular-entry(
  [
    #strong[Singapore Armed Forces], 3rd Sergeant

  ],
  [
    Jan 2018 – Oct 2019

  ],
  main-column-second-row: [
    - Led a detachment of 3 soldiers and co-supervised daily training for 15 soldiers.

  ],
)
