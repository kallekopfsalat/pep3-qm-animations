#import "../template.typ": *

== Der harmonische Oszillator

#intuition[
  Der harmonische Oszillator ist das fundamentale Modell der theoretischen und experimentellen Physik. Nahezu jedes physikalische System in der Nähe einer stabilen Gleichgewichtslage lässt sich in führender Ordnung als harmonischer Oszillator beschreiben: von den Gitterschwingungen (Phononen) in Festkörpern über intramolekulare Vibrationen zweiatomiger Moleküle bis hin zu den Schwingungsmoden quantisierter elektromagnetischer Felder (Photonen) und Ionen in Paul- oder Penning-Fallen.
  
  Während das klassische Teilchen im Parabelpotential mit beliebiger Amplitude und kontinuierlicher Energie harmonisch schwingt und im absoluten Ruhezustand exakt im Potentialminimum verharrt ($E = 0$), offenbart die Quantenmechanik fundamentale Unterschiede:
  1. *Äquidistantes Energiespektrum:* Die Energieeigenwerte sind streng quantisiert und besitzen einen konstanten Niveauabstand $Delta E = planck omega$.
  2. *Nullpunktsenergie:* Das Teilchen kann niemals zur Ruhe kommen; der Grundzustand besitzt eine unvermeidbare Nullpunktsenergie $E_0 = 1/2 planck omega$, die direkt aus der Heisenbergschen Unschärferelation folgt.
  3. *Quantenmechanisches Tunneln:* Die Aufenthaltswahrscheinlichkeitsdichte bricht an den klassischen Umkehrpunkten nicht ab, sondern dringt mit exponentiellen Ausläufern in die klassisch verbotenen Bereiche ein.
]

=== Das parabolische Modellpotential und Taylor-Entwicklung
Ein beliebiges konservatives Kraftfeld mit stetigem Potential $V(x)$ besitze bei $x = x_0$ ein lokales Minimum (stabile Gleichgewichtslage). Entwickeln wir das Potential um diese Ruhelage in eine Taylor-Reihe:
$ V(x) = V(x_0) + lr(frac(d V, d x) |)_(x_0) (x - x_0) + 1/2 lr(frac(d^2 V, d x^2) |)_(x_0) (x - x_0)^2 + 1/6 lr(frac(d^3 V, d x^3) |)_(x_0) (x - x_0)^3 + dots $

Wählen wir den Koordinatenursprung im Minimum ($x_0 = 0$) und setzen dort den Energienullpunkt fest ($V(0) = 0$), so gilt:
- Die Steigung im Extremum verschwindet: $V'(0) = 0$.
- Die Krümmung $k = V''(0) > 0$ definiert die effektive Federkonstante der rücktreibenden Hookeschen Kraft $F(x) = - V'(x) = - k x$.
- Für hinreichend kleine Auslenkungen $|x| << 1$ können alle anharmonischen Terme höherer Ordnung ($x^3, x^4, dots$) vernachlässigt werden.

#definition(title: "Das harmonische Parabelpotential")[
  Mit der klassischen Eigenkreisfrequenz $omega = sqrt(k / m)$ lautet das harmonische Potential (Folie 4.5 Seite 1):
  $ V(x) = 1/2 k x^2 = 1/2 m omega^2 x^2 $
]

*Reale physikalische Realisierungen:*
- *Molekülschwingungen:* Die Bindung zwischen zwei Atomen (z. B. im $"HCl"$- oder $"CO"$-Molekül) wird exakt durch ein Lennard-Jones- oder Morse-Potential beschrieben. In der Umgebung des Bindungsabstands $r_e$ schwingen die Kerne mit reduzierter Masse $mu$ harmonisch um die Gleichgewichtslage.
- *Ionenfallen:* In Radiofrequenz-Paul-Fallen erzeugen oszillierende quadrupolare Wechselfelder ein effektives zeitgemitteltes pseudoharmonisches Potential, in dem einzelne Ionen gefangen und quantenmechanisch manipuliert werden.

=== Die stationäre Schrödingergleichung
Für ein Teilchen der Masse $m$ im Parabelpotential lautet die zeitunabhängige Schrödingergleichung in Ortsdarstellung (Folie 4.5 Seite 1):
$ - frac(planck^2, 2m) frac(d^2 phi.alt(x), d x^2) + 1/2 m omega^2 x^2 phi.alt(x) = E phi.alt(x) $

Zur Entdimensionierung führen wir die *charakteristische Oszillatorlänge* $a_"ho"$ (in den Vorlesungsnotizen als $a_"ho" = x_0 = x_u$ bezeichnet) ein:
#definition(title: "Charakteristische Oszillatorlänge")[
  $ a_"ho" = sqrt(frac(planck, m omega)) $
  Mit der dimensionslosen Ortsvariable $xi = x / a_"ho" = sqrt((m omega) / planck) x$ und dem Parameter $b = 1 / a_"ho"^2 = (m omega) / planck$ vereinfacht sich die Schrödingergleichung zu:
  $ frac(d^2 phi.alt, d xi^2) + (frac(2E, planck omega) - xi^2) phi.alt = 0 $
]

=== Lösung der Schrödingergleichung

#herleitung(title: "Herleitung des Grundzustands und der Nullpunktsenergie")[
  Auf Folie 4.5 (Seite 2) wählt der Dozent einen gaußförmigen Lösungsansatz für den tiefsten Zustand $phi.alt_0 (x)$:
  $ phi.alt_0 (x) = N e^(- frac(b, 2) x^2) = N e^(- 1/2 (x / a_"ho")^2) $
  
  + *Berechnung der Ableitungen:*
    - Erste Ableitung:
      $ frac(d phi.alt_0, d x) = - b x N e^(- frac(b, 2) x^2) $
    - Zweite Ableitung (unter Anwendung der Produktregel):
      $ frac(d^2 phi.alt_0, d x^2) = - b N e^(- frac(b, 2) x^2) + b^2 x^2 N e^(- frac(b, 2) x^2) = (- b + b^2 x^2) phi.alt_0 (x) $
  
  + *Einsetzen in die stationäre Schrödingergleichung:*
    $ - frac(planck^2, 2m) (- b + b^2 x^2) phi.alt_0 (x) + 1/2 m omega^2 x^2 phi.alt_0 (x) = E_0 phi.alt_0 (x) $
    Da $phi.alt_0 (x) != 0$, dividieren wir durch die Gauß-Funktion und sortieren nach Potenzen von $x$:
    $ [ - frac(planck^2 b^2, 2m) + 1/2 m omega^2 ] x^2 + [ frac(planck^2 b, 2m) - E_0 ] = 0 $
  
  + *Koeffizientenvergleich (Zentrale Notiz Folie 4.5 Seite 2):*
    #quote(attribution: [Vorlesungsnotiz Folie 4.5])[
      _x-Abhängigkeit muss verschwinden, weil E eine Konstante ist (hängt nicht von x ab)._
    ]
    Damit die Gleichung für alle $x$ identisch erfüllt ist, muss der Vorfaktor von $x^2$ exakt verschwinden:
    $ - frac(planck^2 b^2, 2m) + 1/2 m omega^2 = 0 quad arrow.r quad b^2 = frac(m^2 omega^2, planck^2) quad arrow.r quad b = frac(m omega, planck) = frac(1, a_"ho"^2) $
  
  + *Bestimmung der Grundzustandsenergie:*
    Der verbleibende ortsunabhängige Term liefert unmittelbar den Eigenwert:
    $ E_0 = frac(planck^2 b, 2m) = frac(planck^2, 2m) dot frac(m omega, planck) = 1/2 planck omega $
  
  Der Grundzustand ist eine reine Gauß-Kurve mit der Energie $E_0 = 1/2 planck omega$!
]

#herleitung(title: "Herleitung des ersten angeregten Zustands")[
  Auf Folie 4.5 (Seite 3) setzt der Dozent für den ersten angeregten Zustand das Produkt aus einem linearen Polynom und der Gauß-Einhüllenden an:
  $ phi.alt_1 (x) = N_1 x e^(- frac(b, 2) x^2) $
  
  + *Zweimalige Differentiation:*
    $ frac(d phi.alt_1, d x) = N_1 (1 - b x^2) e^(- frac(b, 2) x^2) $
    $ frac(d^2 phi.alt_1, d x^2) = N_1 (- 2 b x - b x + b^2 x^3) e^(- frac(b, 2) x^2) = N_1 (- 3 b x + b^2 x^3) e^(- frac(b, 2) x^2) $
  
  + *Einsetzen in die Schrödingergleichung:*
    $ - frac(planck^2, 2m) N_1 (- 3 b x + b^2 x^3) + 1/2 m omega^2 x^2 dot (N_1 x) = E_1 (N_1 x) $
    Division durch $N_1 e^(- b x^2 / 2)$ ergibt:
    $ [ - frac(planck^2 b^2, 2m) + 1/2 m omega^2 ] x^3 + [ frac(3 planck^2 b, 2m) - E_1 ] x = 0 $
  
  + *Kompensation und Eigenwert:*
    Mit $b = (m omega) / planck$ hebt sich der $x^3$-Term wieder exakt auf. Aus dem linearen Term folgt:
    $ E_1 = frac(3 planck^2 b, 2m) = frac(3 planck^2, 2m) (frac(m omega, planck)) = 3/2 planck omega = planck omega (1 + 1/2) $
]

=== Allgemeine Lösung: Hermite-Polynome und Energiequantisierung
Auf Folie 4.5 (Seite 3, Kasten) fasst der Dozent die allgemeine analytische Gesamtlösung für beliebige Quantenzahlen zusammen:

#definition(title: "Eigenfunktionen und Eigenwerte des harmonischen Oszillators")[
  Die normierten Energieeigenfunktionen lauten:
  $ phi.alt_n (x) = sqrt(frac(1, sqrt(pi) a_"ho")) frac(1, sqrt(2^n n!)) H_n (frac(x, a_"ho")) e^(- 1/2 (frac(x, a_"ho"))^2) $
  mit den äquidistanten Energieeigenwerten:
  $ E_n = planck omega (n + 1/2) quad "mit" quad n in {0, 1, 2, 3, dots} $
  wobei $H_n (xi)$ die *Hermiteschen Polynome* bezeichnen.
]

*Rekursionsrelation und erste Hermite-Polynome:*
Die Hermite-Polynome gehorchen der Drei-Term-Rekursionsrelation (Folie 4.5 Seite 3):
$ H_(n+1) (xi) = 2 xi H_n (xi) - 2 n H_(n-1) (xi) $
- $H_0 (xi) = 1$
- $H_1 (xi) = 2 xi$
- $H_2 (xi) = 4 xi^2 - 2$
- $H_3 (xi) = 8 xi^3 - 12 xi$
- $H_4 (xi) = 16 xi^4 - 48 xi^2 + 12$

*Fundamentale Eigenschaften der Wellenfunktionen:*
+ *Parität (Spiegelsymmetrie):*
  Wegen des symmetrischen Potentials $V(-x) = V(x)$ besitzen alle Eigenfunktionen eine feste Parität unter Raumspiegelung $x -> -x$:
  $ phi.alt_n (-x) = (-1)^n phi.alt_n (x) $
  Für gerade $n = 0, 2, 4, dots$ sind die Wellenfunktionen streng achsensymmetrisch; für ungerade $n = 1, 3, 5, dots$ sind sie punktsymmetrisch zum Ursprung.
+ *Knotensatz:*
  Die Eigenfunktion $phi.alt_n (x)$ besitzt exakt $n$ reelle Nullstellen (Knoten).
+ *Orthonormalität:*
  $ braket(n, m) = integral_(-oo)^oo phi.alt_n^*(x) phi.alt_m (x) d x = delta_(n m) $

#diagram(caption: [Parabelpotential $V(x) = 1/2 m omega^2 x^2$ mit äquidistanten Energieniveaus $E_0$ bis $E_3$, eingezeichneten Eigenfunktionen $phi.alt_n (x)$ und klassischen Umkehrpunkten.], {
  import draw: *
  let hermite(n, x) = {
    if n == 0 { 1.0 }
    else if n == 1 { 2.0 * x }
    else {
      let h0 = 1.0
      let h1 = 2.0 * x
      for k in range(1, n) {
        let h2 = 2.0 * x * h1 - 2.0 * k * h0
        h0 = h1
        h1 = h2
      }
      h1
    }
  }
  let ho-wf(n, x) = {
    let xi = x / calc.sqrt(2.0)
    let fact = if n == 0 { 1.0 } else { range(1, n + 1).fold(1.0, (a, b) => a * b) }
    let norm = 1.0 / calc.sqrt(calc.pow(2.0, n) * fact * calc.sqrt(calc.pi))
    norm * hermite(n, xi) * calc.exp(-0.5 * xi * xi)
  }

  // Koordinatenachsen
  line((-4.2, 0), (4.2, 0), stroke: 1pt + black, mark: (end: ">"))
  content((4.2, -0.35), text(size: 8.5pt)[$x$], anchor: "north-east", padding: 2pt)
  line((0, -0.2), (0, 4.8), stroke: 1pt + black, mark: (end: ">"))
  content((0.15, 4.75), text(size: 8.5pt)[$V(x), E$], anchor: "south-west", padding: 2pt)
  
  // Parabelpotential V(x) = 0.25 * x^2
  let pts-pot = range(0, 81).map(i => {
    let x = -4.0 + 8.0 * (i / 80)
    (x, 0.25 * x * x)
  })
  line(..pts-pot, stroke: 1.4pt + black)
  content((3.7, 4.15), text(size: 8.5pt)[$V(x) = 1/2 m omega^2 x^2$], anchor: "south", padding: 2pt)
  
  // Niveaus n = 0..3 bei y = n + 0.5
  let labels = (
    [$E_0 = 1/2 planck omega$],
    [$E_1 = 3/2 planck omega$],
    [$E_2 = 5/2 planck omega$],
    [$E_3 = 7/2 planck omega$],
  )
  let phi-labels = ([$phi.alt_0 (x)$], [$phi.alt_1 (x)$], [$phi.alt_2 (x)$], [$phi.alt_3 (x)$])
  for n in range(0, 4) {
    let y0 = n + 0.5
    let xu = calc.sqrt(4.0 * y0)
    let xspan = xu + 0.75
    line((-3.9, y0), (3.9, y0), stroke: (thickness: 0.45pt, dash: "dashed", paint: luma(165)))
    line((-xu, y0), (xu, y0), stroke: 0.9pt + rgb("1c499c"))
    content((-4.05, y0), text(size: 8.5pt)[#labels.at(n)], anchor: "east", padding: 2pt)
    let pts-wf = range(0, 91).map(i => {
      let x = -xspan + 2.0 * xspan * (i / 90)
      (x, y0 + 0.58 * ho-wf(n, x))
    })
    line(..pts-wf, stroke: 1.5pt + rgb("2b8a3e"))
    content((4.05, y0), text(size: 8pt, fill: rgb("2b8a3e"))[#phi-labels.at(n)], anchor: "west", padding: 2pt)
    circle((-xu, y0), radius: 0.055, fill: black)
    circle((xu, y0), radius: 0.055, fill: black)
  }
  
  // Markierung Umkehrpunkte n=0 unten
  line((-1.41, 0.5), (-1.41, -0.2), stroke: 0.6pt + luma(120))
  line((1.41, 0.5), (1.41, -0.2), stroke: 0.6pt + luma(120))
  content((-1.41, -0.35), text(size: 8pt)[$-a_"ho"$], anchor: "north", padding: 2pt)
  content((1.41, -0.35), text(size: 8pt)[$+a_"ho"$], anchor: "north", padding: 2pt)
})

=== Warum "fällt" das Teilchen nicht ins Potentialminimum?
Auf Folie 4.5 (Seite 5) stellt der Dozent die fundamentale didaktische Frage:
#quote(attribution: [Vorlesungsnotiz Folie 4.5 Seite 5])[
  _Warum "fällt" das Teilchen nicht ins Minimum?_
]
Klassisch würde ein Teilchen durch dissipative Reibung seine gesamte kinetische Energie abgeben und exakt bei $x = 0$ mit $p = 0$ ruhen ($E_"klass,min" = 0$). In der Quantenmechanik verbietet die Heisenbergsche Unschärferelation diesen Zustand:

#herleitung(title: "Exakte Minimierung des Energieerwartungswerts via Unschärferelation")[
  Aus Symmetriegründen verschwinden die linearen Erwartungswerte im Grundzustand:
  $ expval(op(x)) = 0, wide expval(op(p)) = 0 $
  Damit entsprechen die Varianzen direkt den quadratischen Erwartungswerten (Folie 4.5 Seite 5):
  $ "Var"(x) = expval(op(x)^2) - expval(op(x))^2 = expval(op(x)^2), wide "Var"(p) = expval(op(p)^2) - expval(op(p))^2 = expval(op(p)^2) $
  
  + *Die Heisenbergsche Unschärferelation fordert:*
    $ "Var"(x) dot "Var"(p) >= frac(planck^2, 4) quad arrow.r quad "Var"(p) >= frac(planck^2, 4 "Var"(x)) $
  
  + *Erwartungswert des Hamilton-Operators:*
    $ expval(op(H)) = frac(expval(op(p)^2), 2m) + frac(m omega^2, 2) expval(op(x)^2) = frac(1, 2m) "Var"(p) + frac(m omega^2, 2) "Var"(x) $
    Für einen Zustand minimaler Unschärfe (Gleichheitszeichen) gilt:
    $ expval(op(H))(V_x) = frac(planck^2, 8 m) frac(1, V_x) + frac(m omega^2, 2) V_x quad "mit" quad V_x = "Var"(x) $
  
  + *Variationsrechnung / Ableitung nach der Ortsvarianz $V_x$ (Folie 4.5 Seite 6):*
    $ frac(d expval(op(H)), d V_x) = - frac(planck^2, 8 m) frac(1, V_x^2) + frac(m omega^2, 2) limits(=)^"!" 0 $
    $ V_x^2 = frac(planck^2, 4 m^2 omega^2) quad arrow.r quad V_x = "Var"(x) = frac(planck, 2 m omega) = 1/2 a_"ho"^2 $
  
  + *Einsetzen des optimalen Werts liefert exakt:*
    $ expval(op(H))_"min" = frac(planck^2, 8 m) (frac(2 m omega, planck)) + frac(m omega^2, 2) (frac(planck, 2 m omega)) = 1/4 planck omega + 1/4 planck omega = 1/2 planck omega $
  
  Würde das Teilchen exakt im Minimum $x = 0$ lokalisiert sein ($"Var"(x) -> 0$), so würde seine Impulsunschärfe und damit seine kinetische Energie divergieren ($"Var"(p) -> oo$). Die endliche Ausdehnung der Gauß-Kurve $a_"ho"$ stellt den perfekten Kompromiss dar, der die Gesamtenergie minimiert!
]

=== Klassische Umkehrpunkte und klassisch verbotene Bereiche
In der klassischen Mechanik kehrt das Teilchen an den Stellen um, an denen die gesamte Energie als potentielle Energie vorliegt ($E = V(x_u)$):
$ 1/2 m omega^2 x_u^2 = E_n = (n + 1/2) planck omega quad arrow.r quad x_u = plus.minus sqrt(2n + 1) a_"ho" $
- Für den Grundzustand ($n = 0$) lauten die Umkehrpunkte (Folie 4.5 Seite 6 und Folie 4.6 Seite 26):
  $ x_u^(n=0) = plus.minus a_"ho" = plus.minus sqrt(frac(planck, m omega)) $
- *Quantenmechanisches Tunneln:*
  Für $|x| > x_u$ ist die kinetische Energie klassisch negativ ($E - V(x) < 0$). Dennoch fällt die Wellenfunktion dort nicht abrupt ab, sondern klingt als Gaußsche Einhüllende $e^(- 1/2 (x / a_"ho")^2)$ stetig gegen Null ab. Die Wahrscheinlichkeit, das Teilchen im klassisch verbotenen Bereich anzutreffen, beträgt im Grundzustand exakt:
  $ P(|x| > a_"ho") = 2 integral_(a_"ho")^oo |phi.alt_0 (x)|^2 d x = 1 - "erf"(1) approx 15.7 thin "%" $

=== Die algebraische Methode: Leiteroperatoren
Neben der analytischen Lösung über Differentialgleichungen lässt sich das Problem elegant über die von Paul Dirac eingeführte algebraische Methode der *Leiteroperatoren* (Erzeugungs- und Vernichtungsoperatoren) lösen:

#definition(title: "Erzeugungs- und Vernichtungsoperatoren")[
  Wir definieren die dimensionslosen Operatoren:
  $ op(a) = frac(1, sqrt(2)) (frac(op(x), a_"ho") + i frac(a_"ho", planck) op(p)), wide op(a)^dagger = frac(1, sqrt(2)) (frac(op(x), a_"ho") - i frac(a_"ho", planck) op(p)) $
  Mit dem kanonischen Kommutator $[op(x), op(p)] = i planck$ folgt die grundlegende Vertauschungsrelation:
  $ [op(a), op(a)^dagger] = op(a) op(a)^dagger - op(a)^dagger op(a) = op(bb(1)) $
]

*Der Hamilton-Operator und der Besetzungszahloperator:*
Das Produkt der Leiteroperatoren definiert den hermiteschen *Besetzungszahloperator* $op(n)$:
$ op(n) = op(a)^dagger op(a) $
Damit nimmt der Hamilton-Operator die fundamentale Gestalt an:
$ op(H) = planck omega (op(a)^dagger op(a) + 1/2) = planck omega (op(n) + 1/2) $

*Wirkung auf die Energieeigenzustände:*
$ op(a) ket(n) = sqrt(n) ket(n - 1) quad ("Vernichtungsoperator: senkt das Niveau um 1"), quad op(a) ket(0) = 0 $
$ op(a)^dagger ket(n) = sqrt(n + 1) ket(n + 1) quad ("Erzeugungsoperator: hebt das Niveau um 1") $
$ op(n) ket(n) = n ket(n) quad (n in {0, 1, 2, dots}) $
Jeder beliebige Zustand lässt sich sukzessive aus dem Vakuumzustand $ket(0)$ aufbauen:
$ ket(n) = frac((op(a)^dagger)^n, sqrt(n!)) ket(0) $

#line(length: 100%, stroke: 0.5pt + luma(180))

== Quantenmechanik und klassische Korrespondenz

#intuition[
  Wie schlägt die Quantenmechanik die Brücke zur klassischen makroskopischen Physik?
  
  Stationäre Energieeigenzustände $ket(n)$ des harmonischen Oszillators sind vollkommen starr und zeitunabhängig ($|Psi_n (x, t)|^2 = |phi.alt_n (x)|^2$). Ein klassisches Teilchen führt jedoch eine periodische Hin- und Herbewegung mit der Oszillationsdauer $T = (2 pi) / omega$ aus.
  
  Die Lösung dieses scheinbaren Widerspruchs beruht auf zwei Säulen:
  1. *Das Ehrenfestsche Theorem:* Die quantenmechanischen Erwartungswerte von Ort und Impuls gehorchen exakt denselben Bewegungsgleichungen wie die klassischen Koordinaten.
  2. *Kohärente Zustände (Glauber-Zustände):* Spezielle, nicht zerfließende quantenmechanische Wellenpakete oszillieren formstabil im Parabelpotential hin und her und reproduzieren die klassische Teilchenbahn perfekt.
]

=== Das Ehrenfest-Theorem
Für jeden quantenmechanischen Operator $op(A)$ folgt die Zeitableitung seines Erwartungswerts aus der Heisenbergschen Bewegungsgleichung:
$ frac(d, d t) expval(op(A)) = frac(1, i planck) expval([op(A), op(H)]) + expval(frac(partial op(A), partial t)) $

#herleitung(title: "Klassische Bewegungsgleichungen für Erwartungswerte")[
  Mit dem Hamilton-Operator $op(H) = frac(op(p)^2, 2m) + V(op(x))$ berechnen wir die Kommutatoren:
  + *Ortsableitung:*
    $ [op(x), op(H)] = frac(1, 2m) [op(x), op(p)^2] = frac(1, 2m) (2 i planck op(p)) = frac(i planck, m) op(p) $
    $ frac(d, d t) expval(op(x)) = frac(1, i planck) dot (frac(i planck, m) expval(op(p))) = frac(expval(op(p)), m) $
  
  + *Impulsableitung:*
    $ [op(p), op(H)] = [op(p), V(op(x))] = - i planck frac(d V, d x) = - i planck V'(op(x)) $
    $ frac(d, d t) expval(op(p)) = - expval(V'(op(x))) $
]

*Der harmonische Oszillator als exakter Spezialfall:*
Im allgemeinen Fall ist $expval(V'(op(x))) != V'(expval(op(x)))$. 
Für den harmonischen Oszillator ist die rücktreibende Kraft jedoch *streng linear* im Ort:
$ V'(x) = m omega^2 x quad arrow.r quad expval(V'(op(x))) = m omega^2 expval(op(x)) = V'(expval(op(x))) $
Damit gilt ohne jede quantenmechanische Näherung:
$ frac(d^2, d t^2) expval(op(x))(t) + omega^2 expval(op(x))(t) = 0 $
Der Schwerpunkt *jedes* quantenmechanischen Wellenpakets im harmonischen Oszillator bewegt sich exakt auf der klassischen Trajektorie!

=== Kohärente Zustände: Das oszillierende, nicht zerfließende Wellenpaket
Auf Folie 4.6 (Seite 27 und 28) behandelt der Dozent das klassischste aller Quantenphänomene:
Wird das harmonische Potential plötzlich um eine Strecke $x_"shift"$ verschoben (oder der Grundzustand ausgelenkt und zur Zeit $t = 0$ losgelassen), entsteht ein sogenannter *kohärenter Zustand* $ket(alpha)$.

#definition(title: "Kohärenter Zustand (Glauber-Zustand)")[
  Ein kohärenter Zustand $ket(alpha)$ ist ein Eigenzustand des Vernichtungsoperators:
  $ op(a) ket(alpha) = alpha ket(alpha) quad "mit" quad alpha in CC $
  Für eine reine Ortsauslenkung $x_"shift"$ bei verschwindendem Anfangsimpuls ist der Parameter reell (Folie 4.6 Seite 27):
  $ alpha = frac(x_"shift", sqrt(2) a_"ho") $
]

*Entwicklung nach Energieeigenzuständen und Poisson-Verteilung (Folie 4.6 Seite 27/28):*
Entwickeln wir $ket(alpha)$ in die orthonormale Fock-Basis $ket(n)$:
$ ket(alpha) = e^(- frac(|alpha|^2, 2)) sum_(n=0)^oo frac(alpha^n, sqrt(n!)) ket(n) $
Die Wahrscheinlichkeit $P(n)$, bei einer Energiemessung den $n$-ten Eigenzustand anzutreffen, gehorcht einer *Poisson-Verteilung*:
$ P(n) = |braket(n, alpha)|^2 = frac(|alpha|^(2n), n!) e^(- |alpha|^2) = frac(overline(N)^n, n!) e^(- overline(N)) $
mit dem mittleren Besetzungsniveau $overline(N) = expval(op(n)) = |alpha|^2 = frac(x_"shift"^2, 2 a_"ho"^2)$ und der Energie $expval(E) = planck omega (overline(N) + 1/2) = 1/2 m omega^2 x_"shift"^2 + 1/2 planck omega$.

*Zeitentwicklung des kohärenten Zustands (Folie 4.6 Seite 27):*
Wenden wir den Zeitentwicklungsoperator an, so bleibt der Zustand zu allen Zeiten $t$ ein Eigenzustand von $op(a)$ mit rotierender Phase $alpha(t) = alpha e^(-i omega t)$:
#quote(attribution: [Vorlesungsnotiz Folie 4.6 Seite 27])[
  _Oszillierendes, nicht zerfließendes Wellenpaket!_
]
- Die Aufenthaltswahrscheinlichkeitsdichte bleibt eine formstabile Gauß-Glocke mit konstanter Breite $a_"ho"$:
  $ |Psi_alpha (x, t)|^2 = sqrt(frac(1, pi a_"ho"^2)) exp(- frac((x - expval(x)(t))^2, a_"ho"^2)) $
- Der Schwerpunkt vollführt eine reine klassische Kosinus-Schwingung mit der Periode $T = (2 pi) / omega$:
  $ expval(x)(t) = x_"shift" cos(omega t), wide expval(p)(t) = - m omega x_"shift" sin(omega t) $
- Im Gegensatz zum freien Wellenpaket (das linear in der Zeit zerfließt) kompensiert das Parabelpotential die quantenmechanische Dispersion exakt: Das Wellenpaket schwingt für alle Zeiten formstabil zwischen den klassischen Umkehrpunkten $plus.minus x_"shift"$ hin und her!

=== Das Bohrsche Korrespondenzprinzip für große Quantenzahlen
Wie nähert sich die stationäre quantenmechanische Wahrscheinlichkeitsdichte $|phi.alt_n (x)|^2$ für große Quantenzahlen ($n >> 1$) dem klassischen Verhalten an?

*Die klassische Wahrscheinlichkeitsdichte (Demtröder Kap. 4.2.5):*
Ein klassisches Teilchen mit Gesamtenergie $E$ oszilliert zwischen den Umkehrpunkten $plus.minus x_"max"$ mit der Impulsverteilung $p(x) = sqrt(2m (E - 1/2 m omega^2 x^2)) = m omega sqrt(x_"max"^2 - x^2)$.
Die Wahrscheinlichkeit $P_"cl" (x) d x$, das Teilchen im Intervall $[x, x + d x]$ anzutreffen, ist proportional zur Verweilzeit $d t = d x / v(x)$ bezogen auf die halbe Schwingungsperiode $T / 2 = pi / omega$:
$ P_"cl" (x) = frac(d t, T/2) frac(1, d x) = frac(2, T) frac(1, v(x)) = frac(omega, pi) frac(1, omega sqrt(x_"max"^2 - x^2)) = frac(1, pi sqrt(x_"max"^2 - x^2)) quad "für" |x| < x_"max" $
Klassisch hält sich das Teilchen bevorzugt an den Umkehrpunkten auf, da seine Geschwindigkeit dort verschwindet ($v(plus.minus x_"max") = 0$) und die Verweildauer divergiert.

*Der quantenmechanische Grenzwert:*
Für große $n$ (z. B. $n = 8$ oder $n = 10$, Folie 4.6 Seite 26) zeigt $|phi.alt_n (x)|^2$:
1. Rasche Oszillationen mit $n$ Nullstellen im Kasteninneren. Die De-Broglie-Wellenlänge $lambda_"dB" (x) = h / p(x)$ ist in der Mitte am kürzesten.
2. Zur Kante hin wird das Teilchen langsamer, $lambda_"dB"$ wird länger und die Amplitudenmaxima türmen sich dramatisch auf. Die beiden äußersten Peaks liegen exakt an den klassischen Umkehrpunkten $plus.minus x_u$.
3. Ein makroskopischer Detektor mittelt über die quantenmechanischen Oszillationen:
   $ overline(|phi.alt_n (x)|^2) arrow.r.long P_"cl" (x) = frac(1, pi sqrt(x_"max"^2 - x^2)) $
Die klassische Wahrscheinlichkeitsdichte ist exakt der glatte Scharmittelwert der quantenmechanischen Wahrscheinlichkeitsverteilung!

#diagram(caption: [Bohrsches Korrespondenzprinzip: Vergleich der quantenmechanischen Wahrscheinlichkeitsdichte $|phi.alt_n (x)|^2$ für $n = 8$ mit der klassischen Verteilung $P_"cl" (x) prop 1 / sqrt(x_"max"^2 - x^2)$.], {
  import draw: *
  let hermite(n, x) = {
    if n == 0 { 1.0 }
    else if n == 1 { 2.0 * x }
    else {
      let h0 = 1.0
      let h1 = 2.0 * x
      for k in range(1, n) {
        let h2 = 2.0 * x * h1 - 2.0 * k * h0
        h0 = h1
        h1 = h2
      }
      h1
    }
  }
  let fact8 = range(1, 9).fold(1.0, (a, b) => a * b)
  let norm8 = 1.0 / calc.sqrt(calc.pow(2.0, 8) * fact8 * calc.sqrt(calc.pi))
  let aho = 3.2 / calc.sqrt(17.0)

  // Achsen
  line((-4.5, 0), (4.5, 0), stroke: 1pt + black, mark: (end: ">"))
  content((4.5, -0.35), text(size: 8.5pt)[$x$], anchor: "north-east", padding: 2pt)
  line((0, -0.2), (0, 3.8), stroke: 1pt + black, mark: (end: ">"))
  content((-0.2, 3.75), text(size: 8.5pt)[$P(x)$], anchor: "south-east", padding: 2pt)
  
  // Umkehrpunkte x_max = -3.2 und +3.2 gestrichelt
  line((-3.2, 0), (-3.2, 3.5), stroke: (thickness: 0.8pt, dash: "dotted", paint: rgb("c92a2a")))
  line((3.2, 0), (3.2, 3.5), stroke: (thickness: 0.8pt, dash: "dotted", paint: rgb("c92a2a")))
  content((-3.2, -0.35), text(size: 8.5pt)[$-x_"max"$], anchor: "north", padding: 2pt)
  content((3.2, -0.35), text(size: 8.5pt)[$+x_"max"$], anchor: "north", padding: 2pt)
  content((0.0, -0.35), text(size: 8.5pt)[$0$], anchor: "north", padding: 2pt)
  
  // Klassische Verteilung P_cl(x) = 0.65 / sqrt(1 - (x/3.2)^2) (orange gestrichelt)
  let pts-cl = range(0, 101).map(i => {
    let x = -3.12 + 6.24 * (i / 100)
    let y = calc.min(3.55, 0.65 / calc.sqrt(1.0 - calc.pow(x / 3.2, 2)))
    (x, y)
  })
  line(..pts-cl, stroke: (thickness: 1.4pt, dash: "dashed", paint: rgb("e67700")))
  content((3.35, 3.15), text(size: 8.5pt, fill: rgb("e67700"))[$P_"cl" (x) prop frac(1, sqrt(x_"max"^2 - x^2))$], anchor: "west", padding: 2pt)
  
  // Exakte quantenmechanische Wahrscheinlichkeitsdichte |phi_8(x)|^2
  let pts-q8 = range(0, 181).map(i => {
    let x = -3.85 + 7.70 * (i / 180)
    let xi = x / aho
    let psi = norm8 * hermite(8, xi) * calc.exp(-0.5 * xi * xi)
    (x, 10.5 * psi * psi)
  })
  line(..pts-q8, stroke: 1.5pt + rgb("1c499c"))
  content((-1.55, 2.35), text(size: 8.5pt, fill: rgb("1c499c"))[$|phi.alt_8 (x)|^2$], anchor: "south", padding: 2pt)
})

#simulation("08_harmonischer_oszillator.html", "Harmonischer Oszillator, Kohärente Zustände & Korrespondenzprinzip")[
  Erkunde Energieeigenzustände $ket(n)$ ($n = 0 dots 15$) inklusive Tunnelwahrscheinlichkeit in den klassisch verbotenen Bereich und Bohrscher Korrespondenz zu $P_"cl" (x)$ oder beobachte nicht zerfließende kohärente Glauber-Zustände $ket(alpha)$ inklusive Poisson-Verteilung und Phasenraum-Kreisbahn.
]

#line(length: 100%, stroke: 0.5pt + luma(180))

#uebung(title: "Bezug zu Blatt 08 (Aufgaben 8.2 & 8.3): Harmonischer Oszillator – Varianzen & Zeitentwicklung")[
  - *Aufgabe 8.2 (Scharfe Observablen aus unscharfen):* Die Eigenfunktionen $psi_n (x) = N_n H_n (x \/ sigma) e^(-(x \/ sigma)^2 \/ 2)$ mit der Oszillatorlänge $sigma = sqrt(planck \/ (m omega))$ sind gleichzeitig Eigenfunktionen der Fouriertransformation (mit Impulsbreite $sigma_k = 1 \/ sigma$). Berechnet man $op(E)_"kin" = op(p)^2 \/ (2m)$ bequem in der Impulsbasis und $op(E)_"pot" = 1/2 m omega^2 op(x)^2$ in der Ortsbasis, erhält man (Virialsatz):
    $ expval(E_"kin")_n = expval(E_"pot")_n = 1/2 planck omega (n + 1/2) $
    mit nicht verschwindenden Einzelvarianzen (für $n = 0$: $1/8 planck^2 omega^2$; für $n = 1$: $3/8 planck^2 omega^2$):
    $ Delta^2 E_("kin", n) = Delta^2 E_("pot", n) = 1/8 planck^2 omega^2 (n^2 + n + 1) > 0. $
    Obwohl kinetische und potentielle Energie einzeln *unscharf* sind, ist ihre Summe $op(H) = op(E)_"kin" + op(E)_"pot"$ in jedem Energieeigenzustand $ket(n)$ absolut *scharf*: $expval(E_"ges")_n = planck omega (n + 1/2)$ und $Delta^2 E_("ges", n) = 0$.

  - *Aufgabe 8.3 (Zeitentwicklung einer Superposition):* Startet das Teilchen im Zustand $ket(Psi(0)) = 1/sqrt(2) (ket(0) + ket(1))$, entwickelt es sich gemäß
    $ ket(Psi(t)) = (e^(-i omega t \/ 2)) / sqrt(2) (ket(0) + e^(-i omega t) ket(1)). $
    Da $bra(n) op(x) ket(n) = 0$ aus Paritätsgründen verschwindet und das Übergangsmatrixelement $bra(0) op(x) ket(1) = sigma \/ sqrt(2)$ beträgt, schwingt der Ortserwartungswert exakt wie ein klassischer harmonischer Oszillator mit Periode $T = 2 pi \/ omega$:
    $ expval(x)(t) = sigma / sqrt(2) cos(omega t) = sqrt(planck / (2 m omega)) cos(omega t). $
]