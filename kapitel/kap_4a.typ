#import "../template.typ": *

== Das eindimensionale Kastenpotential

#intuition[
  Nachdem wir freie Teilchen und unbegrenzte Wellenpakete im kontinuierlichen Raum kennengelernt haben, stellt sich eine fundamentale Frage der Quantenphysik: *Was geschieht mit einer Materiewelle, wenn sie in einem endlichen Raumvolumen eingesperrt wird?*
  
  In der klassischen Mechanik prallt ein Teilchen zwischen zwei starren Wänden mit konstanter Geschwindigkeit hin und her; seine Energie kann dabei jeden beliebigen, kontinuierlichen Wert annehmen. 
  
  In der Quantenmechanik hingegen erzwingt die geometrische Raumbegrenzung feste Randbedingungen für die Wellenfunktion. Ähnlich wie bei einer beidseitig eingespannten mechanischen Saite oder einer elektromagnetischen Hohlraummode können sich im Kasten nur ganz bestimmte *stehende Materiewellen* ausbilden. Die Konsequenzen sind dramatisch:
  1. *Quantisierung der Energie:* Das kontinuierliche Energiespektrum bricht in diskrete, wohlseparierte Niveaus $E_n$ auf.
  2. *Nullpunktsenergie:* Der tiefste erreichbare Zustand besitzt eine strikt positive Energie $E_1 > 0$ – ein vollkommen ruhendes Teilchen ist quantenmechanisch unmöglich.
  3. *Dynamik als verallgemeinerte Interferenz:* Jede zeitliche Bewegung im Kasten lässt sich exakt als kohärente Überlagerung der stationären Energieeigenzustände verstehen.
]

=== Modell und Randbedingungen
Wir betrachten ein Quantenteilchen der Masse $m$, das sich entlang der $x$-Achse bewegt und durch unendlich hohe Potentialwände auf das endliche Intervall $[0, d]$ begrenzt ist:

#definition(title: "Eindimensionales Kastenpotential mit unendlich hohen Wänden")[
  Das Potential ist stückweise definiert durch:
  $ V(x) = cases(0 & quad "für" 0 <= x <= d quad ("Kasteninneres"), oo & quad "für" x < 0 "und" x > d quad ("klassisch verbotener Bereich")) $
  wobei $d$ die Breite des Kastens bezeichnet.
]

*Physikalische Randbedingungen an den Wänden:*
Außerhalb des Kastens ($x < 0$ und $x > d$) ist das Potential unendlich hoch ($V_0 arrow.r oo$). Da die Gesamtenergie des Teilchens endlich ist, kann es die unendlich hohe Potentialbarriere nicht überwinden. 
Die Aufenthaltswahrscheinlichkeitsdichte muss im Außenraum identisch verschwinden:
$ P(x) = |psi(x)|^2 = 0 quad "für" x < 0 "und" x > d $
Aus der Stetigkeitsforderung der quantenmechanischen Wellenfunktion folgt zwingend, dass die Amplituden an den Kastenrändern exakt zu Null werden müssen (Dirichlet-Randbedingungen):
$ psi(0) = 0 quad "und" quad psi(d) = 0 $

=== Stationäre Schrödingergleichung und Wellenzahlquantisierung
Im Kasteninneren ($0 < x < d$) verschwindet das Potential ($V(x) = 0$). Die stationäre (zeitunabhängige) Schrödingergleichung lautet daher formidentisch zum freien Teilchen:
$ op(H) psi_E (x) = E psi_E (x) quad arrow.r quad - frac(planck^2, 2m) frac(d^2 psi_E (x), d x^2) = E psi_E (x) $
Mit der Definition der Wellenzahl $k = sqrt((2 m E) / planck^2) >= 0$ vereinfacht sich dies zur Schwingungsgleichung:
$ frac(d^2 psi_E (x), d x^2) + k^2 psi_E (x) = 0 $

#herleitung(title: "Herleitung der Eigenfunktionen und Quantisierungsbedingung")[
  Die allgemeine Lösung der linearen homogenen Differentialgleichung 2. Ordnung lautet:
  $ psi_E (x) = A e^(i k x) + B e^(-i k x) = C sin(k x) + D cos(k x) $
  
  + *Erste Randbedingung bei $x = 0$:*
    $ psi_E (0) = A + B = 0 quad arrow.r quad B = -A quad ("bzw." D = 0) $
    Damit reduziert sich die Wellenfunktion auf eine reine Sinusschwingung:
    $ psi_E (x) = A (e^(i k x) - e^(-i k x)) = 2 i A sin(k x) = C sin(k x) $
  
  + *Zweite Randbedingung bei $x = d$:*
    $ psi_E (d) = C sin(k d) = 0 $
    Da eine nichttriviale Lösung $C != 0$ gesucht ist (für $C = 0$ würde das Teilchen nirgends existieren), muss die Sinusfunktion an der Stelle $k d$ eine Nullstelle besitzen:
    $ k d = n pi quad arrow.r quad k_n = frac(n pi, d) quad (n in ZZ) $
  
  + *Diskussion der Quantenzahl $n$:*
    - *Ausschluss von $n = 0$:* Für $n = 0$ wäre $k = 0$ und somit $psi(x) = C sin(0) equiv 0$. Eine identisch verschwindende Wellenfunktion kann nicht auf $1$ normiert werden; ein Zustand mit $n = 0$ existiert physikalisch nicht.
    - *Ausschluss negativer $n$:* Wegen $sin(-u) = -sin(u)$ liefert ein negatives $n$ lediglich denselben Zustand bis auf einen unphysikalischen globalen Phasenfaktor $-1 = e^(i pi)$.
    - *Zulässige Quantenzahlen:* Die physikalisch unterscheidbaren Zustände werden exakt durch die positiven natürlichen Zahlen parametrisiert:
      $ n in {1, 2, 3, 4, dots} $
]

=== Normierung und Orthonormalität
Zur Bestimmung der Amplitude $C$ fordern wir, dass sich das Teilchen mit Sicherheit im Kasten aufhält:
$ integral_(-oo)^oo |psi_n (x)|^2 d x = integral_0^d |C|^2 sin^2(frac(n pi, d) x) d x = |C|^2 dot frac(d, 2) limits(=)^"!" 1 $
Daraus ergibt sich die reelle Normierungskonstante zu $C = sqrt(2 / d)$ (bis auf eine frei wählbare globale Phase $e^(i phi.alt)$).

#definition(title: "Normierte Energieeigenfunktionen des Kastenpotentials")[
  Die stationären Ortswellenfunktionen lauten:
  $ psi_n (x) = braket(x, n) = sqrt(frac(2, d)) sin(frac(n pi, d) x) quad (0 <= x <= d) $
]

*Orthonormalitätsrelation:*
Die Energieeigenfunktionen bilden eine Orthonormalbasis des Hilbertraums $L^2([0, d])$:
$ braket(n, m) = integral_0^d psi_n^*(x) psi_m (x) d x = frac(2, d) integral_0^d sin(frac(n pi, d) x) sin(frac(m pi, d) x) d x = delta_(n m) = cases(1 & quad "für" n = m, 0 & quad "für" n != m) $

=== Diskrete Energieeigenwerte und Nullpunktsenergie
Aus der Relation $E = (planck^2 k^2) / (2m)$ folgt unmittelbar das diskrete Energiespektrum:

#definition(title: "Energieeigenwerte des Kastenpotentials")[
  Die quantisierten Energieniveaus lauten:
  $ E_n = frac(planck^2 k_n^2, 2m) = frac(planck^2 pi^2, 2 m d^2) n^2 = frac(h^2, 8 m d^2) n^2 = n^2 E_1 $
  mit der Grundzustandsenergie $E_g = E_1 = frac(planck^2 pi^2, 2 m d^2)$.
]

*Charakteristische Eigenschaften des Energiespektrums:*
+ *Quadratische Skalierung mit $n$:*
  Die Energieniveaus wachsen proportional zu $n^2$:
  $ E_1 = E_g, quad E_2 = 4 E_g, quad E_3 = 9 E_g, quad E_4 = 16 E_g, dots $
  Der energetische Abstand benachbarter Niveaus spreizt sich linear auf:
  $ Delta E_(n -> n+1) = E_(n+1) - E_n = (2n + 1) E_1 $
+ *Inverse Abhängigkeit vom Kastenvolumen ($1/d^2$):*
  Wird der Kasten komprimiert ($d$ verkleinert), steigen alle Energieniveaus drastisch an. Im makroskopischen Limes ($d arrow.r oo$) rücken die Niveaus infinitesimal dicht zusammen und gehen stetig in das klassische Kontinuum über.
+ *Nullpunktsenergie und Heisenbergsche Unschärferelation:*
  Der Grundzustand $n = 1$ besitzt eine strikt positive Energie $E_1 > 0$ (Demtröder Kap. 4.2.4):
  Da das Teilchen auf den Bereich $Delta x <= d$ eingesperrt ist, erzwingt die Unschärferelation eine minimale Impulsunschärfe:
  $ Delta p >= frac(planck, 2 Delta x) approx frac(planck, 2 d) $
  Folglich muss die mittlere kinetische Energie strikt größer als Null sein:
  $ expval(E_"kin") = frac(expval(p^2), 2m) >= frac((Delta p)^2, 2m) > 0 $
  Ein Zustand mit $E = 0$ würde bedeuten, dass das Teilchen gleichzeitig einen exakt scharfen Impuls $p = 0$ ($Delta p = 0$) und einen beschränkten Ort besitzt – was das Unschärfeprinzip fundamental verbietet.
+ *Knotensatz:*
  Die Eigenfunktion $psi_n (x)$ besitzt innerhalb des offenen Intervalls $(0, d)$ exakt $n - 1$ isolierte Nullstellen (Knoten):
  - $n = 1$ (Grundzustand): $0$ Knoten (reiner Schwingungsbauch).
  - $n = 2$ (1. angeregter Zustand): $1$ Knoten bei $x = d / 2$.
  - $n = 3$ (2. angeregter Zustand): $2$ Knoten bei $x = d / 3$ und $x = (2 d) / 3$.
  Allgemein gilt in der Quantenmechanik: *Je mehr Knoten eine Wellenfunktion besitzt, desto stärker ist ihre räumliche Krümmung ($(partial^2 psi) / (partial x^2)$) und desto höher ist ihre kinetische Energie.*

#diagram(caption: [Energieniveaus (quadratischer Abstand $E prop n^2$) und zugehörige Eigenfunktionen $psi_n (x)$ im Kastenpotential.], {
  import draw: *
  // Potentialwände
  line((-3.0, 0), (-3.0, 4.4), stroke: 2pt + black)
  line((3.0, 0), (3.0, 4.4), stroke: 2pt + black)
  line((-3.6, 0), (3.6, 0), stroke: 1pt + black, mark: (end: ">"))
  content((3.65, 0.12), text(size: 8.5pt)[$x$], anchor: "south-west", padding: 2pt)
  
  // Wand-Schraffuren und Beschriftungen
  content((-3.0, -0.25), text(size: 8.5pt)[$x = 0$], anchor: "north", padding: 2pt)
  content((3.0, -0.25), text(size: 8.5pt)[$x = d$], anchor: "north", padding: 2pt)
  content((-3.0, 4.55), text(size: 8.5pt)[$V = oo$], anchor: "south", padding: 2pt)
  content((3.0, 4.55), text(size: 8.5pt)[$V = oo$], anchor: "south", padding: 2pt)
  content((0.0, -0.25), text(size: 8.5pt)[$V = 0$], anchor: "north", padding: 2pt)
  
  let pts(n, y0, amp) = range(0, 61).map(i => {
    let u = i / 60
    let x = -3.0 + 6.0 * u
    (x, y0 + amp * calc.sin(n * calc.pi * u))
  })

  // Niveau n = 1 (E_1 = 0.4 über Grundlinie)
  line((-3.0, 0.4), (3.0, 0.4), stroke: (thickness: 0.8pt, dash: "dashed", paint: luma(120)))
  content((-3.2, 0.4), text(size: 8.5pt)[$E_1 = E_g$], anchor: "east", padding: 2pt)
  line(..pts(1, 0.4, 0.42), stroke: 1.6pt + rgb("1c499c"))
  content((3.2, 0.55), text(size: 8.5pt, fill: rgb("1c499c"))[$psi_1 (x)$], anchor: "west", padding: 2pt)
  
  // Niveau n = 2 (E_2 = 1.6 über Grundlinie)
  line((-3.0, 1.6), (3.0, 1.6), stroke: (thickness: 0.8pt, dash: "dashed", paint: luma(120)))
  content((-3.2, 1.6), text(size: 8.5pt)[$E_2 = 4 E_g$], anchor: "east", padding: 2pt)
  line(..pts(2, 1.6, 0.42), stroke: 1.6pt + rgb("2b8a3e"))
  content((3.2, 1.6), text(size: 8.5pt, fill: rgb("2b8a3e"))[$psi_2 (x)$], anchor: "west", padding: 2pt)
  
  // Niveau n = 3 (E_3 = 3.6 über Grundlinie)
  line((-3.0, 3.6), (3.0, 3.6), stroke: (thickness: 0.8pt, dash: "dashed", paint: luma(120)))
  content((-3.2, 3.6), text(size: 8.5pt)[$E_3 = 9 E_g$], anchor: "east", padding: 2pt)
  line(..pts(3, 3.6, 0.42), stroke: 1.6pt + rgb("c92a2a"))
  content((3.2, 3.6), text(size: 8.5pt, fill: rgb("c92a2a"))[$psi_3 (x)$], anchor: "west", padding: 2pt)
})

=== Wahrscheinlichkeitsdichten und Korrespondenzprinzip
Die Aufenthaltswahrscheinlichkeitsdichte im Zustand $n$ ist durch das Betragsquadrat gegeben:
$ P_n (x) = |psi_n (x)|^2 = frac(2, d) sin^2(frac(n pi, d) x) = frac(1, d) [ 1 - cos(frac(2 n pi, d) x) ] $

*Vergleich mit der klassischen Mechanik:*
- *Klassisches Teilchen:* Ein klassisches Teilchen bewegt sich zwischen $x = 0$ und $x = d$ mit konstanter Geschwindigkeit $v$. Seine klassische Aufenthaltswahrscheinlichkeitsdichte ist überall vollkommen konstant:
  $ P_"klass" (x) = frac(1, d) $
- *Quantenmechanisches Teilchen bei kleinem $n$:*
  Für kleine Quantenzahlen weicht $P_n (x)$ maximal von der klassischen Gleichverteilung ab. Im Grundzustand ($n = 1$) ist die Wahrscheinlichkeit in der Kastenmitte ($x = d/2$) mit $P_1(d/2) = 2/d$ doppelt so hoch wie der klassische Wert, während sie an den Rändern auf Null abfällt. Für $n = 2$ ist das Teilchen in der Mitte gar nicht anzutreffen ($P_2(d/2) = 0$), obwohl es sich links und rechts davon mit hoher Wahrscheinlichkeit aufhält!
- *Bohrsches Korrespondenzprinzip ($n >> 1$):*
  Für sehr große Quantenzahlen oszilliert der Kosinus-Term $cos((2 n pi x) / d)$ extrem rasch im Raum. Jedes makroskopische Messgerät mit endlicher Ortsauflösung mittelt über viele Schwingungsperioden hinweg:
  $ overline(P_n (x)) = frac(1, d) [ 1 - overline(cos(frac(2 n pi, d) x)) ] = frac(1, d) dot (1 - 0) = frac(1, d) = P_"klass" (x) $
  Im Limes großer Quantenzahlen geht die quantenmechanische Aufenthaltswahrscheinlichkeit exakt in die klassische Gleichverteilung über!

#diagram(caption: [Aufenthaltswahrscheinlichkeitsdichten $|psi_n (x)|^2$ für $n = 1, 2, 3$ im Vergleich zur klassischen Gleichverteilung $1/d$.], {
  import draw: *
  // Potentialwände
  line((-3.0, 0), (-3.0, 4.3), stroke: 2pt + black)
  line((3.0, 0), (3.0, 4.3), stroke: 2pt + black)
  line((-3.5, 0), (3.5, 0), stroke: 1pt + black, mark: (end: ">"))
  content((3.55, 0.12), text(size: 8.5pt)[$x$], anchor: "south-west", padding: 2pt)
  content((-3.0, -0.25), text(size: 8.5pt)[$0$], anchor: "north", padding: 2pt)
  content((3.0, -0.25), text(size: 8.5pt)[$d$], anchor: "north", padding: 2pt)

  let prob_pts(n, y0, amp) = range(0, 81).map(i => {
    let u = i / 80
    let x = -3.0 + 6.0 * u
    let s = calc.sin(n * calc.pi * u)
    (x, y0 + amp * s * s)
  })
  
  // Niveau n = 1 Grundlinie bei y = 0.2
  line((-3.0, 0.2), (3.0, 0.2), stroke: 0.6pt + luma(150))
  line((-3.0, 0.6), (3.0, 0.6), stroke: (thickness: 0.8pt, dash: "dashed", paint: rgb("e67700")))
  content((3.15, 0.6), text(size: 8pt, fill: rgb("e67700"))[$P_"klass"$], anchor: "west", padding: 2pt)
  line(..prob_pts(1, 0.2, 0.8), stroke: 1.6pt + rgb("1c499c"))
  content((-3.2, 0.6), text(size: 8.5pt, fill: rgb("1c499c"))[$n = 1$], anchor: "east", padding: 2pt)
  
  // Niveau n = 2 Grundlinie bei y = 1.6
  line((-3.0, 1.6), (3.0, 1.6), stroke: 0.6pt + luma(150))
  line((-3.0, 2.0), (3.0, 2.0), stroke: (thickness: 0.8pt, dash: "dashed", paint: rgb("e67700")))
  line(..prob_pts(2, 1.6, 0.8), stroke: 1.6pt + rgb("2b8a3e"))
  content((-3.2, 2.0), text(size: 8.5pt, fill: rgb("2b8a3e"))[$n = 2$], anchor: "east", padding: 2pt)
  
  // Niveau n = 3 Grundlinie bei y = 3.0
  line((-3.0, 3.0), (3.0, 3.0), stroke: 0.6pt + luma(150))
  line((-3.0, 3.4), (3.0, 3.4), stroke: (thickness: 0.8pt, dash: "dashed", paint: rgb("e67700")))
  line(..prob_pts(3, 3.0, 0.8), stroke: 1.6pt + rgb("c92a2a"))
  content((-3.2, 3.4), text(size: 8.5pt, fill: rgb("c92a2a"))[$n = 3$], anchor: "east", padding: 2pt)
})

#line(length: 100%, stroke: 0.5pt + luma(180))

== Zeitentwicklung von Superpositionen und Wellenpaketen

#intuition[
  Befindet sich ein Teilchen in einem reinen Energieeigenzustand $ket(n)$, so rotiert seine Wellenfunktion lediglich mit dem Phasenfaktor $e^(-i E_n t / planck)$. Das Betragsquadrat $|psi_n (x, t)|^2 = |psi_n (x)|^2$ bleibt absolut starr und zeitunabhängig (stationärer Zustand).
  
  Wie aber entsteht dynamische Bewegung im Kasten? 
  
  Echte Bewegung – wie das klassische Hin- und Herlaufen eines Teilchens oder Wellenpakets – entsteht erst durch die *kohärente Superposition mindestens zweier unterschiedlicher Energieeigenzustände*. Da verschiedene Niveaus mit unterschiedlichen Frequenzen $omega_n = E_n / planck$ phasenrotieren, treten quantenmechanische Interferenz-Schwebungen auf.
]

=== Zeitentwicklung eines Zweizustands-Superpositionszustands
Betrachten wir die gleichgewichtige Überlagerung des Grundzustands ($n = 1$) und des ersten angeregten Zustands ($n = 2$):
$ ket(psi(0)) = frac(1, sqrt(2)) ket(n = 1) + frac(1, sqrt(2)) ket(n = 2) $

#herleitung(title: "Räumliches Oszillieren der Aufenthaltswahrscheinlichkeitsdichte")[
  Gemäß der zeitabhängigen Schrödingergleichung evolviert jeder Basiszustand mit seiner eigenen Frequenz:
  $ Psi(x, t) = frac(1, sqrt(2)) psi_1(x) e^(-i frac(E_1, planck) t) + frac(1, sqrt(2)) psi_2(x) e^(-i frac(E_2, planck) t) $
  Klammern wir den gemeinsamen globalen Phasenfaktor $e^(-i frac(E_1, planck) t)$ aus:
  $ Psi(x, t) = frac(1, sqrt(2)) e^(-i frac(E_1, planck) t) [ psi_1(x) + psi_2(x) e^(-i frac(E_2 - E_1, planck) t) ] = frac(1, sqrt(2)) e^(-i omega_1 t) [ psi_1(x) + psi_2(x) e^(-i omega_(21) t) ] $
  mit der *Bohrschen Übergangskreisfrequenz*:
  $ omega_(21) = frac(E_2 - E_1, planck) = frac(4 E_1 - E_1, planck) = frac(3 E_1, planck) $
  
  Wir bilden die zeitabhängige Wahrscheinlichkeitsdichte $P(x, t) = |Psi(x, t)|^2$:
  $ P(x, t) = 1/2 |psi_1(x) + psi_2(x) e^(-i omega_(21) t)|^2 = 1/2 psi_1^2(x) + 1/2 psi_2^2(x) + psi_1(x) psi_2(x) cos(omega_(21) t) $
  
  *Diskussion des dynamischen Verhaltens:*
  - Zur Zeit $t = 0$ ($cos(0) = 1$): In der linken Kastenhälfte ($x < d/2$) haben $psi_1(x)$ und $psi_2(x)$ gleiches Vorzeichen (konstruktive Interferenz); in der rechten Hälfte entgegengesetztes Vorzeichen (destruktive Interferenz). Das Teilchen befindet sich überwiegend links.
  - Zur halben Periode $t_1 = pi / omega_(21)$ ($cos(pi) = -1$): Nun interferieren die Wellenfunktionen links destruktiv und rechts konstruktiv. Die Wahrscheinlichkeitsdichte hat sich vollständig in die rechte Kastenhälfte verlagert!
  - Zur vollen Periode $T = (2 pi) / omega_(21) = (2 pi planck) / (3 E_1)$: Das System kehrt exakt in seinen Ausgangszustand zurück.
  
  Der quantenmechanische Erwartungswert des Ortes oszilliert harmonisch hin und her:
  $ expval(x)(t) = frac(d, 2) - frac(16 d, 9 pi^2) cos(omega_21 t) $
  Dies beweist: *Klassische Teilchenbewegung ist die makroskopische Manifestation quantenmechanischer Zustandsschwebungen!*
]

=== Allgemeine Wellenpakete im Kasten und Fourier-Entwicklung
Ein beliebiges zur Zeit $t = 0$ im Kasten präpariertes Wellenpaket $psi_"wp" (x, t=0)$ lässt sich nach dem Vollständigkeitssatz in die diskrete Basis der Energieeigenzustände entwickeln:
$ ket(psi_"wp" (0)) = sum_(n=1)^oo c_n ket(n) quad arrow.r quad psi_"wp" (x, 0) = sum_(n=1)^oo c_n psi_n (x) $
Die komplexen Entwicklungskoeffizienten berechnen sich über das Skalarprodukt:
$ c_n = braket(n, psi_"wp" (0)) = integral_0^d psi_n^*(x) psi_"wp" (x, 0) d x = sqrt(frac(2, d)) integral_0^d sin(frac(n pi, d) x) psi_"wp" (x, 0) d x $
Nach der Bornschen Interpretation gibt $|c_n|^2$ die Wahrscheinlichkeit an, bei einer Energiemessung den Eigenwert $E_n$ zu messen:
$ sum_(n=1)^oo |c_n|^2 = 1 $

*Die allgemeine Zeitentwicklung lautet:*
$ ket(psi_"wp" (t)) = sum_(n=1)^oo c_n e^(-i frac(E_n, planck) t) ket(n) quad arrow.r quad psi_"wp" (x, t) = sum_(n=1)^oo c_n e^(-i frac(E_n, planck) t) sqrt(frac(2, d)) sin(frac(n pi, d) x) $

=== Symmetriebetrachtung: Das zentrierte Wellenpaket
Als aufschlussreiches Beispiel betrachten wir ein gaußförmiges Wellenpaket, das zur Zeit $t = 0$ exakt in der Mitte des Kastens ($x_0 = d / 2$) präpariert wird:

*Symmetrieanalyse der Entwicklungskoeffizienten:*
- Das Wellenpaket $psi_"wp" (x, 0)$ ist spiegelsymmetrisch bezüglich der Kastenmitte $x = d / 2$:
  $ psi_"wp" (d/2 + xi, 0) = psi_"wp" (d/2 - xi, 0) $
- Die Eigenfunktionen besitzen eine definierte Parität bezüglich $x = d / 2$:
  - Für *ungerade* $n = 1, 3, 5, dots$ ist $sin((n pi / d) x)$ *symmetrisch* um die Mitte.
  - Für *gerade* $n = 2, 4, 6, dots$ ist $sin((n pi / d) x)$ *antisymmetrisch* um die Mitte:
    $ psi_n (d/2 + xi) = - psi_n (d/2 - xi) $
- Das Überlappungsintegral eines symmetrischen Wellenpakets mit einer antisymmetrischen Eigenfunktion verschwindet exakt:
  $ c_2 = c_4 = c_6 = dots = 0 ! $
  Geradzahlige Niveaus werden überhaupt nicht angeregt!

*Verteilung der Besetzungswahrscheinlichkeiten:*
Für die ungeraden Moden $n = 1, 3, 5, 7, dots$ fallen die Koeffizienten $|c_n|^2$ mit wachsendem $n$ gaußförmig ab. Dies entspricht der *diskreten Fourier-Transformation* des stetigen Wellenpakets auf das endliche Kastenintervall.

=== Physikalische Anwendungen des Kastenmodells
Obwohl das Kastenpotential mit unendlich hohen Wänden ein idealisiertes Modell darstellt, liefert es in vielen Bereichen der modernen Festkörper- und Molekülphysik hervorragende quantitative Beschreibungen. Alle folgenden Beispiele beruhen auf demselben Grundprinzip wie bei einer eingespannten Gitarrensaite: Je enger der räumliche Kasten der Breite $d$ ist, desto größer werden die Abstände zwischen den erlaubten Energiestufen ($E_n prop 1 \/ d^2$).

+ *Konjugierte organische Farbstoffmoleküle:*
  In langgestreckten Kohlenwasserstoffketten mit abwechselnden Einfach- und Doppelbindungen (Polyen-Farbstoffe wie $beta$-Carotin) können sich bestimmte Elektronen ($pi$-Elektronen) entlang der gesamten Molekülkette nahezu widerstandsfrei wie in einem eindimensionalen Kasten bewegen. Kurze Ketten haben wegen des kleinen $d$ sehr große Energiesprünge und absorbieren deshalb nur energiereiches, unsichtbares UV-Licht – solche Moleküle erscheinen farblos. Längere Ketten wie $beta$-Carotin verkleinern den Energieabstand so weit, dass bereits blau-grünes Licht aus dem sichtbaren Spektrum absorbiert wird; im reflektierten Restlicht erscheint das Molekül daher in der Komplementärfarbe Orange.
+ *Halbleiter-Quantenpunkte (Quantum Dots / Künstliche Atome):*
  In einem großen Halbleiterkristall liegen unzählige Atome zusammen, sodass die erlaubten Elektronenenergien zu breiten, nahezu kontinuierlichen Energiebändern verschmelzen. Schrumpft man den Halbleiter jedoch auf winzige Nanokügelchen (z. B. CdSe oder GaAs mit $d approx 2$ bis $10 thin "nm"$), werden die Elektronen in allen drei Raumrichtungen eng eingesperrt – es entsteht ein „künstliches Atom“ mit wieder scharfen, diskreten Kasten-Energiestufen. Kleine Kügelchen besitzen große Energieabstände und leuchten daher blau, größere Kügelchen haben kleinere Energieabstände und leuchten rot. Die Farbe eines QLED-Displays lässt sich somit allein über die Nanopartikelgröße einstellen.
+ *Fermi-Gas freier Elektronen im Metall (Sommerfeld-Modell):*
  Die Leitungselektronen eines makroskopischen Metallstücks des Volumens $V = L^3$ bewegen sich praktisch frei durch den gesamten Kristall wie in einem riesigen dreidimensionalen Kasten mit extrem dicht liegenden Energiestufen. Nach dem Pauli-Prinzip dürfen nicht alle Elektronen in den Grundzustand $n = 1$ fallen, sondern müssen die quantenmechanische Energieleiter von unten nach oben Stufe für Stufe bis zur *Fermi-Energie* $E_F$ auffüllen. Elektronen tief im Inneren dieses „Sees“ können kleine Wärmeenergien ($k_B T << E_F$) gar nicht aufnehmen, weil alle benachbarten Energiestufen direkt über ihnen bereits besetzt sind. Daher nehmen nur die obersten Elektronen nahe $E_F$ an thermischen Anregungen und am Ladungstransport teil – was sowohl die überraschend kleine elektronische Wärmekapazität als auch die elektrische Leitfähigkeit von Metallen erklärt.

#simulation("06_kastenpotential.html", "Eindimensionales Kastenpotential & Quantensuperposition")[
  Stelle beliebige Überlagerungen der ersten fünf Energieeigenzustände $ket(1)$ bis $ket(5)$ ein, vergleiche stationäre Eigenzustände mit schwingenden Superpositionen und verfolge $|psi(x,t)|^2$, $Re psi$, $Im psi$ sowie $expval(x)(t)$ in Echtzeit.
]

#line(length: 100%, stroke: 0.5pt + luma(180))

#uebung(title: "Bezug zu Blatt 07")[
  Die quantitative Behandlung des Kastenpotentials und seine spektroskopische Anwendung auf reale Moleküle ist der Kern von Aufgabe 7.3 des Übungsblatts 07:

  *Aufgabe 7.3 (Zustände im Kastenpotential und $beta$-Carotin):*
  + *Randbedingungen (Teilaufgabe 1):*
    Da das Teilchen den Bereich außerhalb des Kastens mit unendlich hoher Potentialwand nicht betreten kann, verschwindet die Aufenthaltswahrscheinlichkeit dort identisch. Aus der Stetigkeit der Wellenfunktion folgen die Dirichlet-Randbedingungen an den Kastenrändern:
    $ psi(x) = 0 quad "für" x <= 0 "und" x >= d $

  + *Allgemeine Form der Energieeigenzustände (Teilaufgabe 2):*
    Beschränkt auf das Kasteninnere ($V(x) = 0$) lautet der Hamilton-Operator in Ortsdarstellung $op(H) = - frac(planck^2, 2m) frac(d^2, d x^2)$.
    Mit dem Ansatz ebener Wellen $psi(x) = A sin(k x) + B cos(k x)$ erzwingt die Randbedingung bei $x = 0$ sofort $B = 0$. Die Bedingung bei $x = d$ fordert $sin(k d) = 0$, woraus die Wellenzahlquantisierung $k_n = (n pi) / d$ resultiert.
    Die normierten Eigenzustände lauten:
    $ psi_n (x) = braket(x, n) = sqrt(frac(2, d)) e^(i phi.alt) sin(frac(n pi, d) x) $
    mit den diskreten Eigenenergien:
    $ E_n = frac(planck^2, 2m) (frac(n pi, d))^2 = frac(planck^2 pi^2, 2 m d^2) n^2 = frac(h^2, 8 m d^2) n^2 $

  + *Knotenanzahl und Wahrscheinlichkeitsdichten (Teilaufgabe 3):*
    Die Anzahl der Nullstellen (Knoten) der Wellenfunktion $psi_n (x)$ im offenen Kasteninneren $(0, d)$ beträgt exakt:
    $ N_"Knoten" = n - 1 $
    - $n = 1$: $0$ Knoten (reiner Bauch).
    - $n = 2$: $1$ Knoten bei $x = d / 2$.
    - $n = 3$: $2$ Knoten bei $x = d / 3$ und $x = (2 d) / 3$.

  + *Molekülmodell für konjugierte Polyene (Teilaufgabe 4):*
    Der orange Naturfarbstoff $beta$-Carotin ist ein langgestrecktes Molekül mit abwechselnden Einfach- und Doppelbindungen. Die schwach gebundenen $pi$-Elektronen sind näherungsweise in einem eindimensionalen Kasten der Breite $d = (N + 1) times 0.14 thin "nm"$ frei beweglich, wobei $N$ die Zahl der konjugierten Doppelbindungen ist:
    - Universeller Skalierungsfaktor für ein freies Elektron ($m = m_e$):
      $ cal(E) = frac(pi^2 planck^2, 2 m_e) = frac(h^2, 8 m_e) approx 0.38 thin "eV nm"^2 $
      sodass die Energieniveaus der Skalierung $E_n = cal(E) dot (n / d)^2$ gehorchen.
    
    *Vergleich zwischen $beta$-Carotin ($N = 11$) und Butadien ($N = 2$):*
    - *$beta$-Carotin ($N = 11$ Doppelbindungen):*
      Kastenbreite: $d = (11 + 1) times 0.14 thin "nm" = 12 times 0.14 thin "nm" = 1.68 thin "nm"$.
      Grundzustandsenergie: $E_1 = (0.38 thin "eV nm"^2) / (1.68 thin "nm")^2 approx 0.1346 thin "eV" approx 0.135 thin "eV"$.
      Die untersten fünf Energieniveaus ($E_n = n^2 E_1$) berechnen sich zu:
      - $n = 1$: $E_1 approx 0.135 thin "eV"$
      - $n = 2$: $E_2 = 4 E_1 approx 0.539 thin "eV"$
      - $n = 3$: $E_3 = 9 E_1 approx 1.21 thin "eV"$
      - $n = 4$: $E_4 = 16 E_1 approx 2.15 thin "eV"$
      - $n = 5$: $E_5 = 25 E_1 approx 3.37 thin "eV"$
    
    - *Butadien ($N = 2$ Doppelbindungen):*
      Kastenbreite: $d = (2 + 1) times 0.14 thin "nm" = 3 times 0.14 thin "nm" = 0.42 thin "nm"$.
      Da der Kasten exakt viermal kürzer ist ($d_"Butadien" = d_beta / 4$), liegen alle Energieniveaus um den Faktor $4^2 = 16$ höher:
      Grundzustandsenergie: $E_1 = 16 times 0.1346 thin "eV" approx 2.15 thin "eV"$.
      - $n = 1$: $E_1 approx 2.15 thin "eV"$
      - $n = 2$: $E_2 = 4 E_1 approx 8.62 thin "eV"$
      - $n = 3$: $E_3 = 9 E_1 approx 19.4 thin "eV"$
      - $n = 4$: $E_4 = 16 E_1 approx 34.5 thin "eV"$
      - $n = 5$: $E_5 = 25 E_1 approx 53.9 thin "eV"$
    
    #table(
      columns: (1.5fr, 2.5fr, 2.5fr),
      align: (center, center, center),
      stroke: 0.5pt + luma(150),
      fill: (col, row) => if row == 0 { luma(235) } else { white },
      [*Zustand $n$*], [*$beta$-Carotin ($d = 1.68 thin "nm"$)*], [*Butadien ($d = 0.42 thin "nm"$)*],
      [$n = 1$], [$0.135 thin "eV"$], [$2.15 thin "eV"$],
      [$n = 2$], [$0.539 thin "eV"$], [$8.62 thin "eV"$],
      [$n = 3$], [$1.21 thin "eV"$], [$19.4 thin "eV"$],
      [$n = 4$], [$2.15 thin "eV"$], [$34.5 thin "eV"$],
      [$n = 5$], [$3.37 thin "eV"$], [$53.9 thin "eV"$]
    )
    
    *Spektroskopische Schlussfolgerung (Farbigkeit):*
    Jedes $pi$-Elektronenpaar besetzt nach dem Pauli-Prinzip ein Energieniveau mit antiparallelem Spin ($s = plus.minus 1/2$). 
    Beim $beta$-Carotin ($22$ $pi$-Elektronen) sind die Zustände von $n = 1$ bis $n = 11$ voll besetzt (HOMO = Highest Occupied Molecular Orbital). Die optische Anregung erfolgt in das niedrigste unbesetzte Niveau $n = 12$ (LUMO = Lowest Unoccupied Molecular Orbital):
    $ Delta E_"opt" = E_(12) - E_(11) = (12^2 - 11^2) E_1 = 23 E_1 approx 23 dot 0.135 thin "eV" approx 3.1 thin "eV" $
    Dies entspricht einer optischen Absorption im blau-grünen Spektralbereich ($lambda approx 450$ bis $490 thin "nm"$), wodurch das reflektierte Licht in der Komplementärfarbe Orange erstrahlt. 
    Beim kurzen Butadien ($4$ $pi$-Elektronen, HOMO $n = 2 arrow.r$ LUMO $n = 3$) beträgt die Anregungsenergie $Delta E = 5 E_1 approx 10.8 thin "eV"$, was tief im ultravioletten Spektralbereich liegt – Butadien ist für das menschliche Auge vollkommen farblos.
]