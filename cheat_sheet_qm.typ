// Luftige, ruhige Formel-Referenz für Experimentalphysik III (Kap. 1–4)
// Kompiliert direkt mit Typst 0.15 (keine externen Pakete erforderlich)

#let col-primary = rgb("#1a365d")
#let col-accent  = rgb("#2b6cb0")
#let col-muted   = luma(100)
#let col-rule    = luma(215)

// Quantenmechanik-Makros (Typst 0.15)
#let ket(x) = $lr(| #x chevron.r)$
#let bra(x) = $lr(chevron.l #x |)$
#let braket(x, y) = $lr(chevron.l #x | #y chevron.r)$
#let ketbra(x, y) = $lr(| #x chevron.r) lr(chevron.l #y |)$
#let expval(x) = $lr(chevron.l #x chevron.r)$

#set page(
  paper: "a4",
  margin: (x: 1.7cm, top: 1.7cm, bottom: 1.7cm),
  header: context {
    if here().page() > 1 {
      set text(size: 8pt, fill: col-muted)
      stack(
        spacing: 4pt,
        grid(
          columns: (1fr, auto),
          align(left)[Experimentalphysik III – Quantenmechanik],
          align(right)[_Schnellübersicht & Formel-Referenz (Kap. 1–4)_],
        ),
        line(length: 100%, stroke: 0.4pt + col-rule),
      )
    }
  },
  footer: context {
    set text(size: 8pt, fill: col-muted)
    stack(
      spacing: 4pt,
      line(length: 100%, stroke: 0.4pt + col-rule),
      grid(
        columns: (1fr, auto),
        align(left)[PEP3 · WS 2026/27 · Prof. M. Oberthaler],
        align(right)[Seite #counter(page).display("1 / 1", both: true)],
      ),
    )
  },
)

#set text(font: "New Computer Modern", lang: "de", size: 9.2pt, fill: luma(25))
#set par(leading: 0.72em, spacing: 0.75em, justify: false)
#set list(indent: 0.3em, body-indent: 0.55em, spacing: 0.6em, marker: text(fill: col-accent)[•])

#let sec(num, title) = {
  v(0.95em)
  block(sticky: true, width: 100%, below: 0.55em)[
    #text(size: 11pt, weight: "bold", fill: col-primary)[
      #text(fill: col-accent)[#num.] #h(0.25em) #title
    ]
    #v(-0.4em)
    #line(length: 100%, stroke: 0.9pt + col-accent)
  ]
}

#let th(body) = text(fill: white, weight: "bold", size: 8.6pt, body)

#let ftable(..rows) = table(
  columns: (4.1cm, 1fr),
  stroke: (x: none, y: 0.45pt + col-rule),
  inset: (x: 7pt, y: 6pt),
  align: (left + top, left + top),
  fill: (_, y) => if calc.odd(y) { luma(251) } else { white },
  ..rows,
)

#let topic(title, note: none) = {
  text(weight: "bold", fill: col-primary)[#title]
  if note != none {
    linebreak()
    text(size: 8.2pt, fill: col-muted)[#note]
  }
}

// ============================================================================
// KOPFBANNER
// ============================================================================

#block(
  width: 100%,
  fill: col-primary,
  inset: (x: 14pt, y: 10pt),
  radius: 5pt,
)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    align: horizon,
    [
      #text(size: 14.5pt, weight: "bold", fill: white)[Experimentalphysik III – Quantenmechanik] \
      #v(0.15em)
      #text(size: 8.6pt, fill: luma(220))[Schnellübersicht & Formel-Referenz für Übungen (Kap. 1–4)]
    ],
    align(right)[
      #text(size: 8.6pt, fill: luma(215))[PEP3 · WS 2026/27 \ Prof. Dr. M. Oberthaler]
    ],
  )
]

// ============================================================================
// 1. GRUNDBEGRIFFE
// ============================================================================

#sec("1", "Grundbegriffe: Zustand, Basis, Darstellung & Operator (Kap. 1–3)")

#table(
  columns: (3.2cm, 2.7cm, 1fr, 5.25cm),
  stroke: (x: none, y: 0.45pt + col-rule),
  inset: (x: 6pt, y: 5.5pt),
  align: (left + top, left + top, left + top, left + top),
  fill: (_, y) => if y == 0 { col-primary } else if calc.odd(y) { luma(251) } else { white },
  table.header(
    th[Begriff],
    th[Notation],
    th[Physikalische Bedeutung],
    th[Zentrale Relation],
  ),
  [*Zustand (Ket)*],
  [$ket(psi) in cal(H)$],
  [Normierter Vektor im Hilbertraum; basisunabhängige Systeminfo.],
  [$braket(psi, psi) = 1$ \ $ket(psi) = c_1 ket(psi_1) + c_2 ket(psi_2)$],

  [*Orthonormalbasis*],
  [${ket(alpha_i)}$, \ ${ket(x)}, {ket(k)}$],
  [Vollständiges System sich ausschließender Messzustände.],
  [$braket(alpha_i, alpha_j) = delta_(i j)$ \ $braket(x, x') = delta(x - x')$],

  [*Darstellung*],
  [$c_i$, $psi(x)$, $tilde(psi)(k)$],
  [Koordinaten von $ket(psi)$ in gewählter Basis (z. B. Ort/Impuls).],
  [$c_i = braket(alpha_i, psi)$ \ $psi(x) = braket(x, psi)$, $quad tilde(psi)(k) = braket(k, psi)$],

  [*Skalarprodukt*],
  [$braket(alpha, beta) in bb(C)$],
  [Überlapp zweier Zustände (linear im Ket, antilinear im Bra).],
  [$braket(alpha, beta) = braket(beta, alpha)^*$ \ $braket(alpha, c_1 beta + c_2 gamma) = c_1 braket(alpha, beta) + c_2 braket(alpha, gamma)$],

  [*Bornsche Regel*],
  [$P(alpha_i)$, $d P(x)$],
  [Messwahrscheinlichkeit bzw. -dichte als Betragsquadrat.],
  [$P(alpha_i) = |braket(alpha_i, psi)|^2 = |c_i|^2$ \ $d P(x) = |psi(x)|^2 thin d x$],

  [*Operator*],
  [$hat(A), hat(x), hat(p), hat(T)$],
  [Lineare Abbildung auf $cal(H)$: Observable oder Transformation.],
  [$hat(A) ket(psi) = ket(psi')$ \ $hat(T)^dagger hat(T) = bb(1)$ (unitär)],

  [*Eigenwertproblem*],
  [$ket(a_n)$, $a_n$],
  [Zustand mit scharfem Messwert $a_n$ (Varianz $= 0$).],
  [$hat(A) ket(a_n) = a_n ket(a_n)$ \ $hat(p) ket(k) = planck k ket(k)$],

  [*Vollständigkeit*],
  [$bb(1)$ (Eins-Op.)],
  [Projektorenzerlegung; Werkzeug für jeden Basiswechsel.],
  [$bb(1) = sum_i ketbra(alpha_i, alpha_i) = integral_(-oo)^oo d x thin ketbra(x, x)$],
)

// ============================================================================
// 2. DISKRET VS. KONTINUIERLICH & DARSTELLUNGEN
// ============================================================================

#sec("2", "Diskret vs. Kontinuierlich sowie Orts- & Impulsdarstellung (Kap. 1.6, 2.4–2.6, 3.2)")

#table(
  columns: (3.0cm, 1fr, 1fr),
  stroke: (x: none, y: 0.45pt + col-rule),
  inset: (x: 6.5pt, y: 5.5pt),
  align: (left + top, left + top, left + top),
  fill: (_, y) => if y == 0 { col-primary } else if calc.odd(y) { luma(251) } else { white },
  table.header(
    th[Eigenschaft],
    th[Diskretes System (z. B. Qubit, $N = 2$)],
    th[Kontinuierliche Basis (Ort $x$ / Impuls $k$, $p = planck k$)],
  ),
  [*Entwicklung*],
  [$ket(psi) = sum_(n=1)^N c_n ket(alpha_n)$ mit $c_n = braket(alpha_n, psi)$],
  [$ket(psi) = integral_(-oo)^oo d x' thin psi(x') ket(x') = integral_(-oo)^oo d k' thin tilde(psi)(k') ket(k')$],

  [*Skalarprodukt*],
  [$braket(psi_1, psi_2) = sum_(n=1)^N c_(1, n)^* c_(2, n)$],
  [$braket(psi_1, psi_2) = integral d x thin psi_1^* (x) psi_2 (x) = integral d k thin tilde(psi)_1^* (k) tilde(psi)_2 (k)$],

  [*Basiswechsel*],
  [Unitäre $N times N$-Matrix $U_(i j) = braket(b_i, a_j)$],
  [$braket(x, k) = 1 / sqrt(2 pi) e^(i k x)$, $quad braket(x, p) = 1 / sqrt(2 pi planck) e^(i p x / planck)$],
)

#v(0.5em)

#table(
  columns: (3.0cm, 1fr, 1fr),
  stroke: (x: none, y: 0.45pt + col-rule),
  inset: (x: 6.5pt, y: 5.5pt),
  align: (left + top, left + top, left + top),
  fill: (_, y) => if y == 0 { col-primary } else if calc.odd(y) { luma(251) } else { white },
  table.header(
    th[Aspekt],
    th[Ortsdarstellung ($psi(x) = braket(x, psi)$)],
    th[Impulsdarstellung ($tilde(psi)(k) = braket(k, psi)$, $p = planck k$)],
  ),
  [*Fourier-Wechsel*],
  [$psi(x) = 1 / sqrt(2 pi) integral_(-oo)^oo d k thin tilde(psi)(k) e^(i k x)$],
  [$tilde(psi)(k) = 1 / sqrt(2 pi) integral_(-oo)^oo d x thin psi(x) e^(-i k x)$],

  [*Normierung*],
  [$d P(x) = |psi(x)|^2 d x$, $quad integral_(-oo)^oo |psi(x)|^2 d x = 1$],
  [$d P(k) = |tilde(psi)(k)|^2 d k$, $quad integral_(-oo)^oo |tilde(psi)(k)|^2 d k = 1$],

  [*Operatoren*],
  [$hat(x) -> x dot$, $quad hat(p) -> -i planck partial / (partial x)$],
  [$hat(x) -> i partial / (partial k) = i planck partial / (partial p)$, $quad hat(p) -> planck k dot = p dot$],

  [*Kin. Energie*],
  [$hat(T) = - planck^2 / (2 m) partial^2 / (partial x^2)$],
  [$hat(T) = (planck^2 k^2) / (2 m) = p^2 / (2 m)$],
)

// ============================================================================
// 3. ZWEIZUSTANDSSYSTEME
// ============================================================================

#sec("3", "Zweizustandssysteme: Blochkugel, MZI, Polarisation & BB84 (Kap. 1.4–1.10)")

#ftable(
  topic("Blochkugel & Phase", note: $theta in [0, pi], phi.alt in [0, 2 pi)$),
  [
    $ket(psi) = cos(theta / 2) ket(arrow.t) + sin(theta / 2) e^(i phi.alt) ket(arrow.b)$, $quad arrow(r) = (sin theta cos phi.alt, sin theta sin phi.alt, cos theta)^top$, $quad P(arrow.t) = 1 / 2 (1 + r_z) = cos^2(theta / 2)$ \
    Globale Phase $e^(i phi.alt_g)$ unmessbar; relative Phase $phi.alt$ bestimmt Interferenz; orthogonale Zustände liegen antipodal ($arrow(r)_beta = -arrow(r)_alpha$).
  ],

  topic("Polarisationsbasen", note: [Übergangswkt. zwischen Basen $= 1/2$]),
  [
    $ket(H)_+, ket(V)_+$; $quad ket(V)_times = 1 / sqrt(2) (ket(H)_+ + ket(V)_+)$, $quad ket(H)_times = 1 / sqrt(2) (ket(H)_+ - ket(V)_+)$ \
    $ket(R) = 1 / sqrt(2) (ket(H)_+ - i ket(V)_+)$, $quad ket(L) = 1 / sqrt(2) (ket(H)_+ + i ket(V)_+)$
  ],

  topic("MZI & Strahlteiler", note: [Basis $ket(arrow.t) <-> vec(1, 0), ket(arrow.b) <-> vec(0, 1)$]),
  [
    $hat(T)_S = mat(sqrt(T), i sqrt(R); i sqrt(R), sqrt(T)) limits(=)^"50:50" 1 / sqrt(2) mat(1, i; i, 1)$, $quad hat(T)_"PHASE" = mat(e^(i phi.alt), 0; 0, 1)$, $quad hat(T)_M = mat(0, 1; 1, 0)$ \
    Ausgang für $ket(arrow.t)$ mit $phi.alt = (2 pi) / lambda (n - 1) d$: $quad P(D_1) = cos^2(phi.alt / 2) = 1 / 2 (1 + cos phi.alt)$, $quad P(D_2) = sin^2(phi.alt / 2) = 1 / 2 (1 - cos phi.alt)$
  ],

  topic("Wellenplatten & BB84", note: [$phi.alt = (2 pi) / lambda (n_l - n_s) d$]),
  [
    Verzögerungsplatte: $hat(M)(phi.alt) = "diag"(1, e^(i phi.alt))$, $quad hat(M)_(lambda / 4) = "diag"(1, i)$, $quad hat(M)_(lambda / 2) = "diag"(1, -1)$ \
    *BB84:* No-Cloning-Theorem; volle Intercept-Resend-Attacke liefert $"QBER" = 1 / 2 dot 1 / 2 = 25 thin %$.
  ],
)

// ============================================================================
// 4. MATERIEWELLEN, GAUSSPAKET, BEUGUNG & PHOTONEN
// ============================================================================

#sec("4", "Materiewellen, Gaußpaket, Beugung & Photonen (Kap. 1 & 2)")

#ftable(
  topic("De-Broglie & Dispersion", note: [nichtrelativistisch vs. relativistisch]),
  [
    $arrow(p) = planck arrow(k)_"dB"$, $quad lambda_"dB" = h / p$, $quad E = planck omega$ \
    $v << c$: $quad omega(k) = (planck k^2) / (2 m)$, $quad v_"ph" = omega / k = v / 2$, $quad v_g = (d omega) / (d k) = (planck k) / m = v$ \
    Relativistisch ($k_c = (m_0 c) / planck$): $quad omega(k) = c k_c sqrt(1 + (k / k_c)^2)$, $quad v_"ph" dot v_g = c^2$; $quad$ Kristall: $1 / m^* = 1 / planck (partial^2 omega) / (partial k^2)$
  ],

  topic("Quantenentartung (BEC)", note: [Abstand $d approx n^(-1 / 3)$]),
  [
    $lambda_"th" = h / sqrt(2 pi m k_B T)$, $wide n lambda_"th"^3 >= 2.612 quad ("Entartung ab " lambda_"th" >= d)$
  ],

  topic("Gaußsches Wellenpaket", note: [Minimalpaket & Zerfließen]),
  [
    $psi(x, 0) = (2 / (pi a^2))^(1 / 4) e^(-x^2 / a^2 + i k_0 x)$, $quad tilde(psi)(k, 0) = (a^2 / (2 pi))^(1 / 4) e^(-a^2 / 4 (k - k_0)^2)$, $quad Delta x(0) = a / 2$, $quad Delta k = 1 / a$ \
    $x_0(t) = v_g t$, $quad tau = (m a^2) / (2 planck) = (2 m Delta x(0)^2) / planck$, $quad Delta x(t) = Delta x(0) sqrt(1 + t^2 / tau^2)$ ($t >> tau$: $Delta x(t) approx (Delta p) / m t$)
  ],

  topic("Beugung & Talbot-Effekt", note: [$G = (2 pi) / d$, Periode $d$, Spalt $B$]),
  [
    Transmissionsgitter: $g_n = B / d "sinc"((n pi B) / d)$, $quad sin alpha_n = n lambda_"dB" / d$ \
    Bragg (Kristall): $2 d sin alpha = n lambda_"dB"$; $quad$ Nahfeld-Talbot-Länge: $z_T = (2 d^2) / lambda_"dB"$
  ],

  topic("Potentialphase & Atominterferometer", note: [$V << E_"ges"$]),
  [
    $n_"dB" = sqrt(1 - V / E_"ges") approx 1 - V / (2 E_"ges")$, $quad Delta phi.alt = (V L) / (planck v) = (V Delta t) / planck$ \
    Kasevich-Chu ($k_"eff" approx 2 k_L$): $quad Delta phi.alt_"grav" = k_"eff" g T^2$
  ],

  topic("Photonen & Schwarzkörper", note: [Photoeffekt, Poisson, SPDC, Planck]),
  [
    $E_"kin,max" = h nu - W_A = e U_a$, $quad dot(N) = P / (h nu)$, $quad P_n = e^(-expval(N)) expval(N)^n / n!$, $quad Delta N = sqrt(expval(N))$; $quad$ SPDC: $omega_p = omega_s + omega_i$, $arrow(k)_p = arrow(k)_s + arrow(k)_i$ \
    $rho_T (nu) = (8 pi h nu^3) / c^3 (e^((h nu) / (k_B T)) - 1)^(-1)$, $quad I = c / 4 rho = sigma T^4$, $quad lambda_"max" T = 2.898 dot 10^(-3) thin "m K"$
  ],
)

// ============================================================================
// 5. OPERATOREN, DREHIMPULS & SCHRÖDINGERGLEICHUNG (KAP. 3)
// ============================================================================

#sec("5", "Observablen, Operatoren, Drehimpuls & Schrödingergleichung (Kap. 3)")

#ftable(
  topic("Erwartungswert & Varianz", note: [Eigenzustände: Varianz $= 0$]),
  [
    $expval(A) = braket(psi, hat(A) psi)$, $wide (Delta A)^2 = "Var"(A) = expval(A^2) - expval(A)^2$
  ],

  topic("Hermitesche Operatoren", note: [$hat(A)^dagger = hat(A)$]),
  [
    $braket(phi.alt, hat(A) psi) = braket(hat(A) phi.alt, psi)$ $==>$ reelle Eigenwerte ($a_n in RR$), orthogonale Eigenzustände ($braket(a_1, a_2) = 0$ für $a_1 != a_2$) \
    Spektralsatz / Vollständigkeit: $bb(1) = sum_n ketbra(a_n, a_n)$
  ],

  topic("Kommutator & Unschärfe", note: [Robertson-Theorem]),
  [
    $[hat(x), hat(p)] = hat(x) hat(p) - hat(p) hat(x) = i planck bb(1)$, $wide Delta A dot Delta B >= 1 / 2 |expval([hat(A), hat(B)])| ==> Delta x dot Delta p >= planck / 2$
  ],

  topic("Drehimpulsoperator", note: [$arrow(hat(L)) = arrow(hat(x)) times arrow(hat(p))$, $hat(L)_z = -i planck partial / (partial phi.alt)$]),
  [
    Kugelflächenfunktionen $Y_l^m (theta, phi.alt) = braket(theta\, phi.alt, l\, m)$: \
    $hat(L)_z ket(l\, m) = m planck ket(l\, m) quad (m in {-l, dots, +l})$, $wide arrow(hat(L))^2 ket(l\, m) = l(l + 1) planck^2 ket(l\, m) quad (l in NN_0)$
  ],

  topic("Hamilton-Op. & Zeitabh. SG", note: [allgemeine Dynamik]),
  [
    $hat(H) = arrow(hat(p))^2 / (2 m) + V(arrow(hat(x))) = - planck^2 / (2 m) Delta + V(arrow(x))$ \
    $i planck partial / (partial t) ket(psi(t)) = hat(H) ket(psi(t)) quad <==> quad i planck (partial Psi(arrow(x), t)) / (partial t) = [- planck^2 / (2 m) Delta + V(arrow(x))] Psi(arrow(x), t)$
  ],

  topic("Zeitunabh. SG & Evolution", note: [zeitunabhängiges $V(arrow(x))$]),
  [
    Separation $Psi(arrow(x), t) = psi(arrow(x)) e^(-i E t / planck)$ $==>$ $hat(H) ket(n) = E_n ket(n)$ bzw. $- planck^2 / (2 m) Delta psi_n (arrow(x)) + V(arrow(x)) psi_n (arrow(x)) = E_n psi_n (arrow(x))$ \
    Entwicklung $ket(psi(0)) = sum_n c_n ket(n)$ ($c_n = braket(n, psi(0))$): $ket(psi(t)) = sum_n c_n e^(-i (E_n t) / planck) ket(n)$ \
    Stationärer Zustand: $|Psi_n (arrow(x), t)|^2 = |psi_n (arrow(x))|^2 = "const"(t)$
  ],
)

// ============================================================================
// 6. KASTENPOTENTIAL & DYNAMIK (KAP. 4)
// ============================================================================

#sec("6", "Eindimensionales Kastenpotential & Dynamik (Kap. 4)")

#ftable(
  topic("Modell & Randbedingungen", note: [unendlich hohe Wände bei $0, d$]),
  [
    $V(x) = 0$ für $0 <= x <= d$, $V = oo$ sonst; Dirichlet $psi(0) = psi(d) = 0$ $==>$ $k_n = (n pi) / d$ ($n in {1, 2, 3, dots}$)
  ],

  topic("Eigenfunktionen & Energien", note: [Nullpunktsenergie $E_1 > 0$]),
  [
    $psi_n (x) = sqrt(2 / d) sin((n pi) / d x)$, $quad braket(n, m) = delta_(n m)$ \
    $E_n = (planck^2 pi^2) / (2 m d^2) n^2 = h^2 / (8 m d^2) n^2 = n^2 E_1$, $quad Delta E_(n -> n+1) = E_(n+1) - E_n = (2 n + 1) E_1$
  ],

  topic("Knotensatz & Korrespondenz", note: [klassisches Limit $n >> 1$]),
  [
    Im Inneren $(0, d)$ exakt $n - 1$ Knoten ($n = 2$: $d / 2$; $n = 3$: $d / 3, (2 d) / 3$) \
    $P_n (x) = |psi_n (x)|^2 = 2 / d sin^2((n pi) / d x) = 1 / d [1 - cos((2 n pi) / d x)]$, $quad overline(P_n (x)) limits(arrow.r)^(n >> 1) 1 / d = P_"klass"$
  ],

  topic("Zweizustands-Schwebung", note: [$ket(psi(0)) = 1 / sqrt(2) (ket(1) + ket(2))$]),
  [
    $omega_(21) = (E_2 - E_1) / planck = (3 E_1) / planck$, $quad T = (2 pi) / omega_(21)$ \
    $P(x, t) = 1 / 2 psi_1^2 (x) + 1 / 2 psi_2^2 (x) + psi_1 (x) psi_2 (x) cos(omega_(21) t)$, $quad expval(x)(t) = d / 2 - (16 d) / (9 pi^2) cos(omega_(21) t)$
  ],

  topic("Zentriertes Wellenpaket", note: [$x_0 = d / 2$]),
  [
    Spiegelsymmetrie um die Kastenmitte $==>$ alle geraden Moden verschwinden: $c_2 = c_4 = c_6 = dots = 0$
  ],

  topic("Konjugierte Polyene", note: [Übung Blatt 07 ($beta$-Carotin, Butadien)]),
  [
    $N$ Doppelbindungen: $d = (N + 1) dot 0.14 thin "nm"$, $quad E_n = cal(E) (n / d)^2$ mit $cal(E) = (pi^2 planck^2) / (2 m_e) approx 0.38 thin "eV nm"^2$ \
    Optischer Übergang HOMO $->$ LUMO ($N$ Elektronenpaare): $Delta E_"opt" = E_(N+1) - E_N = (2 N + 1) E_1$
  ],
)

// ============================================================================
// 7. NATURKONSTANTEN & ÜBUNGS-SHORTCUTS
// ============================================================================

#sec("7", "Naturkonstanten & Übungs-Shortcuts")

#table(
  columns: (1fr, 1fr, 1fr),
  stroke: (x: none, y: 0.45pt + col-rule),
  inset: (x: 6.5pt, y: 5pt),
  fill: (_, y) => if calc.even(y) { luma(250) } else { white },
  [*Planck-Konstante* \ $h = 6.626 dot 10^(-34) thin "J s"$],
  [*Reduziertes Quantum* \ $planck = h / (2 pi) = 1.055 dot 10^(-34) thin "J s"$],
  [*Lichtgeschwindigkeit* \ $c = 2.998 dot 10^8 thin "m/s"$],
  [*Elementarladung / eV* \ $e = 1.602 dot 10^(-19) thin "C"$ \ $1 thin "eV" = 1.602 dot 10^(-19) thin "J"$],
  [*Elektronenmasse* \ $m_e = 9.109 dot 10^(-31) thin "kg"$],
  [*Boltzmann-Konstante* \ $k_B = 1.381 dot 10^(-23) thin "J/K"$],
  [*Photonenenergie* \ $h c approx 1239.84 thin "eV nm"$],
  [*Kasten-Skalierung (Elektron)* \ $cal(E) = (pi^2 planck^2) / (2 m_e) approx 0.38 thin "eV nm"^2$],
  [*Stefan-Boltzmann* \ $sigma = 5.67 dot 10^(-8) thin "W" / ("m"^2 "K"^4)$],
)
