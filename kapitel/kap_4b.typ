#import "../template.typ": *

== Revival in der Quantenmechanik

#intuition[
  Im vorigen Kapitel haben wir gesehen, dass sich ein Quantenteilchen im Kastenpotential als Superposition stationärer Energieeigenzustände $ket(n)$ beschreiben lässt. Da die Energieeigenwerte quadratisch mit der Quantenzahl anwachsen ($E_n prop n^2$), rotieren die quantenmechanischen Phasenfaktoren $e^(-i E_n t / planck)$ mit frequenzmäßig nicht-äquidistanten Geschwindigkeiten.
  
  Wird zur Zeit $t = 0$ ein lokalisiertes Wellenpaket im Kasten präpariert, beginnt es zunächst wie ein klassisches Teilchen mit der klassischen Periode $T_"cl"$ zwischen den Wänden hin und her zu laufen. Durch die quadratische Dispersion laufen die einzelnen Fourierkomponenten jedoch rasch auseinander: Das Wellenpaket dephasiert und verschmiert scheinbar irreversibel über das gesamte Kastenvolumen.
  
  Das fundamentale Phänomen des *Quanten-Revivals* (Wiederbelebung) besagt nun: Da alle Frequenzen durch rationale Zahlenverhältnisse miteinander verknüpft sind, existiert eine wohlbestimmte endliche *Revival-Zeit* $T_"rev"$. Zu diesem Zeitpunkt schwingen alle relativen Phasenunterschiede exakt wieder in ganzzahlige Vielfache von $2 pi$ ein. Das auseinandergelaufene Wellenpaket rekonstruiert sich vollkommen selbstständig zu seiner ursprünglichen Gestalt!
]

=== Zeitentwicklung und Rephasierungsbedingung
Wir betrachten die allgemeine zeitabhängige Wellenfunktion eines im Kasten $[0, d]$ eingesperrten Zustands (Folie 4.2 Seite 1):
$ ket(psi(t)) = sum_(n=1)^oo c_n e^(-i frac(E_n, planck) t) ket(n) $
Klammern wir den Phasenfaktor des Grundzustands $E_1 = E_g$ als globale, beobachtungsunwirksame Phase aus, erhalten wir:
$ ket(psi(t)) = e^(-i frac(E_1, planck) t) sum_(n=1)^oo c_n e^(i frac(E_1 - E_n, planck) t) ket(n) $

#definition(title: "Bedingung für ein vollständiges Quanten-Revival")[
  Ein vollständiges Revival des Anfangszustands $ket(psi(T_"rev")) = e^(i phi.alt_0) ket(psi(0))$ tritt genau dann ein, wenn alle relativen Phasendifferenzen simultan ganzzahlige Vielfache von $2 pi$ sind (Folie 4.2 Seite 1):
  $ frac(E_n - E_1, planck) T_"rev" = m_n dot 2 pi quad "mit" quad m_n in ZZ quad forall n $
  Die Dynamik in Systemen mit diskretem, nichtlinearem Energiespektrum zeigt damit das universelle Phänomen der periodischen *Rephasierung*.
]

=== Herleitung der Revival-Zeit im Kastenpotential
Für das Kastenpotential mit unendlich hohen Wänden lauten die Energieniveaus:
$ E_n = n^2 E_g quad "mit" quad E_g = frac(planck^2 pi^2, 2 m d^2) $
Die Energiedifferenz zum Grundzustand berechnet sich zu:
$ E_n - E_1 = (n^2 - 1) E_g = (n - 1)(n + 1) E_g $

#herleitung(title: "Revival-Zeit für symmetrisch präparierte Wellenpakete")[
  Wird ein Wellenpaket symmetrisch zur Kastenmitte $x_0 = d / 2$ gestartet (wie auf Folie 4.1 und 4.2 diskutiert), sind aus Paritätsgründen alle geraden Koeffizienten identisch Null ($c_2 = c_4 = dots = 0$). Es tragen ausschließlich *ungerade Quantenzahlen* bei:
  $ n = 2 k + 1 quad (k in {0, 1, 2, dots}) $
  
  Setzen wir dies in die Energiedifferenz ein (Folie 4.2 Seite 1):
  $ E_(2 k + 1) = E_g [ (2 k + 1)^2 ] = E_g (4 k^2 + 4 k + 1) = E_g [ 4 k (k + 1) + 1 ] $
  Da das Produkt zweier aufeinanderfolgender ganzer Zahlen $k(k + 1)$ stets eine *gerade Zahl* ist, gilt $k(k + 1) = 2 tilde(n)$ mit $tilde(n) in NN_0$. Folglich ist:
  $ 4 k (k + 1) = 8 tilde(n) quad arrow.r quad E_(2 k + 1) = (8 tilde(n) + 1) E_g $
  Die Energiedifferenz zweier beliebiger ungerader Niveaus ist somit stets ein ganzzahliges Vielfaches von $8 E_g$:
  $ E_n - E_1 = 8 tilde(n) E_g $
  
  Der minimale Energieabstand im System beträgt demnach (grüne Notiz $Delta E_"min"$ auf Folie 4.2):
  $ Delta E_"min" = E_3 - E_1 = (9 - 1) E_g = 8 E_g $
  
  Die universelle Bedingung für die Rephasierung aller beteiligten Moden lautet:
  $ frac(Delta E_"min", planck) T_"rev" = 2 pi quad arrow.r quad T_"rev" = frac(2 pi planck, Delta E_"min") = frac(h, Delta E_"min") $
  Eingesetzt ergibt sich exakt die handschriftliche Kastenformel des Dozenten (Folie 4.2 Seite 1):
  $ T_"rev" = frac(h, E_g) dot frac(1, 9 - 1) = frac(h, E_g) dot frac(1, 8) $
]

*Niveausprung-Schema (handschriftliche Skizze Folie 4.2 Seite 1):*
Der Dozent visualisiert die Energiedifferenzen zwischen den ungeraden Niveaus $n = 1, 3, 5, 7, 9$:
- $E_3 - E_1 = (9 - 1) E_g = 8 E_g$ (grün markiert als $Delta E_"min"$)
- $E_5 - E_3 = (25 - 9) E_g = 16 E_g$
- $E_7 - E_5 = (49 - 25) E_g = 24 E_g$
- $E_9 - E_7 = (81 - 49) E_g = 32 E_g$
- Direkte Sprünge von $n = 1$: $E_5 - E_1 = 24 E_g$, $E_7 - E_1 = 48 E_g$, $E_9 - E_1 = 80 E_g$.
Da alle Differenzen ohne Rest durch $8 E_g$ teilbar sind, besitzen alle Phasenfaktoren zur Zeit $T_"rev" = h / (8 E_g)$ exakt denselben Phasenwert $1$.

=== Klassische Oszillationsperiode vs. Revival-Zeit
Um den Unterschied zwischen klassischer Bewegung und Quanten-Revival zu verstehen, vergleichen wir die beiden Zeitskalen für ein Wellenpaket mit mittlerer Energie $E_0 = n_0^2 E_g$ und mittlerer Geschwindigkeit $v_0 = sqrt((2 E_0) / m)$:

+ *Klassische Umlaufszeit $T_"cl"$:*
  Die Zeit für einen vollen Hin- und Rücklauf zwischen den beiden Wänden im Abstand $d$:
  $ T_"cl" = frac(2 d, v_0) = frac(2 d, planck k_0 / m) = frac(2 m d, planck (n_0 pi / d)) = frac(2 m d^2, n_0 pi planck) = frac(2 pi planck, 2 n_0 E_g) = frac(h, 2 n_0 E_g) $
+ *Revival-Zeit $T_"rev"$:*
  $ T_"rev" = frac(h, 8 E_g) $
+ *Verhältnis beider Zeitskalen:*
  $ frac(T_"rev", T_"cl") = frac(h / (8 E_g), h / (2 n_0 E_g)) = frac(n_0, 4) $
  Für hochangeregte Zustände ($n_0 >> 1$, semiklassischer Grenzfall) ist die Revival-Zeit um viele Größenordnungen länger als die klassische Periode ($T_"rev" >> T_"cl"$). Das Wellenpaket prallt tausende Male an den Wänden ab, dephasiert vollständig und formt sich erst nach extrem langer Zeit wieder exakt zusammen.

*Grenzfall eines unendlich großen Volumens (Folie 4.2 Seite 2):*
Lässt man die Kastenbreite gegen unendlich gehen ($d arrow.r oo$):
$ E_g = frac(planck^2 pi^2, 2 m d^2) limits(arrow.r)^(d -> oo) 0 quad arrow.r quad T_"rev" = frac(h, 8 E_g) limits(arrow.r)^(d -> oo) oo $
Im freien Raum kehrt ein einmal zerflossenes Wellenpaket *niemals* mehr zurück! Die periodische Wiederbelebung ist ein reiner Quanteneffekt der endlichen Raumbegrenzung.

=== Fraktionale Revivals und der Quantenteppich
Zwischen $t = 0$ und dem vollen Revival bei $t = T_"rev"$ treten bei rationalen Bruchteilen $t = (p / q) T_"rev"$ sogenannte *fraktionale Revivals* auf (Demtröder Abb. 4.19):
- Bei $t = T_"rev" / 2$: Das Paket rekonstruiert sich an der gegenüberliegenden Wand oder spiegelsymmetrisch invertiert.
- Bei $t = T_"rev" / 4$ oder $T_"rev" / 3$: Das ursprüngliche Wellenpaket spaltet sich in zwei bzw. drei identische, räumlich getrennte Teil-Wellenpakete auf (*makroskopische Superpositionen* / Schrödinger-Katzen-Zustände).
- *Der Quantenteppich (Quantum Carpet):*
  Trägt man die Aufenthaltswahrscheinlichkeitsdichte $|Psi(x, t)|^2$ als zweidimensionales Höhenprofil in der $(x, t)$-Ebene auf, bildet die kontinuierliche destruktive und konstruktive Interferenz aller Moden ein faszinierendes, selbstähnliches Teppichmuster aus Parabeln und Kanälen (Simulation von W. Kinzel, Folie 4.2).

#line(length: 100%, stroke: 0.5pt + luma(180))

== Streuung an eindimensionalen Potentialen

#intuition[
  Bisher haben wir gebundene Zustände im Kasten betrachtet ($E < V_"Wand"$), bei denen das Teilchen räumlich eingesperrt ist. Nun öffnen wir das System und untersuchen *Streuzustände*: Ein kontinuierlicher Strahl freier Teilchen trifft aus dem Unendlichen auf eine Potentialstufe oder Barriere.
  
  In der klassischen Mechanik ist die Situation simpel: Hat das Teilchen mehr Energie als die Stufe ($E > V_0$), rollt es ungehindert darüber hinweg; hat es weniger Energie ($E < V_0$), prallt es an der Stufe starr ab.
  
  In der Quantenmechanik verhält sich die Materiewelle analog zu einer Lichtwelle an einer dielektrischen Grenzfläche:
  1. *Evaneszentes Eindringen ($E < V_0$):* Obwohl die kinetische Energie negativ wird, bricht die Wellenfunktion an der Stufe nicht abrupt ab, sondern dringt exponentiell gedämpft in den klassisch verbotenen Bereich ein.
  2. *Quantenreflexion ($E > V_0$):* Selbst wenn die Energie des Teilchens ausreicht, um die Barriere klassisch mühelos zu überqueren, wird ein endlicher Teil der Materiewelle an der Potenzialkante reflektiert!
]

=== Modellierung der Potentialstufe
Wir betrachten ein stückweise konstantes Potential mit einem Sprung der Höhe $V_0$ bei $x = 0$ (Folie 4.3 Seite 1/2):
$ V(x) = cases(0 & quad "für" x < 0 quad ("Gebiet I"), V_0 & quad "für" x >= 0 quad ("Gebiet II")) $
Ein kontinuierlicher Strahl von Teilchen der Masse $m$ und Gesamtenergie $E$ läuft von links ($x = -oo$) auf die Stufe zu.

*Handschriftliche Foliennotiz zur Verallgemeinerung:*
Der Dozent skizziert auf Folie 4.3 (Seite 1 oben) ein beliebig geformtes stetiges Potentialprofil $V(x)$ mit der Anmerkung: _"Näherung durch Stufen"_. Jedes beliebige kontinuierliche Potential lässt sich als Grenzwert unendlich vieler infinitesimaler Rechteckstufen auffassen (Grundlage der WKB-Näherung und Transfermatrix-Methode).

=== Stetigkeitsbedingungen und Wahrscheinlichkeitsstromdichte
Da die Schrödingergleichung eine lineare Differentialgleichung 2. Ordnung ist:
$ - frac(planck^2, 2m) frac(d^2 phi.alt(x), d x^2) + V(x) phi.alt(x) = E phi.alt(x) $
muss die Wellenfunktion an jedem endlichen Potentialsprung $x = 0$ physikalisch stetig und stetig differenzierbar sein:
#definition(title: "Stetigkeitsbedingungen am Potentialsprung")[
  + *Stetigkeit der Wellenfunktion:*
    $ phi.alt_I (0) = phi.alt_(I I) (0) $
  + *Stetigkeit der ersten Ableitung:*
    $ lr(frac(d phi.alt_I, d x) |)_(x=0) = lr(frac(d phi.alt_(I I), d x) |)_(x=0) $
]
Wäre die Ableitung unstetig, würde die zweite Ableitung $d^2 phi.alt / d x^2$ eine Diracsche Delta-Distribution enthalten, was für endliche Potentiale $V_0 < oo$ unphysikalisch ist.

#definition(title: "Wahrscheinlichkeitsstromdichte j")[
  Um Reflexion und Transmission quantitativ zu erfassen, definieren wir die quantenmechanische Stromdichte:
  $ j(x, t) = frac(planck, 2 m i) [ Psi^* frac(partial Psi, partial x) - Psi frac(partial Psi^*, partial x) ] = frac(planck, m) Im{ Psi^* frac(partial Psi, partial x) } $
  Für eine ebene Welle $Psi(x, t) = A e^(i (k x - omega t))$ mit Geschwindigkeit $v = planck k / m$ gilt einfach:
  $ j = frac(planck k, m) |A|^2 = v |A|^2 $
]

=== Fall 1: Streuung für $E < V_0$ (Evaneszentes Eindringen und Totalreflexion)
Im Gebiet I ($x < 0$) ist $V = 0$. Die Lösung setzt sich aus einlaufender und reflektierter Welle zusammen (Folie 4.3 Seite 4):
$ phi.alt_I (x) = A e^(i k x) + B e^(-i k x) quad "mit" quad k = frac(1, planck) sqrt(2 m E) $
Im Gebiet II ($x > 0$) lautet die stationäre Schrödingergleichung:
$ - frac(planck^2, 2m) frac(d^2 phi.alt_(I I), d x^2) + V_0 phi.alt_(I I) = E phi.alt_(I I) quad arrow.r quad frac(d^2 phi.alt_(I I), d x^2) = alpha^2 phi.alt_(I I) $
mit der reellen Abklingkonstante (Folie 4.3 Seite 5):
$ alpha = kappa = frac(1, planck) sqrt(2 m (V_0 - E)) $
Die allgemeine Lösung lautet $phi.alt_(I I) (x) = C e^(-alpha x) + D e^(alpha x)$. Da die Aufenthaltswahrscheinlichkeit für $x arrow.r oo$ nicht exponentiell divergieren darf, muss $D = 0$ gesetzt werden.

#herleitung(title: [Amplituden und Wellenfunktion für $E < V_0$])[
  Wir wenden die Stetigkeitsbedingungen bei $x = 0$ an:
  + *Stetigkeit der Funktion:*
    $ phi.alt_I (0) = phi.alt_(I I) (0) quad arrow.r quad A + B = C $
  + *Stetigkeit der Ableitung:*
    $ lr(frac(d phi.alt_I, d x) |)_0 = lr(frac(d phi.alt_(I I), d x) |)_0 quad arrow.r quad i k (A - B) = - alpha C $
  
  Setzen wir $C = A + B$ in die zweite Gleichung ein:
  $ i k (A - B) = - alpha (A + B) quad arrow.r quad (i k + alpha) B = - (alpha - i k) A = (i k - alpha) A $
  Damit ergeben sich die Koeffizienten exakt wie auf Folie 4.3 (Seite 5):
  $ B = A frac(i k + alpha, i k - alpha), wide C = A + B = A [ 1 + frac(i k + alpha, i k - alpha) ] = A frac(2 i k, i k - alpha) $
]

*Form der Wellenfunktion und Wahrscheinlichkeitsdichte (Folie 4.3 Seite 6):*
Setzen wir die Koeffizienten in die zeitabhängigen Wellenfunktionen ein:
$ Psi_I (x, t) = e^(-i frac(E, planck) t) frac(2 i k, i k - alpha) A [ cos(k x) - frac(alpha, k) sin(k x) ] $
$ Psi_(I I) (x, t) = e^(-i frac(E, planck) t) frac(2 i k, i k - alpha) A e^(-alpha x) $

Die Wahrscheinlichkeitsdichte im klassisch verbotenen Bereich II ($x >= 0$) lautet:
$ |Psi_(I I) (x)|^2 = |C|^2 e^(-2 alpha x) = frac(4 k^2, k^2 + alpha^2) |A|^2 e^(-2 alpha x) $
mit der *Eindringtiefe* $delta = 1 / (2 alpha)$:
Nach der charakteristischen Strecke $x = delta = planck / (2 sqrt(2 m (V_0 - E)))$ ist die Wahrscheinlichkeitsdichte auf $1/e$ abgefallen.

*Reflexions- und Transmissionskoeffizient:*
Da $|B|^2 = |A|^2 dot |(i k + alpha) / (i k - alpha)|^2 = |A|^2 dot (k^2 + alpha^2) / (k^2 + alpha^2) = |A|^2$, berechnet sich der Reflexionskoeffizient zu:
$ R = frac(|j_"refl"|, |j_"ein"|) = frac(|B|^2, |A|^2) = 1, wide T = 1 - R = 0 $
Es findet *vollständige Reflexion* statt ($R = 1$). Dennoch dringt das Teilchen vor seiner Umkehr als evaneszente Welle messbar tief in die verbotene Barriere ein!

#diagram(caption: [Streuung an einer Potentialstufe für $E < V_0$: Stehende Interferenzwelle links und exponentiell abklingende evaneszente Welle rechts.], {
  import draw: *
  // Koordinatenachsen
  line((-4.2, 0), (4.2, 0), stroke: 1pt + black, mark: (end: ">"))
  content((4.2, -0.35), text(size: 8.5pt)[$x$], anchor: "north-east", padding: 2pt)
  line((0, -0.2), (0, 3.8), stroke: 1pt + black, mark: (end: ">"))
  content((0.15, 3.75), text(size: 8.5pt)[$V(x), Psi(x)$], anchor: "south-west", padding: 2pt)
  
  // Potentialstufe (schattierter Kasten rechts)
  rect((0, 0), (3.8, 2.4), fill: rgb("ffe3e3"), stroke: 1.5pt + rgb("c92a2a"))
  content((2.0, 0.8), align(center, text(size: 8.5pt)[$V(x) = V_0$ \ (klassisch verboten)]), anchor: "center")
  content((-2.0, -0.35), text(size: 8.5pt)[$V = 0$ (Gebiet I)], anchor: "north", padding: 2pt)
  content((0.0, -0.35), text(size: 8.5pt)[$x = 0$], anchor: "north", padding: 2pt)
  
  // Energielinie E < V_0
  line((-4.0, 1.5), (3.8, 1.5), stroke: (thickness: 0.8pt, dash: "dashed", paint: luma(120)))
  content((-4.15, 1.5), text(size: 8.5pt)[$E$], anchor: "east", padding: 2pt)
  
  // Wellenfunktion links: Stehende Interferenzwelle
  let pts-left = range(0, 81).map(i => {
    let x = -3.8 + 3.8 * (i / 80)
    (x, 1.5 + 0.65 * calc.cos(4.2 * x - 0.5))
  })
  line(..pts-left, stroke: 1.6pt + rgb("1c499c"))
  content((-2.0, 2.45), text(size: 8.5pt)[$Psi_I (x) = A e^(i k x) + B e^(-i k x)$], anchor: "south", padding: 2pt)
  
  // Wellenfunktion rechts: Exponentieller Abfall e^(-alpha x)
  let y0 = 1.5 + 0.65 * calc.cos(-0.5)
  let pts-right = range(0, 51).map(i => {
    let x = 3.6 * (i / 50)
    (x, 1.5 + (y0 - 1.5) * calc.exp(-1.5 * x))
  })
  line(..pts-right, stroke: 1.6pt + rgb("1c499c"))
  content((1.8, 2.55), text(size: 8.5pt)[$prop e^(-alpha x)$], anchor: "south", padding: 2pt)
})

=== Fall 2: Streuung für $E > V_0$ (Quantenreflexion)
Besitzt das einlaufende Teilchen eine höhere Energie als die Stufe ($E > V_0$), ist die kinetische Energie im Gebiet II positiv ($E_"kin"^(I I) = E - V_0 > 0$).
Die Wellenzahl im Gebiet II ist rein reell:
$ k' = frac(1, planck) sqrt(2 m (E - V_0)) < k $
Da die Teilchen von links einfallen, gibt es im Gebiet II nur eine nach rechts transmittierte Welle ($D = 0$):
$ phi.alt_I (x) = A e^(i k x) + B e^(-i k x), wide phi.alt_(I I) (x) = C e^(i k' x) $

#herleitung(title: [Berechnung von $R$ und $T$ für $E > V_0$])[
  Aus den Stetigkeitsbedingungen bei $x = 0$ folgt:
  $ A + B = C, wide i k (A - B) = i k' C $
  Einsetzen von $C$ liefert:
  $ k (A - B) = k' (A + B) quad arrow.r quad (k + k') B = (k - k') A $
  $ B = A frac(k - k', k + k'), wide C = A frac(2 k, k + k') $
  
  *Berechnung der Ströme und Koeffizienten:*
  - Einlaufender Strom: $j_"ein" = frac(planck k, m) |A|^2$
  - Reflektierter Strom: $j_"refl" = frac(planck k, m) |B|^2$
  - Transmittierter Strom: $j_"trans" = frac(planck k', m) |C|^2$
  
  Daraus folgen Reflexions- und Transmissionsvermögen (Demtröder Gl. 4.24):
  $ R = frac(|j_"refl"|, |j_"ein"|) = frac(|B|^2, |A|^2) = (frac(k - k', k + k'))^2 $
  $ T = frac(j_"trans", j_"ein") = frac(k', k) frac(|C|^2, |A|^2) = frac(k', k) (frac(2 k, k + k'))^2 = frac(4 k k', (k + k')^2) $
  
  *Erhaltung der Teilchenzahl:*
  $ R + T = frac((k - k')^2 + 4 k k', (k + k')^2) = frac(k^2 - 2 k k' + k'^2 + 4 k k', (k + k')^2) = frac((k + k')^2, (k + k')^2) = 1 $
]

*Physikalische Bedeutung der Quantenreflexion:*
Obwohl das Teilchen klassisch die Stufe zu $100\%$ überwinden müsste ($R_"klass" = 0$), wird an der sprunghaften Änderung des Potentials stets ein endlicher Bruchteil der Materiewelle reflektiert. Dies ist das exakte quantenmechanische Analogon zur partiellen Reflexion von Licht beim Übergang zwischen zwei Medien mit unterschiedlichem Brechungsindex $n_1 = k / k_0$ und $n_2 = k' / k_0$.

#uebung(title: "Bezug zu Blatt 08 (Aufgabe 8.1): Streuung an einer absteigenden Potentialstufe")[
  Ein stationärer Teilchenstrom $j_0 = N_0 \/ tau$ aus Teilchen der Energie $E$ und Masse $m$ trifft von links ($x < 0$) auf eine *absteigende* Potentialstufe der Höhe $V_0 < E$ bei $x = 0$.

  - *Amplitude über die Stromdichte:* Da eine ebene De-Broglie-Welle nicht normierbar ist, wird die Amplitude über die Wahrscheinlichkeitsstromdichte
    $ j(x, t) = (i planck) / (2 m) (Psi (partial Psi^*) / (partial x) - Psi^* (partial Psi) / (partial x)) $
    festgelegt. Für die einlaufende Welle ergibt sich $abs(A) = sqrt(j_0 m \/ (planck k_1))$ mit $k_1 = sqrt(2 m (E - V_0)) \/ planck$ ($x < 0$) und $k_2 = sqrt(2 m E) \/ planck$ ($x >= 0$).
  - *Stetigkeit bei $x = 0$:* Aus $psi(0^-) = psi(0^+)$ und $psi'(0^-) = psi'(0^+)$ folgen $B = A (k_1 - k_2)/(k_1 + k_2)$ sowie $C = A (2 k_1)/(k_1 + k_2)$.
  - *Quantenreflexion & Stromerhaltung:* Die Verhältnisse der Teilchenströme liefern
    $ R = (k_1 abs(B)^2) / (k_1 abs(A)^2) = ((k_1 - k_2) / (k_1 + k_2))^2, quad T = (k_2 abs(C)^2) / (k_1 abs(A)^2) = (4 k_1 k_2) / (k_1 + k_2)^2 $
    mit $R + T = 1$. Selbst an einer *absteigenden* Stufe tritt für $k_1 != k_2$ stets Reflexion ($R > 0$) auf – ein rein wellenmechanischer Effekt ohne klassisches Analogon.
]

#line(length: 100%, stroke: 0.5pt + luma(180))

== Der Tunneleffekt an einer Potentialbarriere

#intuition[
  Was geschieht, wenn der klassisch verbotene Bereich keine unendlich ausgedehnte Stufe ist, sondern eine Barriere endlicher Breite $a$?
  
  Da die evaneszente Materiewelle in der Barriere exponentiell gedämpft wird ($prop e^(-alpha x)$), erreicht sie die hintere Begrenzung $x = a$ mit einer zwar geschwächten, aber strikt von Null verschiedenen Amplitude. An der hinteren Kante koppelt sie wieder an eine nach rechts propagierende freie De-Broglie-Welle an.
  
  Teilchen können somit eine Potentialbarriere durchqueren, deren Potentialhöhe $V_0$ ihre Gesamtenergie $E$ übersteigt! Dieses als *Tunneleffekt* bezeichnete Phänomen ist eine der spektakulärsten Vorhersagen der Quantenmechanik und bildet das Fundament moderner Festkörper- und Kernphysik.
]

=== Modell und Wellenfunktionsansätze
Wir unterteilen den Raum in drei Gebiete (Folie 4.4 Seite 1):
$ V(x) = cases(0 & quad "für" x < 0 quad ("Gebiet I"), V_0 & quad "für" 0 <= x <= a quad ("Gebiet II"), 0 & quad "für" x > a quad ("Gebiet III")) $
Für eine Einfallsenergie unterhalb der Barriere ($E < V_0$) lauten die Lösungsansätze:
- *Gebiet I ($x < 0$):* Einlaufende und reflektierte Welle
  $ phi.alt_I (x) = A e^(i k x) + B e^(-i k x) quad "mit" quad k = frac(1, planck) sqrt(2 m E) $
- *Gebiet II ($0 <= x <= a$):* Überlagerung beider exponentieller Zweige
  $ phi.alt_(I I) (x) = C e^(-kappa x) + D e^(kappa x) quad "mit" quad kappa = alpha = frac(1, planck) sqrt(2 m (V_0 - E)) $
  (Hier darf $D != 0$ sein, da das Intervall $[0, a]$ endlich ist!).
- *Gebiet III ($x > a$):* Rein transmittierte Welle
  $ phi.alt_(I I I) (x) = A' e^(i k x) $

#diagram(caption: [Tunneln einer Materiewelle durch eine Rechteckbarriere der Breite $a$ und Höhe $V_0$ mit exponentiellem Abfall im Inneren.], {
  import draw: *
  // Achsen
  line((-4.5, 0), (4.5, 0), stroke: 1pt + black, mark: (end: ">"))
  content((4.5, -0.35), text(size: 8.5pt)[$x$], anchor: "north-east", padding: 2pt)
  line((-4.0, -0.2), (-4.0, 3.6), stroke: 1pt + black, mark: (end: ">"))
  content((-3.85, 3.55), text(size: 8.5pt)[$V(x), Psi(x)$], anchor: "south-west", padding: 2pt)
  
  // Potentialbarriere
  rect((-0.6, 0), (1.4, 2.6), fill: rgb("ffe3e3"), stroke: 1.5pt + rgb("c92a2a"))
  content((0.4, 0.8), align(center, text(size: 8.5pt)[$V_0$ \ (Gebiet II)]), anchor: "center")
  content((-0.6, -0.35), text(size: 8.5pt)[$0$], anchor: "north", padding: 2pt)
  content((1.4, -0.35), text(size: 8.5pt)[$a$], anchor: "north", padding: 2pt)
  content((-2.3, -0.35), text(size: 8.5pt)[Gebiet I], anchor: "north", padding: 2pt)
  content((2.9, -0.35), text(size: 8.5pt)[Gebiet III], anchor: "north", padding: 2pt)
  
  // Energielinie E < V_0
  line((-4.0, 1.6), (4.2, 1.6), stroke: (thickness: 0.8pt, dash: "dashed", paint: luma(120)))
  content((-4.15, 1.6), text(size: 8.5pt)[$E$], anchor: "east", padding: 2pt)
  
  // Welle links: Interferenz
  let pts-in = range(0, 71).map(i => {
    let x = -4.0 + 3.4 * (i / 70)
    (x, 1.6 + 0.65 * calc.sin(4.8 * (x + 4.0)))
  })
  line(..pts-in, stroke: 1.6pt + rgb("1c499c"))
  content((-2.3, 2.45), text(size: 8pt)[Einlaufend + Reflektiert], anchor: "south", padding: 2pt)
  
  // Welle in Barriere: Exponentieller Abfall
  let yStart = 1.6 + 0.65 * calc.sin(4.8 * 3.4)
  let pts-bar = range(0, 41).map(i => {
    let u = i / 40
    let x = -0.6 + 2.0 * u
    (x, 1.6 + (yStart - 1.6) * calc.exp(-1.1 * u))
  })
  line(..pts-bar, stroke: 1.6pt + rgb("1c499c"))
  content((0.4, 2.75), text(size: 8pt)[$prop e^(-kappa x)$], anchor: "south", padding: 2pt)
  
  // Welle rechts: Transmittierte Welle kleinerer Amplitude
  let pts-out = range(0, 61).map(i => {
    let u = i / 60
    let x = 1.4 + 2.8 * u
    (x, 1.6 + 0.25 * calc.cos(4.8 * 2.8 * u))
  })
  line(..pts-out, stroke: 1.6pt + rgb("1c499c"))
  content((2.85, 2.15), text(size: 8pt)[Transmittiert $A' e^(i k x)$], anchor: "south", padding: 2pt)
})

#herleitung(title: "Vier Randbedingungen und Transmissionswahrscheinlichkeit")[
  An den beiden Grenzflächen $x = 0$ und $x = a$ fordern wir die Stetigkeit von $phi.alt(x)$ und $phi.alt'(x)$ (Folie 4.4 Seite 1):
  + Bei $x = 0$:
    $ A + B = C + D $
    $ i k (A - B) = - kappa C + kappa D = kappa (D - C) $
  + Bei $x = a$:
    $ C e^(-kappa a) + D e^(kappa a) = A' e^(i k a) $
    $ - kappa C e^(-kappa a) + kappa D e^(kappa a) = i k A' e^(i k a) $
  
  Durch Elimination der Koeffizienten $B, C, D$ erhält man die exakte Transmissionswahrscheinlichkeit (Demtröder Gl. 4.27b):
  $ T(E) = frac(|j_"trans"|, |j_"ein"|) = frac(|A'|^2, |A|^2) = [ 1 + frac(V_0^2, 4 E (V_0 - E)) sinh^2(kappa a) ]^(-1) $
]

=== Näherung für dicke Barrieren
Für makroskopische oder breite Barrieren ($kappa a >> 1$) wächst der Sinus Hyperbolicus exponentiell an:
$ sinh(kappa a) = frac(e^(kappa a) - e^(-kappa a), 2) approx frac(1, 2) e^(kappa a) $
Damit vereinfacht sich der Ausdruck drastisch (Demtröder Gl. 4.27c):
$ T approx [ frac(V_0^2, 4 E (V_0 - E)) dot frac(e^(2 kappa a), 4) ]^(-1) = 16 frac(E, V_0) (1 - frac(E, V_0)) e^(-2 kappa a) $

#definition(title: "Exponentielles Abklinggesetz des Tunneleffekts")[
  Die Tunnelwahrscheinlichkeit wird dominant durch den exponentiellen Dämpfungsterm bestimmt (Folie 4.4 Seite 2):
  $ T prop e^(-2 kappa a) = exp(- frac(2 a, planck) sqrt(2 m (V_0 - E))) $
  Da die Barrierebreite $a$ im Exponenten steht, reagiert die Transmission extrem sensitiv auf jede noch so winzige Abstandsänderung!
]

=== Energiebereich oberhalb der Barriere ($E > V_0$) und Resonanzen
Ist die Energie des Teilchens größer als die Barriere ($E > V_0$), wird die Abklingkonstante rein imaginär: $kappa -> -i k'$ mit $k' = frac(1, planck) sqrt(2 m (E - V_0))$.
Wegen $sinh(i u) = i sin(u)$ geht die Transmissionsformel über in (Demtröder Gl. 4.27d):
$ T(E) = [ 1 + frac(V_0^2, 4 E (E - V_0)) sin^2(k' a) ]^(-1) $

*Interferenz-Resonanzen (Ramsauer-Effekt):*
Immer wenn die Dicke der Barriere ein ganzzahliges Vielfaches der halben De-Broglie-Wellenlänge oberhalb der Barriere beträgt:
$ k' a = n pi quad arrow.r quad a = n dot frac(lambda'_"dB", 2) quad (n in {1, 2, 3, dots}) $
wird $sin^2(k' a) = 0$ und folglich:
$ T = 1 quad "und" quad R = 0 ! $
Bei diesen Resonanzenergien interferieren die an der Vorderkante ($x = 0$) und Hinterkante ($x = a$) reflektierten Teilwellen vollkommen destruktiv – die Barriere wird für die Materiewelle *völlig transparent* (analog zur reflexionsmindernden Entspiegelungsschicht in der Optik).

#diagram(caption: [Transmissionswahrscheinlichkeit $T(E)$ als Funktion von $E / V_0$: Exponentieller Anstieg für $E < V_0$ und Interferenz-Resonanzen ($T = 1$) für $E > V_0$.], {
  import draw: *
  // Achsen
  line((0, 0), (7.5, 0), stroke: 1pt + black, mark: (end: ">"))
  content((7.5, -0.35), text(size: 8.5pt)[$E / V_0$], anchor: "north-east", padding: 2pt)
  line((0, 0), (0, 3.6), stroke: 1pt + black, mark: (end: ">"))
  content((-0.2, 3.6), text(size: 8.5pt)[$T(E)$], anchor: "south-east", padding: 2pt)
  
  // T = 1 Linie gestrichelt
  line((0, 3.0), (7.2, 3.0), stroke: (thickness: 0.6pt, dash: "dashed", paint: luma(150)))
  content((-0.2, 3.0), text(size: 8.5pt)[$1.0$], anchor: "east", padding: 2pt)
  
  // E = V_0 Markierung
  line((3.0, 0), (3.0, 3.15), stroke: (thickness: 0.8pt, dash: "dotted", paint: rgb("c92a2a")))
  content((3.0, -0.35), align(center, text(size: 8.5pt)[$1.0$ \ ($E = V_0$)]), anchor: "north", padding: 2pt)
  
  // Tunnelbereich E < V_0 (exponentieller Anstieg)
  let pts-tun = range(0, 41).map(i => {
    let x = 0.2 + 2.8 * (i / 40)
    let u = x / 3.0
    (x, 2.2 * calc.pow(u, 3.2))
  })
  line(..pts-tun, stroke: 1.8pt + rgb("1c499c"))
  content((1.4, 1.35), align(center, text(size: 8.2pt)[Tunneleffekt \ ($T prop e^(-2 kappa a)$)]), anchor: "center", padding: 2pt)
  
  // Bereich E > V_0 mit Resonanz-Oszillationen
  let pts-res = range(0, 61).map(i => {
    let x = 3.0 + 4.1 * (i / 60)
    let u = x - 3.0
    let y = 3.0 - 0.8 * calc.exp(-0.7 * u) * calc.pow(calc.cos(2.0 * u), 2)
    (x, y)
  })
  line(..pts-res, stroke: 1.8pt + rgb("1c499c"))
  content((3.78, 3.14), align(center, text(size: 7.8pt)[$T = 1$ \ (Resonanz)]), anchor: "south", padding: 2pt)
  content((5.35, 3.14), text(size: 7.8pt)[$T = 1$], anchor: "south", padding: 2pt)
})

#simulation("07_tunneleffekt.html", "Potentialstufe, Tunneleffekt & Resonanzen")[
  Variiere die Einfallsenergie $E / V_0$ sowie die Barrierenbreite $a$ an Potentialstufe und Rechteckbarriere und verfolge das evaneszente Abklingen ($E < V_0$), Quantenreflexion sowie die Ramsauer-Resonanzen ($T = 1$) im Live-Transmissionsspektrum.
]

=== Experimentelle Anwendungen des Tunneleffekts

#definition(title: "Das Rastertunnelmikroskop (STM - Scanning Tunneling Microscope)")[
  Gerd Binnig und Heinrich Rohrer entwickelten 1981 am IBM-Forschungslabor Zürich das Rastertunnelmikroskop (Physik-Nobelpreis 1986, Folie 4.4 Seite 3):
  - Eine atomar scharfe Metallspitze (z. B. aus Wolfram oder Platin-Iridium) wird über piezoelektrische Aktoren im Abstand von wenigen Angström ($d approx 0.5$ bis $1 thin "nm"$) über eine elektrisch leitende Probe (z. B. Graphit oder Silicium) geführt.
  - Bei Anlegen einer geringen Vorspannung $U$ ($1 thin "mV"$ bis wenige Volt) tunneln Elektronen durch die Vakuumbarriere zwischen Spitze und Probe.
  - *Extreme Empfindlichkeit:* Der Tunnelstrom hängt exponentiell vom Spitzenabstand $d$ ab (Folie 4.4 Seite 2/3):
    $ I_"tunnel" prop U dot e^(-2 kappa d) quad "mit" quad kappa = frac(1, planck) sqrt(2 m_e Phi) $
    Für eine typische Austrittsarbeit von $Phi approx 4 thin "eV"$ ergibt sich $2 kappa approx 2 thin "Å"^(-1) = 20 thin "nm"^(-1)$.
    Eine Abstandsvergrößerung um nur $Delta d = 0.1 thin "nm" = 1 thin "Å"$ (einen halben Atomdurchmesser!) reduziert den Tunnelstrom um fast eine volle Größenordnung:
    $ frac(I(d + 1 thin "Å"), I(d)) = e^(-2) approx frac(1, 7.4) approx 0.13 $
    Auf Folie 4.4 (Seite 3) vergleicht der Dozent die Transmissionswerte:
    $ T approx 0.13 quad "bis" quad T approx 2 dot 10^(-9) $
    Dadurch lässt sich der Abstand über einen Regelkreis auf wenige Pikometer stabilisieren – einzelne Atome werden als Höcker auf der Probenoberfläche direkt sichtbar!
]

*Weitere fundamentale Manifestationen in Natur und Technik:*
+ *Der Alpha-Zerfall radioaktiver Atomkerne (Gamow-Theorie 1928):*
  Ein $alpha$-Teilchen ($""^4"He"$-Kern) wird im Kerninneren durch die anziehende, kurzreichweitige starke Kernkraft in einem Potentialtopf gehalten. Außerhalb des Kernradius dominiert die abstoßende Coulomb-Kraft $V_"Coul" (r) = frac(2 Z e^2, 4 pi epsilon_0 r)$, die einen mächtigen Potentialwall (Coulomb-Barriere) von $approx 25$ bis $35 thin "MeV"$ aufbaut. 
  Obwohl die typische Zerfallsenergie des $alpha$-Teilchens nur $E approx 4$ bis $9 thin "MeV"$ beträgt, tunnelt es mit endlicher Wahrscheinlichkeit durch die Coulomb-Barriere ins Freie. Da die Barrierebreite extrem sensitiv von der Zerfallsenergie $E$ abhängt, führt eine Verdopplung von $E$ zu einer Verkürzung der nuklearen Halbwertszeit um über *20 Größenordnungen* (von $10^(10) thin "Jahren"$ bei $""^(238)"U"$ bis zu $300 thin "ns"$ bei $""^(212)"Po"$, *Geiger-Nuttall-Regel*).
+ *Kernfusion in Sternen (Das Leuchten der Sonne):*
  Im Zentrum der Sonne beträgt die Gastemperatur rund $T approx 1.5 dot 10^7 thin "K"$. Die mittlere thermische kinetische Energie zweier Protonen liegt bei lediglich:
  $ E_"kin" approx k_B T approx 1.3 thin "keV" $
  Um die elektrostatische Coulomb-Abstoßung zweier Protonen klassisch zu überwinden und den Kernwirkungsradius zu erreichen, wäre jedoch eine Stoßenergie von über $1000 thin "keV" = 1 thin "MeV"$ erforderlich! Klassisch dürfte im Inneren der Sonne überhaupt keine Kernfusion stattfinden – die Sonne wäre dunkel und kalt. Erst der quantenmechanische Tunneleffekt ermöglicht es den Protonen, die Coulomb-Barriere mit einer winzigen, aber kontinuierlichen Wahrscheinlichkeit ($approx 10^(-8)$ pro Stoß) zu durchtunneln, was den Wasserstoff-Brennzyklus stabil über Milliarden Jahre antreibt.
+ *Inversionsschwingung im Ammoniak-Molekül ($"NH"_3$):*
  Das Stickstoffatom besitzt in der Pyramidenstruktur des $"NH"_3$-Moleküls zwei energetisch vollkommen symmetrische Gleichgewichtslagen oberhalb und unterhalb der Ebene der drei Wasserstoffatome, getrennt durch eine Potentialbarriere von $approx 0.25 thin "eV"$. Das N-Atom tunnelt mit einer Frequenz von $nu approx 24 thin "GHz"$ kontinuierlich zwischen beiden Minima hin und her. Dies führt zu einer quantenmechanischen Tunnelaufspaltung der Niveaus und bildete die physikalische Grundlage für den Bau des ersten *Masers* (Gordon, Zeiger & Townes 1954).