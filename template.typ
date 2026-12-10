#import "@preview/cetz:0.3.4"
#let cetz-canvas = cetz.canvas
#let draw = cetz.draw

// --- Zentrale Basis-URL für interaktive HTML5-Simulationen (GitHub Pages) ---
#let sim-base-url = "https://kallekopfsalat.github.io/pep3-qm-animations"

// --- Farbpalette (Modernes Physik-Lehrbuch) ---
#let col-primary = rgb("#1a365d")   // Tiefes Marineblau
#let col-accent  = rgb("#2b6cb0")   // Akzentblau
#let col-muted   = luma(105)        // Dezentgrau für Header/Footer
#let col-rule    = luma(210)        // Feine Trennlinien

// --- Quantenmechanik-Makros (Typst 0.15) ---
#let ket(x) = $lr(| #x chevron.r)$
#let bra(x) = $lr(chevron.l #x |)$
#let braket(x, y) = $lr(chevron.l #x | #y chevron.r)$
#let ketbra(x, y) = $lr(| #x chevron.r) lr(chevron.l #y |)$
#let expval(x) = $lr(chevron.l #x chevron.r)$
#let op(x) = $hat(#x)$

// --- Verfeinerte Callout-Boxen ---
#let callout(title, color, body) = block(
  width: 100%,
  fill: color.lighten(93%),
  stroke: (
    left: 3pt + color,
    top: 0.5pt + color.lighten(72%),
    right: 0.5pt + color.lighten(72%),
    bottom: 0.5pt + color.lighten(72%),
  ),
  inset: (x: 12pt, y: 9pt),
  radius: (right: 4pt),
  above: 1.1em,
  below: 1.1em,
  breakable: true,
  [
    #block(sticky: true, below: 0.35em)[
      #text(weight: "bold", size: 9.8pt, fill: color.darken(20%))[#title]
    ]
    #body
  ]
)

#let intuition(body) = callout("Physikalische Intuition", rgb("#2b6cb0"), body)
#let definition(title: "Definition / Postulat", body) = callout(title, rgb("#2f855a"), body)
#let herleitung(title: "Mathematische Herleitung", body) = callout(title, rgb("#6b46c1"), body)
#let uebung(title: "Bezug zum Übungsblatt", body) = callout(title, rgb("#c05621"), body)

#let simulation(slug, title, body) = block(
  width: 100%,
  fill: rgb("#ecfeff"),
  stroke: (
    left: 3pt + rgb("#0e7490"),
    top: 0.5pt + rgb("#a5f3fc"),
    right: 0.5pt + rgb("#a5f3fc"),
    bottom: 0.5pt + rgb("#a5f3fc"),
  ),
  inset: (x: 12pt, y: 8.5pt),
  radius: (right: 4pt),
  above: 1.0em,
  below: 1.0em,
  breakable: false,
  [
    #set par(justify: false)
    #grid(
      columns: (1fr, auto),
      column-gutter: 8pt,
      align: (left + horizon, right + horizon),
      [
        #box(
          fill: rgb("#0e7490"),
          inset: (x: 5pt, y: 2pt),
          radius: 3pt,
          text(size: 7.2pt, weight: "bold", fill: white, tracking: 0.06em)[INTERAKTIVE SIMULATION]
        )
        #h(0.45em)
        #text(weight: "bold", size: 9.6pt, fill: rgb("#164e63"))[#title]
      ],
      link(sim-base-url + "/" + slug)[
        #box(
          fill: white,
          stroke: 0.6pt + rgb("#0e7490"),
          inset: (x: 7pt, y: 3pt),
          radius: 3pt,
          text(size: 8.2pt, weight: "bold", fill: rgb("#0e7490"))[Simulation öffnen ↗]
        )
      ]
    )
    #v(0.35em)
    #set text(size: 9.5pt, fill: luma(40))
    #body
  ]
)

// --- CeTZ-Diagramm-Wrapper ---
#let diagram(caption: none, body) = figure(
  block(
    width: 100%,
    inset: 12pt,
    stroke: 0.5pt + col-rule,
    radius: 5pt,
    fill: luma(252),
    align(center, cetz-canvas(length: 1cm, body))
  ),
  caption: caption
)

// --- Haupt-Template ---
#let script_style(
  title: "Experimentalphysik III",
  subtitle: "Quantenmechanik",
  course: "PEP3 · Vorlesungszusammenfassung & Ergänzungsmaterial",
  lecturer: "Prof. Dr. M. Oberthaler",
  semester: "Wintersemester 2026/27",
  institution: "Ergänzungsmaterial zur Vorlesung · B.Sc. Physik",
  version: "v1.16",
  updated: "10.12.2026, 11:33 Uhr",
  author: "",
  body
) = {
  let effective-version = sys.inputs.at("version", default: version)
  let effective-updated = sys.inputs.at("updated", default: updated)
  set text(font: "New Computer Modern", lang: "de", size: 10.5pt, fill: luma(25))
  set par(justify: true, leading: 0.68em, spacing: 1.05em)
  set list(marker: (text(fill: col-accent)[•], text(fill: col-accent.lighten(30%))[–]))
  set enum(numbering: n => text(fill: col-accent, weight: "bold")[#n.])

  show figure.caption: it => {
    set text(size: 9pt, fill: luma(75))
    emph(it)
  }

  // === 1. DECKBLATT ===
  page(margin: 0pt, header: none, footer: none, numbering: none)[
    // Vertikale Akzentleiste links + dezenter Buchrücken-Schriftzug
    #place(top + left, rect(width: 1.35cm, height: 100%, fill: col-primary))
    #place(top + left, dx: 1.35cm, rect(width: 2.5pt, height: 100%, fill: col-accent))
    #place(top + left, dx: 0.25cm, dy: 2.2cm, line(angle: 90deg, length: 4.5cm, stroke: 0.6pt + col-accent.lighten(35%)))
    #place(bottom + left, dx: 0.35cm, dy: -2.2cm, rotate(-90deg, origin: bottom + left)[
      #text(size: 7.5pt, weight: "bold", fill: white.transparentize(45%), tracking: 0.22em)[
        ERGÄNZUNGSMATERIAL · PEP3 · QUANTENMECHANIK
      ]
    ])

    // Dezentes geometrisches Interferenz-Motiv oben rechts
    #place(top + right, dx: 1.4cm, dy: -1.4cm)[
      #cetz-canvas(length: 1cm, {
        import draw: *
        for r in (1.4, 2.2, 3.0, 3.8, 4.6, 5.4) {
          circle((0, 0), radius: r, stroke: 0.65pt + col-accent.lighten(82%))
        }
        for r in (1.8, 2.6, 3.4, 4.2, 5.0) {
          circle((-1.6, -0.9), radius: r, stroke: (thickness: 0.5pt, dash: "dashed", paint: col-primary.lighten(86%)))
        }
      })
    ]

    // Dezente Fußzeilen-Akzentlinie
    #place(bottom + left, dx: 1.35cm, rect(width: 100% - 1.35cm, height: 3pt, fill: col-primary.lighten(85%)))

    #pad(left: 2.7cm, right: 2.1cm, top: 2.5cm, bottom: 2.1cm)[
      // Kopf-Badge & Institution
      #grid(
        columns: (1fr, auto),
        column-gutter: 8pt,
        align: (left + horizon, right + horizon),
        text(size: 7.5pt, weight: "bold", fill: col-accent, tracking: 0.1em)[
          #upper(institution)
        ],
        box(
          fill: col-primary.lighten(92%),
          stroke: 0.6pt + col-accent.lighten(55%),
          inset: (x: 8pt, y: 4pt),
          radius: 3pt,
          text(size: 8pt, weight: "bold", fill: col-primary, tracking: 0.08em)[WS 2026/27]
        )
      )
      #v(0.6em)
      #line(length: 100%, stroke: 0.5pt + col-rule)
      #v(2.1em)

      // Haupttitel-Block
      #text(size: 33pt, weight: "bold", fill: col-primary)[#title]
      #v(0.2em)
      #text(size: 20pt, fill: col-accent)[#subtitle]
      #v(0.85em)
      #stack(
        dir: ltr,
        spacing: 6pt,
        line(length: 5.2cm, stroke: 2.2pt + col-accent),
        line(length: 1.4cm, stroke: 2.2pt + col-primary.lighten(60%)),
        line(length: 0.4cm, stroke: 2.2pt + col-accent.lighten(45%)),
      )
      #v(0.75em)
      #text(size: 11pt, fill: col-muted)[#course]

      #v(2.0em)

      // Gerahmte CeTZ-Grafik: Quantenmechanisches Wellenpaket mit Raster, Fläche & Legende
      #block(
        width: 100%,
        fill: col-primary.lighten(97%),
        stroke: 0.6pt + col-accent.lighten(70%),
        radius: 6pt,
        inset: (x: 12pt, y: 14pt),
      )[
        #align(center)[
          #cetz-canvas(length: 1cm, {
            import draw: *
            let env(x) = calc.exp(-calc.pow(x / 2.35, 2))
            let pts-main = range(0, 181).map(i => {
              let x = -5.8 + i * 11.6 / 180.0
              (x, 1.85 * env(x) * calc.cos(4.8 * x))
            })
            let pts-imag = range(0, 181).map(i => {
              let x = -5.8 + i * 11.6 / 180.0
              (x, 1.85 * env(x) * calc.sin(4.8 * x))
            })
            let pts-top = range(0, 121).map(i => {
              let x = -5.8 + i * 11.6 / 120.0
              (x, 1.85 * env(x))
            })
            let pts-bot = range(0, 121).map(i => {
              let x = -5.8 + i * 11.6 / 120.0
              (x, -1.85 * env(x))
            })
            let pts-prob = range(0, 121).map(i => {
              let x = -5.8 + i * 11.6 / 120.0
              (x, 1.85 * calc.pow(env(x), 2))
            })

            // Dezentes Hintergrundraster
            for gx in (-5, -4, -3, -2, -1, 1, 2, 3, 4, 5) {
              line((gx, -2.1), (gx, 2.2), stroke: 0.35pt + luma(236))
            }
            for gy in (-1.5, -0.75, 0.75, 1.5) {
              line((-6.0, gy), (6.0, gy), stroke: 0.35pt + luma(236))
            }

            // Gefüllte Aufenthaltswahrscheinlichkeitsdichte |psi|^2
            line((-5.8, 0), ..pts-prob, (5.8, 0), close: true, stroke: none, fill: col-accent.lighten(86%))

            // Dezente Achsen
            line((-6.1, 0), (6.1, 0), stroke: 0.6pt + luma(185), mark: (end: ">"))
            line((0, -2.15), (0, 2.3), stroke: 0.6pt + luma(185), mark: (end: ">"))

            // Einhüllende
            line(..pts-top, stroke: (paint: col-accent.lighten(30%), thickness: 0.85pt, dash: "dashed"))
            line(..pts-bot, stroke: (paint: col-accent.lighten(30%), thickness: 0.85pt, dash: "dashed"))

            // Imaginär- & Realteil
            line(..pts-imag, stroke: 0.95pt + col-accent.lighten(35%))
            line(..pts-main, stroke: 1.6pt + col-primary)

            // Beschriftungen
            content((6.1, -0.35), text(size: 8.5pt, fill: col-muted)[$x$], anchor: "east")
            content((0.3, 2.25), text(size: 8.5pt, fill: col-muted)[$psi(x, t)$], anchor: "west")

            // Kompakte Legende oben rechts
            line((3.5, 1.95), (4.05, 1.95), stroke: 1.5pt + col-primary)
            content((4.2, 1.95), text(size: 7.5pt, fill: col-primary)[$"Re" psi$], anchor: "west")
            line((3.5, 1.5), (4.05, 1.5), stroke: 0.95pt + col-accent.lighten(35%))
            content((4.2, 1.5), text(size: 7.5pt, fill: col-accent)[$"Im" psi$], anchor: "west")
            line((3.5, 1.05), (4.05, 1.05), stroke: (paint: col-accent.lighten(30%), thickness: 0.85pt, dash: "dashed"))
            content((4.2, 1.05), text(size: 7.5pt, fill: col-muted)[$plus.minus |psi|$], anchor: "west")
          })
        ]
      ]

      #v(1.1em)

      // Zwei Begleitmaterial-Karten (Website/Simulationen & Cheat-Sheet)
      #grid(
        columns: (1fr, 1fr),
        column-gutter: 12pt,
        block(
          width: 100%,
          fill: luma(250),
          stroke: (top: 2pt + col-accent, rest: 0.5pt + col-rule),
          radius: 4pt,
          inset: (x: 11pt, y: 9.5pt),
        )[
          #text(size: 7.4pt, weight: "bold", fill: col-accent, tracking: 0.08em)[WEBSITE & SIMULATIONEN]
          #v(0.25em)
          #text(size: 8.8pt, fill: luma(40))[
            Aktuelle PDF-Fassung (wird bei neuen Kapiteln automatisch unter demselben Link aktualisiert) & 10 interaktive HTML5-Simulationen:
          ]
          #v(0.3em)
          #link(sim-base-url)[#text(size: 8.3pt, weight: "bold", fill: col-primary)[kallekopfsalat.github.io/pep3-qm-animations ↗]]
        ],
        block(
          width: 100%,
          fill: luma(250),
          stroke: (top: 2pt + rgb("#2f855a"), rest: 0.5pt + col-rule),
          radius: 4pt,
          inset: (x: 11pt, y: 9.5pt),
        )[
          #text(size: 7.4pt, weight: "bold", fill: rgb("#2f855a"), tracking: 0.08em)[FORMEL- & CHEAT-SHEET]
          #v(0.25em)
          #text(size: 8.8pt, fill: luma(40))[
            Kompakte 4-Seiten-Schnellübersicht mit allen zentralen Definitionen, Operatoren, Potentialen und Naturkonstanten für die Übungsblätter:
          ]
          #v(0.3em)
          #link(sim-base-url + "/PEP3_CheatSheet.pdf")[#text(size: 8.3pt, weight: "bold", fill: rgb("#2f855a"))[Cheat-Sheet direkt öffnen (PDF) ↗]]
        ],
      )

      #v(1fr)

      // Metadaten-Box unten
      #block(
        width: 100%,
        fill: luma(248),
        stroke: (left: 3pt + col-accent, top: 1.2pt + col-primary, right: 0.5pt + col-rule, bottom: 0.5pt + col-rule),
        radius: (right: 4pt),
        inset: (x: 14pt, y: 11pt),
      )[
        #grid(
          columns: (auto, 1fr),
          column-gutter: 1.6em,
          row-gutter: 0.6em,
          text(weight: "bold", fill: col-primary)[Bezugsvorlesung:], [PEP3 (#lecturer)],
          text(weight: "bold", fill: col-primary)[Semester:], [#semester],
          text(weight: "bold", fill: col-primary)[Version & Stand:], [#effective-version · aktualisiert am #effective-updated],
          text(weight: "bold", fill: col-primary)[Quellenbasis:], [Vorlesungsnotizen, Demtröder Bd. 3 (Quantenphysik) & Übungsblätter],
        )
      ]

      #v(0.85em)

      // Dezenter Hinweis / Disclaimer
      #block(
        width: 100%,
        inset: (x: 2pt, y: 0pt),
      )[
        #text(size: 7.8pt, fill: luma(115))[
          *Hinweis:* Inoffizielles, privat erstelltes Ergänzungsmaterial auf Grundlage von Vorlesungsnotizen und Fachliteratur, ausgearbeitet unter Zuhilfenahme von KI. Es handelt sich ausdrücklich um kein offizielles Dokument der Universität, der Fakultät oder des Dozenten. Alle Angaben ohne Gewähr – für Klausuren und Übungen sind ausschließlich die offiziellen Vorlesungs- und Übungsunterlagen maßgeblich.
        ]
      ]
    ]
  ]

  // === 2. ÜBERSCHRIFTEN-STYLING & GLEICHUNGSNUMMERIERUNG ===
  set heading(numbering: "1.1")
  set math.equation(numbering: n => {
    let chap = counter(heading).get().at(0, default: 0)
    if chap > 0 { [(#chap.#n)] } else { [(#n)] }
  })

  show heading.where(level: 1): it => {
    if it.numbering != none {
      counter(math.equation).update(0)
      pagebreak(weak: true)
      block(sticky: true, width: 100%, above: 0.5em, below: 1.5em)[
        #text(size: 9pt, weight: "bold", fill: col-accent, tracking: 0.14em)[
          KAPITEL #context counter(heading).display()
        ]
        #v(0.2em)
        #text(size: 20pt, weight: "bold", fill: col-primary)[#it.body]
        #v(0.45em)
        #line(length: 100%, stroke: 1.5pt + col-accent)
      ]
    } else {
      block(sticky: true, width: 100%, below: 1.2em)[
        #text(size: 18pt, weight: "bold", fill: col-primary)[#it.body]
        #v(0.35em)
        #line(length: 100%, stroke: 1pt + col-accent)
      ]
    }
  }

  show heading.where(level: 2): it => {
    block(breakable: false, height: 4.5cm, width: 0pt, above: 1.8em, below: 0pt)
    v(-4.5cm)
    block(sticky: true, width: 100%, above: 0pt, below: 0.8em)[
      #stack(
        spacing: 4pt,
        text(size: 13.5pt, weight: "bold", fill: col-primary)[
          #if it.numbering != none {
            text(fill: col-accent)[#context counter(heading).display()]
            h(0.55em)
          }
          #it.body
        ],
        line(length: 100%, stroke: 0.5pt + col-rule)
      )
    ]
  }

  show heading.where(level: 3): it => {
    block(breakable: false, height: 3.4cm, width: 0pt, above: 1.3em, below: 0pt)
    v(-3.4cm)
    block(sticky: true, width: 100%, above: 0pt, below: 0.5em)[
      #text(size: 11pt, weight: "bold", fill: col-primary.lighten(12%))[
        #if it.numbering != none {
          text(fill: col-muted)[#context counter(heading).display()]
          h(0.45em)
        }
        #it.body
      ]
    ]
  }

  // === 3. INHALTSVERZEICHNIS (römisch nummeriert) ===
  counter(page).update(1)
  page(
    paper: "a4",
    margin: (x: 2.3cm, top: 2.4cm, bottom: 2.3cm),
    numbering: "i",
    header: none,
    footer: context {
      set text(size: 8.5pt, fill: col-muted)
      stack(
        spacing: 4pt,
        line(length: 100%, stroke: 0.4pt + col-rule),
        grid(
          columns: (1fr, auto),
          align(left)[#title · #subtitle],
          align(right)[#counter(page).display("i")],
        )
      )
    }
  )[
    #show outline.entry.where(level: 1): set block(above: 1.1em)
    #show outline.entry.where(level: 1): strong
    #outline(title: [Inhaltsverzeichnis], indent: auto, depth: 3)
  ]

  // === 4. HAUPTTEIL MIT DYNAMISCHEM HEADER & FOOTER ===
  set page(
    paper: "a4",
    margin: (x: 2.3cm, top: 2.6cm, bottom: 2.4cm),
    numbering: "1",
    header-ascent: 28%,
    footer-descent: 32%,
    header: context {
      let cur = here().page()
      let is-chap-start = query(heading.where(level: 1, outlined: true)).any(
        h => h.location().page() == cur
      )
      if not is-chap-start {
        let h1s = query(selector(heading.where(level: 1, outlined: true)).before(here()))
        let h2s = query(selector(heading.where(level: 2, outlined: true)).before(here()))

        let left-txt = if h1s.len() > 0 {
          let h1 = h1s.last()
          let n1 = counter(heading).at(h1.location()).at(0)
          [#n1. #h1.body]
        } else {
          [#title · #subtitle]
        }

        let right-txt = if h2s.len() > 0 and h1s.len() > 0 {
          let h1 = h1s.last()
          let h2 = h2s.last()
          let c1 = counter(heading).at(h1.location()).at(0)
          let c2 = counter(heading).at(h2.location())
          if c2.at(0) == c1 {
            [#c2.map(str).join(".") #h2.body]
          }
        }

        set text(size: 8.5pt, fill: col-muted)
        stack(
          spacing: 5pt,
          grid(
            columns: (1fr, auto),
            gutter: 1em,
            align(left, left-txt),
            align(right, emph(right-txt)),
          ),
          line(length: 100%, stroke: 0.4pt + col-rule)
        )
      }
    },
    footer: context {
      set text(size: 8.5pt, fill: col-muted)
      stack(
        spacing: 5pt,
        line(length: 100%, stroke: 0.4pt + col-rule),
        grid(
          columns: (1fr, auto),
          align(left)[#subtitle #h(0.4em) · #h(0.4em) #semester],
          align(right)[Seite #counter(page).display("1 / 1", both: true)],
        )
      )
    }
  )

  counter(page).update(1)
  body
}