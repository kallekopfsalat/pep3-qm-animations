#import "../template.typ": *

== Das Wellenpaket

#intuition[
  Eine reine De-Broglie-Welle $psi(x, t) = e^(i (k x - omega t))$ besitzt einen exakt scharfen Impuls $p = planck k$, ist jedoch über den gesamten unendlichen Raum delokalisiert ($|psi(x)|^2 = 1$). Sie kann daher kein reales, lokalisierbares Teilchen beschreiben.
  
  Um ein physikalisches Teilchen im Raum einzugrenzen, überlagert man unendlich viele ebene Wellen mit kontinuierlich verteilten Wellenzahlen $k$ zu einem *Wellenpaket* (Fourier-Synthese). Durch konstruktive Interferenz in einem begrenzten Raumgebiet und destruktive Interferenz außerhalb entsteht ein lokalisiertes Wellengebilde. 
  
  Das *Gaußsche Wellenpaket* nimmt hierbei eine herausragende Sonderstellung ein: Es minimiert das quantenmechanische Unschärfeprodukt und realisiert die absolut kleinstmögliche Orts- und Impulsunschärfe.
]

=== Definition des Gaußschen Wellenpakets zur Zeit $t = 0$
Betrachten wir ein eindimensionales freies Teilchen, das zur Zeit $t = 0$ um den Ursprung $x = 0$ lokalisiert ist und sich mit dem mittleren Impuls $p_0 = planck k_0$ bewegt:

#definition(title: "Ortswellenfunktion des Gaußschen Wellenpakets")[
  Die normierte Wellenfunktion zur Zeit $t = 0$ lautet:
  $ psi(x, t = 0) = (frac(2, pi a^2))^(1/4) e^(- x^2 / a^2) e^(i k_0 x) $
  wobei $a$ den charakteristischen Breitenparameter bezeichnet.
]

*Eigenschaften der Verteilung zur Zeit $t = 0$:*
- *Spitzenwert:* Im Zentrum $x = 0$ beträgt die Amplitude $psi_0 = (frac(2, pi a^2))^(1/4)$.
- *Abfall der Amplitude:* Bei $x = plus.minus a$ sinkt der Betrag auf:
  $ |psi(plus.minus a, 0)| = psi_0 e^(-1) approx 0.368 thin psi_0 $
- *Wahrscheinlichkeitsdichte:*
  $ P(x) = |psi(x, 0)|^2 = (frac(2, pi a^2))^(1/2) e^(- 2 x^2 / a^2) $
  Die Gesamtnormierung ist exakt eins:
  $ integral_(-oo)^oo P(x) d x = sqrt(frac(2, pi a^2)) integral_(-oo)^oo e^(- 2 x^2 / a^2) d x = sqrt(frac(2, pi a^2)) dot sqrt(frac(pi a^2, 2)) = 1 $
- *Ortsunschärfe ($1/sqrt(e)$-Breite der Wahrscheinlichkeitsdichte):*
  Für $x = plus.minus a / 2$ ist $P(x) = P_0 e^(-1/2) = P_0 / sqrt(e)$.
  Die quantenmechanische Standardabweichung (Root-Mean-Square) berechnet sich zu:
  $ Delta x = sqrt(expval(x^2) - expval(x)^2) = a / 2 $

=== Darstellung im Impulsraum (Fourier-Transformation)
Die Impulswellenfunktion $tilde(psi)(k)$ erhalten wir durch Projektion auf die kontinuierliche Impulsbasis $bra(k)$:
$ tilde(psi)(k) = braket(k, psi) = frac(1, sqrt(2 pi)) integral_(-oo)^oo d x psi(x, 0) e^(-i k x) = frac(1, sqrt(2 pi)) (frac(2, pi a^2))^(1/4) integral_(-oo)^oo d x e^(- x^2 / a^2) e^(-i (k - k_0) x) $

#herleitung(title: "Gauß-Integration im Impulsraum")[
  Mit dem Standard-Gaußintegral $integral_(-oo)^oo e^(-alpha x^2 + beta x) d x = sqrt(frac(pi, alpha)) e^(beta^2 / (4 alpha))$ für $alpha = 1 / a^2$ und $beta = -i (k - k_0)$:
  $ tilde(psi)(k) = frac(1, sqrt(2 pi)) (frac(2, pi a^2))^(1/4) dot sqrt(pi a^2) exp(- frac((k - k_0)^2 a^2, 4)) = (frac(a^2, 2 pi))^(1/4) exp(- frac(a^2, 4) (k - k_0)^2) $
]

*Eigenschaften im Impulsraum:*
- Die Wahrscheinlichkeitsverteilung im Impulsraum lautet:
  $ P(k) = |tilde(psi)(k)|^2 = (frac(a^2, 2 pi))^(1/2) exp(- frac(a^2, 2) (k - k_0)^2) = frac(1, sqrt(2 pi) Delta k) exp(- frac((k - k_0)^2, 2 Delta k^2)) $
- Durch Koeffizientenvergleich identifiziert man die Impulsbreite:
  $ Delta k = 1 / a quad arrow.r quad Delta p = planck Delta k = planck / a $

#diagram(caption: "Gaußsches Wellenpaket im Ortsraum und zugehörige Verteilung im Impulsraum.", {
  import draw: *
  // Linke Seite: Ortsraum |psi(x)|^2
  line((-4.5, 0), (-0.5, 0), stroke: 1pt + black, mark: (end: ">"))
  content((-0.5, -0.35), text(size: 8.5pt)[$x$], anchor: "north-east", padding: 2pt, fill: white)
  line((-2.5, -0.2), (-2.5, 3.2), stroke: 1pt + black, mark: (end: ">"))
  content((-2.5, 3.35), text(size: 8.5pt)[$P(x) = |psi(x)|^2$], anchor: "south", padding: 2pt, fill: white)
  
  let pts-x = range(0, 77).map(i => {
    let dx = -1.9 + i * 0.05
    (-2.5 + dx, 2.8 * calc.exp(-2 * dx * dx / 0.72))
  })
  
  // Gaußglocke Ortsraum (Breite a = 1.6, Delta x = 0.8)
  line(..pts-x, stroke: 1.8pt + rgb("1c499c"))
  content((-2.35, 2.85), text(size: 8.5pt)[$P_0$], anchor: "west", padding: 2pt, fill: white)
  
  // Breite Delta x Markierung
  line((-3.1, 1.7), (-1.9, 1.7), stroke: 0.8pt + rgb("c92a2a"), mark: (start: ">", end: ">"))
  content((-2.5, 1.95), text(size: 8.5pt)[$2 Delta x = a$], anchor: "south", padding: 2pt, fill: white)
  
  // Rechte Seite: Impulsraum |psi(k)|^2
  line((0.5, 0), (4.5, 0), stroke: 1pt + black, mark: (end: ">"))
  content((4.5, -0.35), text(size: 8.5pt)[$k$], anchor: "north-east", padding: 2pt, fill: white)
  line((2.5, -0.2), (2.5, 3.2), stroke: 1pt + black, mark: (end: ">"))
  content((2.5, 3.35), text(size: 8.5pt)[$P(k) = |tilde(psi)(k)|^2$], anchor: "south", padding: 2pt, fill: white)
  
  let pts-k = range(0, 77).map(i => {
    let dk = -1.9 + i * 0.05
    (2.5 + dk, 2.8 * calc.exp(-2 * dk * dk / 0.72))
  })
  
  // Gaußglocke Impulsraum (Breite Delta k = 1/a)
  line(..pts-k, stroke: 1.8pt + rgb("2b8a3e"))
  content((2.5, -0.35), text(size: 8.5pt)[$k_0$], anchor: "north", padding: 2pt, fill: white)
  
  // Breite Delta k Markierung
  line((1.9, 1.7), (3.1, 1.7), stroke: 0.8pt + rgb("c92a2a"), mark: (start: ">", end: ">"))
  content((2.5, 1.95), text(size: 8.5pt)[$2 Delta k = 2 / a$], anchor: "south", padding: 2pt, fill: white)
})

#definition(title: "Heisenbergsche Unschärferelation des Minimalpakets")[
  Multipliziert man die Ortsunschärfe $Delta x$ mit der Impulsunschärfe $Delta p$:
  $ Delta x dot Delta p = planck Delta x dot Delta k = planck dot (frac(a, 2)) dot (frac(1, a)) = frac(planck, 2) $
  Das Gaußsche Wellenpaket nimmt das theoretische absolute Minimum der Heisenbergschen Unschärferelation an:
  $ Delta x dot Delta p >= frac(planck, 2) $
  Da zur Zeit $t = 0$ keine ortsabhängige komplexe Phase vorliegt ($phi.alt(x) = 0$), spricht man von einem *ungechirpten Minimalpaket* mit konstanter Phasenbeziehung.
]

=== Experimentelle Detektion: Klicks und Ensemble-Mittelwert
Die kontinuierliche Wahrscheinlichkeitsdichte $P(x) = |psi(x)|^2$ darf nicht so missverstanden werden, als sei das Teilchen selbst wie eine Ladungswolke im Raum verschmiert.
Wird ein einzelnes Teilchen in einem Ortsdetektor (z. B. Array aus Pixeldetektoren) nachgewiesen, registriert stets genau ein einzelner Detektor ein ganzzahliges Klick-Signal ($\# 1, \# 2, \# 3, dots$). Erst durch wiederholte Messung an einem identisch präparierten Ensemble formt sich die Gaußsche Häufigkeitsverteilung exakt ab.

#line(length: 100%, stroke: 0.5pt + luma(180))

== Allgemeine Ausbreitung eines Wellenpakets

#intuition[
  Wie bewegt sich ein Wellenpaket durch den Raum? 
  
  Während im Impulsraum die Zeitentwicklung für jede Fourier-Komponente lediglich aus einer Phasendrehung $e^(-i omega(k) t)$ besteht, zeigt die Rücktransformation in den Ortsraum zwei konkurrierende Phänomene:
  1. *Schwerpunktsbewegung:* Das Zentrum des Pakets wandert mit der *Gruppengeschwindigkeit* $v_g = (partial omega) / (partial k)$, die exakt der klassischen Teilchengeschwindigkeit entspricht.
  2. *Zerfließen (Dispersion):* Da Teilwellen mit unterschiedlichem Impuls wegen $omega prop k^2$ unterschiedliche Phasengeschwindigkeiten besitzen, dephasiert das Paket. Die räumliche Breite nimmt mit der Zeit unaufhaltsam zu.
]

=== Taylor-Entwicklung der Dispersionsrelation
Ein beliebiges Wellenpaket breite sich im freien Raum aus:
$ psi(x, t) = frac(1, sqrt(2 pi)) integral_(-oo)^oo d k tilde(psi)(k) e^(i (k x - omega(k) t)) $

Ist das Impulsspektrum um $k_0$ scharf konzentriert ($Delta k << k_0$), entwickeln wir die Dispersionsrelation $omega(k)$ in eine Taylor-Reihe um $k_0$:
$ omega(k) approx omega(k_0) + lr(frac(partial omega, partial k) bar.v)_(k = k_0) (k - k_0) + 1/2 lr(frac(partial^2 omega, partial k^2) bar.v)_(k = k_0) (k - k_0)^2 = omega_0 + omega' (k - k_0) + frac(omega'', 2) (k - k_0)^2 $

Setzen wir $K = k - k_0$ in das Fourier-Integral ein:
$ psi(x, t) approx e^(i (k_0 x - omega_0 t)) integral_(-oo)^oo d K tilde(psi)(K + k_0) e^(i K x) e^(-i (omega' K + frac(omega'', 2) K^2) t) $
$ psi(x, t) = e^(i (k_0 x - omega_0 t)) dot f(x, t) $

#definition(title: "Trägerwelle und Einhüllende")[
  Die Wellenfunktion separiert sich in zwei Faktoren:
  + *De-Broglie-Trägerwelle:* $e^(i (k_0 x - omega_0 t))$ mit der zentralen Wellenlänge $lambda_0 = (2 pi) / k_0$ und Phasengeschwindigkeit $v_"ph" = omega_0 / k_0$.
  + *Modulierende Einhüllende:*
    $ f(x, t) = integral_(-oo)^oo d K tilde(psi)(K + k_0) e^(-i [ (omega' t - x) K + frac(omega'', 2) K^2 t ]) $
]

=== Physikalische Diskussion der Ordnungen
- *0. und 1. Ordnung ($omega'' = 0$):*
  Verschwindet die zweite Ableitung ($omega'' = 0$, dispersionsfreier Grenzfall wie bei Photonen im Vakuum), hängt die Einhüllende nur von der Kombination $omega' t - x$ ab:
  $ f(x, t) = f(v_g t - x) $
  Die Einhüllende bewegt sich starr und ohne Formänderung mit der *Gruppengeschwindigkeit*:
  $ v_g = omega' = lr(frac(partial omega, partial k) bar.v)_(k_0) = frac(planck k_0, m) = p_0 / m = v $
- *2. Ordnung ($omega'' = frac(partial^2 omega, partial k^2) = frac(planck, m) != 0$):*
  Der quadratische Phasenterm $e^(-i frac(omega'', 2) K^2 t)$ führt dazu, dass die spektralen Komponenten im Laufe der Zeit gegeneinander phasenverschoben werden. Dies bewirkt das unvermeidbare *Zerfließen (Auseinanderlaufen)* der Einhüllenden.

=== Exakte Zeitentwicklung des Gaußschen Wellenpakets
Für die nichtrelativistische Dispersion $omega(k) = (planck k^2) / (2m)$ lässt sich das Fourier-Integral eines Gaußschen Wellenpakets auch ohne Näherung analytisch exakt lösen und liefert:
$ psi(x, t) = (frac(2 a^2, pi))^(1/4) frac(e^(i phi.alt(t)), (a^4 + frac(4 planck^2 t^2, m^2))^(1/4)) e^(i k_0 x) exp(- frac((x - frac(planck k_0, m) t)^2, a^2 + frac(2 i planck t, m))) $

#herleitung(title: "Zeitabhängige Breite und Grenzfälle")[
  Durch Betragsquadratbildung eliminiert man die imaginären Phasenfaktoren im Exponenten:
  $ P(x, t) = |psi(x, t)|^2 = frac(1, sqrt(2 pi) Delta x(t)) exp(- frac((x - v_g t)^2, 2 Delta x(t)^2)) $
  mit der zeitabhängigen Standardabweichung:
  $ Delta x(t) = frac(a, 2) sqrt(1 + frac(4 planck^2 t^2, m^2 a^4)) = Delta x(0) sqrt(1 + frac(t^2, tau^2)) $
  wobei $tau = frac(m a^2, 2 planck) = frac(2 m (Delta x(0))^2, planck)$ die charakteristische *Zerfließzeit* darstellt.
  
  *Asymptotisches Verhalten für kurze und lange Zeiten:*
  + *Kleine Zeiten ($t << tau$):*
    Taylor-Entwicklung der Wurzel $sqrt(1 + x) approx 1 + x / 2$:
    $ Delta x(t) approx frac(a, 2) + frac(planck^2, m^2 a^3) t^2 + dots $
    Zu Beginn wächst die Breite nur parabolisch mit $t^2$. Die quantenmechanische Interferenz verzögert das anfängliche Auseinanderlaufen.
  + *Große Zeiten ($t >> tau$):*
    $ Delta x(t) approx frac(planck, m a) t = frac(Delta p, m) t = Delta v dot t $
    Asymptotisch expandiert das Wellenpaket streng linear in der Zeit mit der Geschwindigkeitsunschärfe $Delta v$.
]

*Konsequenz für schmale vs. breite Pakete:*
Ist ein Wellenpaket anfänglich extrem scharf lokalisiert ($a arrow.r 0$), so ist seine Impulsunschärfe gigantisch ($Delta p prop 1 / a$). Folglich divergiert die Zerfließrate $frac(planck, m a) arrow.r oo$: *Je schmaler ein Wellenpaket präpariert wird, desto rasanter zerfließt es für spätere Zeiten!*

#diagram(caption: [Zeitliches Zerfließen der Aufenthaltswahrscheinlichkeitsdichte für $t = 0$, $t = T$ und $t = 2 T$.], {
  import draw: *
  // Koordinatenachsen
  line((-4.5, 0), (4.5, 0), stroke: 1pt + black, mark: (end: ">"))
  content((4.5, -0.35), text(size: 8.5pt)[Ort $x - v_g t$], anchor: "north-east", padding: 2pt, fill: white)
  line((0, -0.2), (0, 3.45), stroke: 1pt + black, mark: (end: ">"))
  content((0, 3.6), text(size: 8.5pt)[$P(x, t)$], anchor: "south", padding: 2pt, fill: white)
  
  let pts-t0 = range(0, 141).map(i => {
    let x = -3.5 + i * 0.05
    (x, 3.0 * calc.exp(-x * x / 0.8))
  })
  let pts-t1 = range(0, 161).map(i => {
    let x = -4.0 + i * 0.05
    (x, 2.05 * calc.exp(-x * x / 1.7))
  })
  let pts-t2 = range(0, 173).map(i => {
    let x = -4.3 + i * 0.05
    (x, 1.30 * calc.exp(-x * x / 4.2))
  })
  
  // t = 0 (blau, hoch und schmal)
  line(..pts-t0, stroke: 2pt + rgb("1c499c"))
  content((0.6, 2.85), text(size: 8.5pt, fill: rgb("1c499c"))[$t = 0$ (Minimalpaket)], anchor: "west", padding: 2pt, fill: white)
  
  // t = T (orange gestrichelt, breiter)
  line(..pts-t1, stroke: (thickness: 1.6pt, dash: "dashed", paint: rgb("e67700")))
  content((1.3, 1.8), text(size: 8.5pt, fill: rgb("e67700"))[$t = T$], anchor: "west", padding: 2pt, fill: white)
  
  // t = 2T (rot gepunktet, flach und breit)
  line(..pts-t2, stroke: (thickness: 1.5pt, dash: "dotted", paint: rgb("c92a2a")))
  content((2.15, 0.95), text(size: 8.5pt, fill: rgb("c92a2a"))[$t = 2T$ (stark zerflossen)], anchor: "west", padding: 2pt, fill: white)
})

=== Phasenentwicklung im Orts- und Impulsraum
Besonders aufschlussreich ist der direkte Vergleich der Phasenevolution in beiden konjugierten Räumen:
- *Im Impulsraum:* Da keine äußeren Kräfte wirken, bleibt der Betrag $|tilde(psi)(k, t)| = |tilde(psi)(k, 0)|$ strikt zeitinvariant. Die Zeitabhängigkeit besteht ausschließlich in der dynamischen Phase:
  $ phi.alt(k, t) = - omega(k) t = - frac(planck k^2, 2m) t $
  Die Phasenkrümmung wächst negativ monoton streng linear mit $t$.
- *Im Ortsraum:* Durch die Überlagerung entsteht eine quadratische Phasenmodulation:
  $ phi.alt(x, t) prop frac(x^2 t, a^4 + frac(4 planck^2 t^2, m^2)) $
  Die Krümmung der Phase im Ortsraum wächst zunächst bis $t = tau$ an und nimmt für $t >> tau$ wieder ab.

=== Konzept der effektiven Masse
In periodischen Festkörperpotenzialen lässt sich die Ausbreitung von Elektronen innerhalb von Energiebändern analog zur freien Dispersion über das Konzept einer *effektiven Masse* $m^*$ beschreiben:
$ omega(k) approx omega_0 + frac(planck, 2 m^*) k^2 quad <-> quad frac(1, m^*) = frac(1, planck) frac(partial^2 omega, partial k^2) $
- Im Bandminimum ist die Krümmung positiv: *positive effektive Masse* $m_1^* > 0$.
- Am oberen Bandrand (nahe der Brillouin-Zonengrenze $k approx pi / d$) ist die Bandkrümmung negativ: *negative effektive Masse* $m_2^* < 0$. Hier interferieren reflektierte Bragg-Wellen so, dass das Paket entgegen der äußeren Kraft beschleunigt werden kann.

#simulation("03_wellenpaket_zerfliessen.html", "Zerfließen eines freien Gaußschen Wellenpakets")[
  Beobachte synchron im Orts- und Impulsraum, wie die Breite $Delta x(t)$ gemäß der Zerfließzeit $tau$ anwächst, während $|tilde(psi)(k)|^2$ konstant bleibt – inklusive Phasengeschwindigkeit $v_"ph" = v_g / 2$ und quadratischem Phasen-Chirp.
]

#line(length: 100%, stroke: 0.5pt + luma(180))

== Beugung von Materiewellen und Fouriertransformation

#intuition[
  Trifft eine Materiewelle auf eine periodische Struktur – ein Transmissionsgitter mit Spaltabstand $d$ –, so wird der transversale Zustand der Welle moduliert. 
  
  Die räumliche Ausbreitung hinter dem Gitter offenbart zwei völlig unterschiedliche physikalische Regime:
  - *Nahfeld (Fresnel-Beugung / Talbot-Effekt):* Direkt hinter dem Gitter reproduziert sich die periodische Transmissionsstruktur in charakteristischen Abständen durch Interferenz selbst – ohne jede fokussierende Linse.
  - *Fernfeld (Fraunhofer-Beugung):* In großem Abstand (bzw. nach langer Flugzeit) separieren sich die Beugungsordnungen in diskrete Impulse. Das gemessene Ortsmuster entspricht exakt der Fourier-Transformierten der Gittertransmission.
]

=== Durchgang durch ein Transmissionsgitter
Betrachten wir eine ebene Materiewelle, die sich entlang der $+z$-Achse ausbreitet ($arrow(k) = k arrow(e)_z$, $k_x = 0$) und bei $z = 0$ senkrecht auf ein Transmissionsgitter trifft:
- Spaltabstand (Gitterperiode): $d$
- Spaltbreite: $B$ (mit $B < d$)
- Reziproker Gittervektor: $G = (2 pi) / d$

Die periodische Transmissionsfunktion $T(x) = T(x + d)$ lässt sich als komplexe Fourier-Reihe entwickeln:
$ T(x) = sum_(n=-oo)^oo g_n e^(i n G x) $

#herleitung(title: "Berechnung der Fourier-Koeffizienten des Rechteckgitters")[
  Für zentrierte Spalte im Intervall $[-B/2, B/2]$ berechnen sich die Koeffizienten $g_n$ über:
  $ g_n = frac(1, d) integral_(-B/2)^(B/2) e^(-i n G x) d x = frac(1, d) lr(frac(e^(-i n G x), -i n G) bar.v)_(-B/2)^(B/2) = frac(1, n d G) dot frac(e^(i n G B / 2) - e^(-i n G B / 2), i) $
  Mit $G = (2 pi) / d$ und $sin(u) = (e^(i u) - e^(-i u)) / (2 i)$:
  $ g_n = frac(2 sin(n G B / 2), n d G) = frac(B, d) frac(sin(frac(n pi B, d)), frac(n pi B, d)) = frac(B, d) "sinc"(frac(n pi B, d)) $
  Für die nullte Ordnung gilt der Grenzwert $g_0 = B / d$ (die sogenannte *open fraction*).
]

=== Quantenmechanischer Zustand nach dem Gitter
Unmittelbar hinter dem Gitter ($z = 0^+$) geht der einlaufende Zustand $ket(k_x = 0)$ in eine diskrete Superposition von Impuls-Eigenzuständen in transversaler $x$-Richtung über:
$ ket(psi_"out")_(z=0) = N sum_(n=-oo)^oo g_n ket(k_x = n G) $
wobei $N$ ein Normierungsfaktor ist mit $sum_n N^2 |g_n|^2 = 1$.

*Räumliche Wellenfunktion für $z > 0$:*
Jede Partialwelle besitzt den transversalen Wellenvektor $k_x = n G$. Aus der Energieerhaltung für elastische Streuung (Ewald-Kugel) folgt:
$ |arrow(k)|^2 = k_x^2 + k_z^2 = n^2 G^2 + k_(z,n)^2 = k^2 quad arrow.r quad k_(z,n) = sqrt(k^2 - n^2 G^2) $
Die vollständige Wellenfunktion im Halbraum $z > 0$ lautet:
$ psi(x, z, t) = N sum_(n=-oo)^oo g_n e^(i n G x) e^(i (k_(z,n) z - omega_"dB" t)) $

=== Beugungswinkel und Fraunhofer-Fernfeld
Im Grenzfall kleiner Beugungswinkel ($n G << k$) approximieren wir $k_(z,n)$ durch eine Taylor-Entwicklung:
$ k_(z,n) = k sqrt(1 - frac(n^2 G^2, k^2)) approx k - frac(n^2 G^2, 2 k) $

Der Beugungswinkel der $n$-ten Beugungsordnung ist geometrisch gegeben durch:
$ sin alpha_n = frac(n abs(arrow(G)), abs(arrow(k))) = frac(n dot (frac(2 pi, d)), frac(2 pi, lambda_"dB")) = n frac(lambda_"dB", d) $
Dies ist exakt die *Braggsche Gitterbeugungsbedingung* für Materiewellen!

#diagram(caption: "Beugung einer Materiewelle am Transmissionsgitter: Nahfeld (Talbot-Effekt) vs. Fernfeld (diskrete Beugungsordnungen).", {
  import draw: *
  // Einfallende ebene Welle links
  line((-4.8, 1.2), (-3.1, 1.2), stroke: 1.2pt + rgb("1c499c"), mark: (end: ">"))
  line((-4.8, 0.0), (-3.1, 0.0), stroke: 1.2pt + rgb("1c499c"), mark: (end: ">"))
  line((-4.8, -1.2), (-3.1, -1.2), stroke: 1.2pt + rgb("1c499c"), mark: (end: ">"))
  content((-4.1, 1.65), align(center, text(size: 8.5pt)[Ebene Welle \ $k_z = k$]), anchor: "south", padding: 2pt, fill: white)
  
  // Transmissionsgitter bei z = 0
  rect((-2.7, 1.4), (-2.5, 2.0), fill: black)
  rect((-2.7, 0.4), (-2.5, 1.0), fill: black)
  rect((-2.7, -0.6), (-2.5, 0.0), fill: black)
  rect((-2.7, -1.6), (-2.5, -1.0), fill: black)
  content((-2.6, 2.3), text(size: 8.5pt)[Gitter $T(x)$], anchor: "south", padding: 2pt, fill: white)
  line((-2.95, 0.4), (-2.95, 1.4), stroke: 0.8pt + black, mark: (start: ">", end: ">"))
  content((-3.2, 0.9), text(size: 8.5pt)[$d$], anchor: "east", padding: 2pt, fill: white)
  
  // Nahfeld / Talbot-Teppich Zone
  rect((-2.3, -1.8), (0.2, 1.8), stroke: (thickness: 0.8pt, dash: "dashed", paint: rgb("e67700")), fill: rgb("fff9db"))
  content((-1.05, 2.0), align(center, text(size: 8.5pt)[*Nahfeld* \ (Talbot-Effekt)]), anchor: "south", padding: 2pt, fill: white)
  content((-1.05, 0.0), align(center, text(size: 8pt)[Selbstabbildung bei \ $z = z_T = (2 d^2) / lambda$]), anchor: "center", padding: 2pt, fill: rgb("fff9db"))
  
  // Fernfeld Strahlen
  line((0.2, 0.0), (3.8, 0.0), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  content((4.0, 0.0), text(size: 8.5pt)[0. Ordnung ($n=0$)], anchor: "west", padding: 2pt, fill: white)
  
  line((0.2, 0.0), (3.7, 1.45), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  content((3.9, 1.45), text(size: 8.5pt)[$+1$. Ordnung], anchor: "west", padding: 2pt, fill: white)
  
  line((0.2, 0.0), (3.7, -1.45), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  content((3.9, -1.45), text(size: 8.5pt)[$-1$. Ordnung], anchor: "west", padding: 2pt, fill: white)
  
  // Beugungswinkel alpha
  arc((0.2, 0.0), start: 0deg, stop: 22.5deg, radius: 1.4, anchor: "origin", stroke: 0.8pt + rgb("c92a2a"))
  content((1.75, 0.35), text(size: 8.5pt)[$alpha$], anchor: "west", padding: 2pt, fill: white)
  content((2.3, 2.25), text(size: 8.5pt)[*Fernfeld* ($sin alpha = lambda / d$)], anchor: "south", padding: 2pt, fill: white)
})

=== Das Nahfeld: Talbot-Effekt (Selbstabbildung)
Im Nahfeld ($z << d^2 / lambda_"dB"$) überlappen alle Beugungsordnungen stark im Ortsraum. Setzen wir die paraxiale Näherung für $k_(z,n)$ in die Summe ein:
$ psi(x, z) approx N e^(i k z) sum_(n=-oo)^oo g_n e^(i n G x) exp(- i frac(n^2 G^2, 2 k) z) $

#definition(title: "Talbot-Länge und Selbstabbildung")[
  Betrachten wir den zusätzlichen Phasenfaktor:
  $ Delta phi.alt_n (z) = frac(n^2 G^2, 2 k) z = frac(n^2 (frac(2 pi, d))^2, 2 (frac(2 pi, lambda_"dB"))) z = frac(2 pi n^2 lambda_"dB", 2 d^2) z = pi n^2 frac(lambda_"dB", d^2) z $
  
  Wählt man den Ausbreitungsabstand $z$ als ganzzahliges Vielfaches der *Talbot-Länge* $z_T$:
  $ z_T = frac(2 d^2, lambda_"dB") $
  so wird der Phasenexponent:
  $ Delta phi.alt_n (z_T) = pi n^2 frac(lambda_"dB", d^2) dot frac(2 d^2, lambda_"dB") = 2 pi n^2 equiv 0 quad ("mod" 2 pi) $
  Damit ist $e^(-i Delta phi.alt_n (z_T)) = 1$ für alle Ordnungen $n$. Die Wellenfunktion reproduziert exakt das ursprüngliche Transmissionsprofil:
  $ psi(x, z_T) = e^(i k z_T) T(x) $
  Das Gitter bildet sich im Abstand $z_T$ vollkommen ohne Linsen als scharfes Interferenzmuster selbst ab (*Talbot-Teppich*).
]

#simulation("04_gitterbeugung.html", "Materiewellen-Beugung am Transmissionsgitter & Talbot-Effekt")[
  Untersuche das 2D-Wellenfeld im Nah- und Fernfeld, die Fourier-Synthese an $z = 0^+$ sowie das Beugungsspektrum $g_n$ mit schaltbaren propagierenden und evaneszenten Moden ($B/d = 0.50$-Preset inklusive).
]

#line(length: 100%, stroke: 0.5pt + luma(180))

#uebung(title: "Bezug zu Blatt 05, 06 und 07")[
  *1. Blatt 05, Aufgabe 5.2 (Gaußsches Wellenpaket Teil I):*
  - Gegeben: $phi(x) = phi_0 exp(- x^2 / (4 s_x))$ mit $s_x in CC$ und $"Re"(s_x) > 0$.
  - Normierung: Aus $integral |phi(x)|^2 d x = 1$ folgt $phi_0 = (2 pi s_x)^(-1/4)$ für reelles $s_x = a^2 / 4$.
  - Impulsdarstellung: Die Fouriertransformierte ist wieder eine Gaußfunktion $tilde(phi)(k) = tilde(phi)_0 exp(- s_k k^2)$ mit der inversen Breitenrelation $s_k = 1 / (4 s_x)$.
  - Minimales Unschärfeprodukt: Bestätigt $Delta x dot Delta p = planck / 2$.

  *2. Blatt 06, Aufgabe 6.1 (Gaußsches Wellenpaket Teil II):*
  - Zeitentwicklung im Impulsraum: $tilde(phi)(k, t) = tilde(phi)(k, 0) exp(- i omega(k) t) = tilde(phi)_0 exp(- s_x k^2) exp(- i alpha(t) k^2)$ mit dem zeitlinearen Dispersionsparameter $alpha(t) = (planck t) / (2 m)$.
  - Rücktransformation: Liefert die explizite Ortsfunktion $phi(x, t)$ mit der zeitabhängigen Breite:
    $ sigma(t) = sqrt(s_x) sqrt(1 + (frac(alpha(t), s_x))^2) = sqrt(s_x) sqrt(1 + (frac(planck t, 2 m s_x))^2) $
  - Asymptotischer Schnittpunkt: Die Asymptoten für kleine und große Zeiten schneiden sich bei $t_c = (2 m s_x) / planck$. Für ein Elektronenpaket mit $2 sigma(0) = 2 thin mu"m"$ ergibt sich $t_c approx 17 thin "ns"$.
  - Nichtmonotone Phasenkrümmung: Die Krümmung der Phase im Ortsraum $phi.alt(x, t) prop (x^2 alpha) / (s_x^2 + alpha^2)$ erreicht bei $t = t_c$ ($alpha = s_x$) ein Maximum und fällt für große Zeiten wieder ab.

  *3. Blatt 06, Aufgabe 6.2 (Relativistische Dispersionsrelation):*
  - Relativistische Energie-Impuls-Beziehung: $E(p) = sqrt(c^2 p^2 + m_0^2 c^4)$.
  - Mit $E = planck omega$ und $p = planck k$ folgt:
    $ omega(k) = c k_c sqrt(1 + (frac(k, k_c))^2) quad "mit" quad k_c = frac(2 pi, lambda_c) = frac(m_0 c, planck) $
  - Phasen- und Gruppengeschwindigkeit:
    $ v_"ph" = omega / k = c sqrt(1 + (frac(k_c, k))^2) > c, wide v_g = frac(partial omega, partial k) = frac(c (k / k_c), sqrt(1 + (k / k_c)^2)) < c $
    Es gilt streng die fundamentale Relation $v_"ph" dot v_g = c^2$.
  - Nichtrelativistischer Limes: Taylor-Entwicklung um $k_0 = 0$ ergibt $omega(k) approx c k_c + frac(planck k^2, 2 m_0) = frac(m_0 c^2, planck) + frac(planck k^2, 2 m_0)$, was der Ruheenergie plus klassischer kinetischer Dispersion entspricht.

  *4. Blatt 07, Aufgabe 7.1 (Absorptionsgitter für Materiewellen):*
  - Beugung massiver Nanocluster ($7500$ Natrium-Atome, $M = 172 thin 000 thin "u"$, Nature 2026).
  - Transmission des Gitters $T(x)$ mit Spaltabstand $d$ und Spaltbreite $B$.
  - Die Fourier-Koeffizienten des Gitters $g_n = frac(B, d) "sinc"(frac(n pi B, d))$ sind direkt mit der kontinuierlichen Fouriertransformation des Einzelspalts verknüpft:
    $ g_n = frac(sqrt(2 pi), d) tilde(T)_0(n G) $
  - Die Einzelspaltbeugung bildet die stetige Einhüllende der diskreten Gitter-Beugungspeaks.
  - Vergleich der open fractions: Für $B/d = 0.5$ werden alle geraden Ordnungen ($n = plus.minus 2, plus.minus 4, dots$) exakt ausgelöscht, da die sinc-Einhüllende dort ihre Nullstellen besitzt.
]