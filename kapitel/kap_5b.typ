#import "../template.typ": *

== Winkelanteil der Wellenfunktion und quantenmechanischer Drehimpuls

#intuition[
  Bei der Separation der dreidimensionalen Schrödingergleichung für ein beliebiges kugelsymmetrisches Potential $V(r)$ haben wir festgestellt, dass der Winkelanteil der Wellenfunktion überhaupt nicht vom genauen Verlauf von $V(r)$ abhängt. Die entstehenden Kugelflächenfunktionen $Y_l^m (theta, phi.alt)$ sind universelle Eigenfunktionen der Drehimpulserhaltung in der Quantenmechanik.

  Während ein klassisches Teilchen im Zentralkraftfeld einen Drehimpulsvektor $arrow(L) = arrow(r) times arrow(p)$ besitzt, dessen Betrag und sämtliche drei Raumkomponenten $(L_x, L_y, L_z)$ gleichzeitig scharfe Werte annehmen, verbietet die Quantenmechanik eine vollständige Festlegung der Raumrichtung:
  1. *Nichtvertauschbarkeit der Komponenten:* Die Drehimpulsoperatoren $op(L)_x, op(L)_y, op(L)_z$ kommutieren nicht miteinander. Nach der verallgemeinerten Unschärferelation können niemals zwei verschiedene Komponenten gleichzeitig exakt gemessen werden (sofern der Drehimpuls nicht Null ist).
  2. *Richtungsquantelung:* Nur der Gesamtbetrag $op(L)^2$ und eine einzige ausgezeichnete Projektion (konventionell $op(L)_z$) lassen sich gleichzeitig scharf bestimmen. Der Drehimpulsvektor präzediert auf einem diskreten Kegel um die $z$-Achse, während $L_x$ und $L_y$ prinzipiell unscharf bleiben.
]

=== Drehimpulsoperator und Vertauschungsrelationen
Ausgehend vom klassischen Bahndrehimpuls $arrow(L) = arrow(x) times arrow(p)$ erhalten wir durch das Korrespondenzprinzip ($op(arrow(p)) = -i planck nabla$) den quantenmechanischen Drehimpulsoperator in Ortsdarstellung:

#definition(title: "Quantenmechanischer Bahndrehimpulsoperator")[
  $ op(arrow(L)) = op(arrow(r)) times op(arrow(p)) = vec(op(L)_x, op(L)_y, op(L)_z) = vec(op(y) op(p)_z - op(z) op(p)_y, op(z) op(p)_x - op(x) op(p)_z, op(x) op(p)_y - op(y) op(p)_x) = - i planck vec(y frac(partial, partial z) - z frac(partial, partial y), z frac(partial, partial x) - x frac(partial, partial z), x frac(partial, partial y) - y frac(partial, partial x)) $
]

*Transformation der $z$-Komponente in Kugelkoordinaten:*
Betrachten wir die Ableitung einer Funktion $f(x, y, z)$ nach dem Azimutwinkel $phi.alt$ mittels Kettenregel (mit $x = r sin theta cos phi.alt$, $y = r sin theta sin phi.alt$, $z = r cos theta$):
$ frac(partial f, partial phi.alt) = frac(partial f, partial x) frac(partial x, partial phi.alt) + frac(partial f, partial y) frac(partial y, partial phi.alt) + frac(partial f, partial z) frac(partial z, partial phi.alt) $
Mit $frac(partial x, partial phi.alt) = - r sin theta sin phi.alt = -y$, $frac(partial y, partial phi.alt) = r sin theta cos phi.alt = x$ und $frac(partial z, partial phi.alt) = 0$ ergibt sich:
$ frac(partial f, partial phi.alt) = x frac(partial f, partial y) - y frac(partial f, partial x) $
Damit nimmt der Operator $op(L)_z$ in Kugelkoordinaten eine besonders einfache Gestalt an:
$ op(L)_z = - i planck frac(partial, partial phi.alt) $
Wenden wir diesen Operator auf die separierte Wasserstoff-Wellenfunktion $psi_(n l m) (r, theta, phi.alt) = R_(n l) (r) P_l^m (cos theta) e^(i m phi.alt)$ an, erhalten wir unmittelbar:
$ op(L)_z { R_(n l) (r) P_l^m (cos theta) e^(i m phi.alt) } = - i planck (i m) R_(n l) (r) P_l^m (cos theta) e^(i m phi.alt) = m planck psi_(n l m) $
Die Zustände $ket(n\, l\, m)$ sind somit exakte Eigenzustände zu $op(L)_z$:
$ op(L)_z ket(n\, l\, m) = m planck ket(n\, l\, m) wide (m in {-l, -l+1, dots, l}) $

*Warum gilt dies nicht gleichzeitig für $op(L)_x$ und $op(L)_y$?*
In der Quantenmechanik können zwei Observable $op(A)$ und $op(B)$ genau dann eine gemeinsame Basis aus Eigenzuständen besitzen (also gleichzeitig scharf gemessen werden), wenn ihr Kommutator verschwindet ($[op(A), op(B)] = 0$). Ist $[op(A), op(B)] != 0$, gilt die *verallgemeinerte Heisenbergsche Unschärferelation* (Robertson-Relation):
$ "Var"(A) dot "Var"(B) >= | 1/2 expval([op(A), op(B)]) |^2 $
Für Ort und Impuls liefert die Produktregel $[op(x), op(p)_x] = i planck op(bb(1))$ und damit $"Var"(x) "Var"(p) >= planck^2 / 4$.

#herleitung(title: "Vertauschungsrelationen der Drehimpulsoperatoren")[
  Wir berechnen den Kommutator $[op(L)_x, op(L)_y]$ mithilfe der kanonischen Relationen $[op(x)_j, op(p)_k] = i planck delta_(j k)$ und $[op(x)_j, op(x)_k] = [op(p)_j, op(p)_k] = 0$:
  $ [op(L)_x, op(L)_y] = [op(y) op(p)_z - op(z) op(p)_y, op(z) op(p)_x - op(x) op(p)_z] $
  Da Operatoren verschiedener Koordinatenachsen vertauschen, tragen nur die Terme mit $[op(z), op(p)_z] = i planck$ bei:
  $ [op(L)_x, op(L)_y] = [op(y) op(p)_z, op(z) op(p)_x] + [op(z) op(p)_y, op(x) op(p)_z] $
  $ = op(y) [op(p)_z, op(z)] op(p)_x + op(x) [op(z), op(p)_z] op(p)_y = - i planck op(y) op(p)_x + i planck op(x) op(p)_y = i planck (op(x) op(p)_y - op(y) op(p)_x) = i planck op(L)_z $

  *Betragsquadrat $op(L)^2 = op(L)_x^2 + op(L)_y^2 + op(L)_z^2$:*
  Berechnen wir den Kommutator mit $op(L)_z$:
  $ [op(L)_x^2, op(L)_z] = op(L)_x [op(L)_x, op(L)_z] + [op(L)_x, op(L)_z] op(L)_x = -i planck (op(L)_x op(L)_y + op(L)_y op(L)_x) $
  $ [op(L)_y^2, op(L)_z] = op(L)_y [op(L)_y, op(L)_z] + [op(L)_y, op(L)_z] op(L)_y = +i planck (op(L)_y op(L)_x + op(L)_x op(L)_y) $
  In der Summe heben sich beide Terme exakt auf, und $[op(L)_z^2, op(L)_z] = 0$. Folglich kommutiert $op(L)^2$ mit allen Komponenten!
]

#definition(title: "Fundamental-Algebra des Drehimpulses")[
  Die Drehimpulskomponenten erfüllen zyklische Vertauschungsrelationen:
  $ [op(L)_x, op(L)_y] = i planck op(L)_z, wide [op(L)_y, op(L)_z] = i planck op(L)_x, wide [op(L)_z, op(L)_x] = i planck op(L)_y $
  Das Betragsquadrat vertauscht mit jeder einzelnen Komponente:
  $ [op(L)^2, op(L)_x] = [op(L)^2, op(L)_y] = [op(L)^2, op(L)_z] = 0 $
]

=== Gemeinsame Eigenfunktionen: Kugelflächenfunktionen und Richtungsquantelung
In Kugelkoordinaten lautet der Operator $op(L)^2$ (bis auf $-planck^2$ exakt der Winkelanteil des Laplace-Operators $Delta$, Demtröder Gl. 4.96):
$ op(L)^2 = - planck^2 [ frac(1, sin theta) frac(partial, partial theta) (sin theta frac(partial, partial theta)) + frac(1, sin^2 theta) frac(partial^2, partial phi.alt^2) ] $
Durch Einsetzen der separierten Winkelgleichung liefert die Anwendung auf $psi_(n l m)$:

#definition(title: "Eigenwertgleichungen und Kugelflächenfunktionen")[
  Die *Kugelflächenfunktionen* $Y_l^m (theta, phi.alt)$ bilden die gemeinsame Orthonormalbasis zu $op(L)^2$ und $op(L)_z$:
  $ op(L)^2 ket(l\, m) = planck^2 l(l + 1) ket(l\, m), wide op(L)_z ket(l\, m) = planck m ket(l\, m) $
  mit der Drehimpulsquantenzahl $l in {0, 1, 2, dots}$ und der magnetischen Quantenzahl $m in {-l, -l+1, dots, +l}$ ($2l + 1$ Zustände pro $l$).

  In Ortsdarstellung auf der Einheitskugeloberfläche lauten sie:
  $ Y_l^m (theta, phi.alt) = braket(theta\, phi.alt, l\, m) = frac(N_(l m), sqrt(2 pi)) P_l^m (cos theta) e^(i m phi.alt) $
  mit dem Normierungsfaktor $N_(l m) = sqrt(frac((2l + 1)(l - m)!, 2 (l + m)!))$ für $m >= 0$. Sie erfüllen die Orthonormalitätsrelation auf der Kugeloberfläche (*"Fourier-Zerlegung auf einer Kugel"*):
  $ integral_0^(2 pi) d phi.alt integral_0^pi sin theta d theta thin (Y_l^m (theta, phi.alt))^* Y_(l')^(m') (theta, phi.alt) = delta_(l l') delta_(m m') $
]

*Richtungsquantelung und das Vektorkegel-Modell (Demtröder Abb. 4.30):*
Der Betrag des Drehimpulses beträgt $|arrow(L)| = planck sqrt(l(l + 1))$. Für $l > 0$ ist die maximale Projektion auf die $z$-Achse ($m = l$) stets kleiner als die Gesamtlänge:
$ |L_z|_"max" = l planck < sqrt(l(l + 1)) planck = |arrow(L)| $
Der Vektor $arrow(L)$ kann sich also niemals exakt parallel zur $z$-Achse ausrichten! Die verbleibenden transversalen Komponenten erfüllen:
$ expval(op(L)_x^2 + op(L)_y^2) = expval(op(L)^2 - op(L)_z^2) = [ l(l + 1) - m^2 ] planck^2 > 0 $
Da $L_x$ und $L_y$ unscharf sind ($expval(op(L)_x) = expval(op(L)_y) = 0$), veranschaulicht man den Zustand $ket(l\, m)$ als einen Vektor der Länge $sqrt(l(l + 1)) planck$, der auf einem Kegel mit festem Öffnungswinkel $cos alpha = m / sqrt(l(l + 1))$ statistisch um die $z$-Achse präzediert.

#diagram(caption: [Richtungsquantelung / Vektorkegel-Modell für $l = 2$: Drehimpulsbetrag $sqrt(6) planck$ und die 5 quantisierten Projektionen $m = -2, -1, 0, +1, +2$ auf die $z$-Achse.], {
  import draw: *
  // z-Achse (Quantisierungsachse)
  line((0, -3.0), (0, 3.2), stroke: 1.2pt + black, mark: (end: ">"))
  content((-0.2, 3.2), text(size: 8.5pt)[$L_z$], anchor: "east", padding: 2pt, fill: white)
  // y-Achse (transversale Ebene)
  line((0, 0), (4.0, 0), stroke: 0.8pt + luma(140), mark: (end: ">"))
  content((4.0, -0.25), text(size: 8pt)[$L_(x,y)$], anchor: "north", padding: 2pt, fill: white)

  // Halbkreis für Betrag sqrt(6) = 2.449
  arc((0, -2.45), start: -90deg, stop: 90deg, radius: 2.45, stroke: (thickness: 0.8pt, dash: "dashed", paint: luma(130)))

  // m = +2: z = +2.0, x = sqrt(6 - 4) = 1.41
  line((0, 0), (1.41, 2.0), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  line((0, 2.0), (1.41, 2.0), stroke: (thickness: 0.7pt, dash: "dotted", paint: rgb("c92a2a")))
  content((-0.15, 2.0), text(size: 8pt)[$+2 planck$], anchor: "east", padding: 2pt, fill: white)
  content((1.55, 2.1), text(size: 8pt)[$m = +2$], anchor: "west", padding: 2pt, fill: white)

  // m = +1: z = +1.0, x = sqrt(6 - 1) = 2.24
  line((0, 0), (2.24, 1.0), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  line((0, 1.0), (2.24, 1.0), stroke: (thickness: 0.7pt, dash: "dotted", paint: rgb("c92a2a")))
  content((-0.15, 1.0), text(size: 8pt)[$+planck$], anchor: "east", padding: 2pt, fill: white)
  content((2.38, 1.05), text(size: 8pt)[$m = +1$], anchor: "west", padding: 2pt, fill: white)

  // m = 0: z = 0.0, x = sqrt(6) = 2.45
  line((0, 0), (2.45, 0.0), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  content((-0.15, 0.0), text(size: 8pt)[$0$], anchor: "east", padding: 2pt, fill: white)
  content((2.58, 0.22), text(size: 8pt)[$m = 0$], anchor: "west", padding: 2pt, fill: white)

  // m = -1: z = -1.0, x = 2.24
  line((0, 0), (2.24, -1.0), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  line((0, -1.0), (2.24, -1.0), stroke: (thickness: 0.7pt, dash: "dotted", paint: rgb("c92a2a")))
  content((-0.15, -1.0), text(size: 8pt)[$-planck$], anchor: "east", padding: 2pt, fill: white)
  content((2.38, -1.05), text(size: 8pt)[$m = -1$], anchor: "west", padding: 2pt, fill: white)

  // m = -2: z = -2.0, x = 1.41
  line((0, 0), (1.41, -2.0), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  line((0, -2.0), (1.41, -2.0), stroke: (thickness: 0.7pt, dash: "dotted", paint: rgb("c92a2a")))
  content((-0.15, -2.0), text(size: 8pt)[$-2 planck$], anchor: "east", padding: 2pt, fill: white)
  content((1.55, -2.1), text(size: 8pt)[$m = -2$], anchor: "west", padding: 2pt, fill: white)

  // Betragsangabe
  content((1.0, 2.75), text(size: 8.5pt)[$|arrow(L)| = sqrt(6) planck$], anchor: "south", padding: 2pt, fill: white)
})

#simulation("11_kugelflaechenfunktionen.html", [Kugelflächenfunktionen $Y_l^m$ & Schnittebenen-Explorer])[
  Untersuche die Kugelflächenfunktionen $Y_l^m (theta, phi.alt)$ bis $l = 25$ (komplex und als reelle Linearkombinationen $F_x, F_y, F_z$) als deformierte Kugel, Farbprojektion, $|Y|^2$-Phasen-Polarplot oder synchron in allen vier Ansichten – inklusive frei neigbarer Schnittebene und 2D-Profilen.
]

=== Polardiagramme und reelle Orbitale
Während die 3D-Klickwolken in Abschnitt 5.2.2 die vollständige räumliche Aufenthaltswahrscheinlichkeit $|R_(n l) (r) Y_l^m (theta, phi.alt)|^2$ (inklusive radialer Knotenflächen wie beim $2s$-Zustand) zeigen, betrachten wir im Folgenden isoliert nur die *reine Winkelverteilung* $|Y_l^m (theta, phi.alt)|^2$. Sie lässt sich anschaulich konstruieren, indem man die Winkelabhängigkeit über $theta in [0, pi]$ abrollt und anschließend in ein Polardiagramm überträgt:

- *$s$-Zustand ($l = 0, m = 0$):*
  $ Y_0^0 (theta, phi.alt) = frac(1, 2 sqrt(pi)) wide arrow.r wide |Y_0^0|^2 = frac(1, 4 pi) = "const" $
  Die Aufenthaltswahrscheinlichkeit ist in alle Raumrichtungen exakt gleich (Kugelsymmetrie).
- *$p_z$-Zustand ($l = 1, m = 0$):*
  $ Y_1^0 (theta, phi.alt) = 1/2 sqrt(frac(3, pi)) cos theta $
  Für $theta in [0, pi/2)$ (obere Halbkugel) ist $Y_1^0 > 0$, am Äquator ($theta = pi/2$) liegt eine *Knotenebene*, und für $theta in (pi/2, pi]$ (untere Halbkugel) ist $Y_1^0 < 0$. Im Polardiagramm $|Y_1^0|^2 prop cos^2 theta$ entsteht die charakteristische rotationssymmetrische Hantel entlang der $z$-Achse.
- *$d_(z^2)$-Zustand ($l = 2, m = 0$):*
  $ Y_2^0 (theta, phi.alt) = 1/4 sqrt(frac(5, pi)) (2 cos^2 theta - sin^2 theta) = 1/4 sqrt(frac(5, pi)) (3 cos^2 theta - 1) $
  Besitzt zwei symmetrische Knotenkegel bei $theta approx 0.304 pi$ ($54.7 degree$) und $pi - 0.304 pi$, was im Polardiagramm zu den zwei Hauptkeulen entlang $z$ und einem Äquatorwulst führt.
- #block(breakable: false)[*Zustände mit $m != 0$ und reelle Linearkombinationen:* \
  $ Y_1^(plus.minus 1) (theta, phi.alt) = minus.plus 1/2 sqrt(frac(3, 2 pi)) sin theta thin e^(plus.minus i phi.alt) $]
  Wegen $|e^(plus.minus i phi.alt)|^2 = 1$ ist das Betragsquadrat $|Y_1^(plus.minus 1)|^2 prop sin^2 theta$ vollkommen rotationssymmetrisch um die $z$-Achse und besitzt am Äquator ($theta = pi/2$) sein Maximum – dieser komplexe Eigenzustand bildet also *keine Hantel-Struktur*, sondern einen Torus um die $z$-Achse!

  Um die aus der Chemie bekannten reellen Hantel-Orbitale entlang der $x$- und $y$-Achse zu erhalten, bildet man orthogonale Linearkombinationen der entarteten Eigenfunktionen $Y_1^(+1)$ und $Y_1^(-1)$:
  $ p_x prop frac(1, sqrt(2)) (Y_1^(-1) - Y_1^(+1)) = sqrt(frac(3, 4 pi)) sin theta cos phi.alt = sqrt(frac(3, 4 pi)) frac(x, r) $
  $ p_y prop frac(i, sqrt(2)) (Y_1^(-1) + Y_1^(+1)) = sqrt(frac(3, 4 pi)) sin theta sin phi.alt = sqrt(frac(3, 4 pi)) frac(y, r) $

#diagram(caption: [Polardiagramme von $|Y_(l m) (theta, phi.alt)|^2$ in der $x z$-Ebene für $s$ ($l = 0$), $p_z$ ($l = 1, m = 0$) und $p_x$ ($l = 1$, reelle Kombination entlang $x$).], {
  import draw: *
  // 1. s-Orbital (Zentrum bei x = -4.0, y = 0)
  line((-5.3, 0), (-2.7, 0), stroke: 0.8pt + luma(140), mark: (end: ">"))
  line((-4.0, -1.4), (-4.0, 1.5), stroke: 0.8pt + luma(140), mark: (end: ">"))
  content((-2.7, -0.3), text(size: 8pt)[$x$], anchor: "north", padding: 2pt, fill: white)
  content((-4.0, 1.55), text(size: 8pt)[$z$], anchor: "south", padding: 2pt, fill: white)
  line(
    ..range(0, 73).map(i => {
      let a = i * 5deg
      (-4.0 + 0.9 * calc.sin(a), 0.9 * calc.cos(a))
    }),
    stroke: 1.6pt + rgb("1c499c")
  )
  content((-4.0, -1.8), text(size: 8.5pt)[$s$ ($l=0, m=0$)], anchor: "north", padding: 2pt, fill: white)

  // 2. p_z-Orbital (Zentrum bei x = 0.0, y = 0)
  line((-1.3, 0), (1.3, 0), stroke: 0.8pt + luma(140), mark: (end: ">"))
  line((0.0, -1.5), (0.0, 1.6), stroke: 0.8pt + luma(140), mark: (end: ">"))
  content((1.3, -0.3), text(size: 8pt)[$x$], anchor: "north", padding: 2pt, fill: white)
  content((0.0, 1.65), text(size: 8pt)[$z$], anchor: "south", padding: 2pt, fill: white)
  line(
    ..range(0, 73).map(i => {
      let a = i * 5deg
      let r = 1.3 * calc.pow(calc.cos(a), 2)
      (r * calc.sin(a), r * calc.cos(a))
    }),
    stroke: 1.6pt + rgb("2b8a3e")
  )
  content((0.0, -1.8), text(size: 8.5pt)[$p_z$ ($l=1, m=0$)], anchor: "north", padding: 2pt, fill: white)

  // 3. p_x-Orbital (Zentrum bei x = 4.0, y = 0)
  line((2.5, 0), (5.5, 0), stroke: 0.8pt + luma(140), mark: (end: ">"))
  line((4.0, -1.4), (4.0, 1.5), stroke: 0.8pt + luma(140), mark: (end: ">"))
  content((5.5, -0.3), text(size: 8pt)[$x$], anchor: "north", padding: 2pt, fill: white)
  content((4.0, 1.55), text(size: 8pt)[$z$], anchor: "south", padding: 2pt, fill: white)
  line(
    ..range(0, 73).map(i => {
      let a = i * 5deg
      let r = 1.3 * calc.pow(calc.sin(a), 2)
      (4.0 + r * calc.sin(a), r * calc.cos(a))
    }),
    stroke: 1.6pt + rgb("c92a2a")
  )
  content((4.0, -1.8), text(size: 8.5pt)[$p_x$ ($l=1, |m|=1$)], anchor: "north", padding: 2pt, fill: white)
})

#uebung(title: "Bezug zu Blatt 10 (Aufgaben 10.1 & 10.2): Drehimpulseigenfunktionen & Darstellungen der Kugelflächenfunktionen")[
  - *Eigenwertgleichung von $op(L)_z$ und Verifikation (Aufgabe 10.1):* Aus $op(arrow(L)) = op(arrow(r)) times op(arrow(p))$ folgt $op(L)_z = (planck \/ i)(x frac(partial, partial y) - y frac(partial, partial x))$. Über die Kettenregel in Kugelkoordinaten verschwinden die Koeffizienten von $frac(partial, partial r)$ und $frac(partial, partial theta)$ wegen $x frac(partial r, partial y) - y frac(partial r, partial x) = 0$ identisch, während $x frac(partial phi.alt, partial y) - y frac(partial phi.alt, partial x) = 1$ unmittelbar auf
    $ op(L)_z = frac(planck, i) frac(partial, partial phi.alt) $
    führt. Die Eigenwertgleichung $op(L)_z ket(l\, m) = planck m ket(l\, m)$ besitzt damit die Ortsdarstellung $braket(arrow(x), l\, m) = f(r, theta) e^(i m phi.alt)$, wobei die $2 pi$-Periodizität (Eindeutigkeit) $m in ZZ$ erzwingt ($m = 0$ bei $phi.alt$-Unabhängigkeit). Durch direktes Einsetzen in $op(arrow(L))^2$ und $op(L)_z$ lassen sich die niedrigsten Kugelflächenfunktionen $Y_0^0$, $Y_1^0$ und $Y_1^(plus.minus 1)$ als gemeinsame Eigenfunktionen mit Eigenwerten $planck^2 l(l + 1)$ und $planck m$ bestätigen.

  - *Plot-Darstellungen von $Y_(l m)$ und reelle Kombinationen (Aufgabe 10.2):* Für $l = 1$ und $m in {-1, 0, +1}$ lassen sich in `PlotSphericalHarmonics.py`, `BeispielKartesischerPlot.py` und `BeispielDichtePlotAufEinheitskugel.py` drei komplementäre Darstellungen von $|Y_(l m) (theta, phi.alt)|^2$ vergleichen:
    1. *Separate 1D-Schnitte über $theta$ und $phi.alt$:* Zeigen die $phi.alt$-Unabhängigkeit der Betragsquadrate $|Y_(l m)|^2$ (konstant in $phi.alt$).
    2. *Kartesischer 3D-Radiusplot mit Phasenfarbe:* Der Abstand vom Ursprung entspricht $|Y_(l m)|^2$ (oder wahlweise $|Re Y|$ bzw. $|Im Y|$), während die Farbe die komplexe Phase $arg(Y_(l m))$ kodiert (ein Phasensprung von $pi$ markiert einen Vorzeichenwechsel).
    3. *Farb- oder Helligkeitsdichte auf der Einheitskugel:* Bildet $|Y_(l m)|^2$, $Re Y_(l m)$ oder $Im Y_(l m)$ verzerrungsfrei direkt auf die Kugeloberfläche $r = 1$ ab.
    Die Überlagerungen $F_x (theta, phi.alt) = frac(1, sqrt(2))(Y_1^1 - Y_1^(-1))$, $F_y (theta, phi.alt) = frac(1, sqrt(2))(Y_1^1 + Y_1^(-1))$ und $F_z (theta, phi.alt) = Y_1^0$ brechen die Azimutalsymmetrie von $|Y_1^(plus.minus 1)|^2$ und erzeugen Hantel-Maxima entlang der $x$-, $y$- bzw. $z$-Achse ($theta = pi\/2$ bei $phi.alt in {0, pi}$ für $F_x$, $phi.alt in {pi\/2, 3 pi\/2}$ für $F_y$ sowie $theta in {0, pi}$ für $F_z$).

  - *Kombination zur Gesamtwellenfunktion (`Wasserstoff_Phue.py`):* Multipliziert man den über rekursive zugeordnete Laguerre-Polynome berechneten Radialanteil $R_(n l) (r)$ mit $Y_(l m) (theta, phi.alt)$, erhält man die vollständige Eigenfunktion
    $ Psi_(n l m) (r, theta, phi.alt) = R_(n l) (r) Y_(l m) (theta, phi.alt) $
    und kann daraus hochaufgelöste 2D-Wahrscheinlichkeitsdichteschnitte $|Psi_(n l m)|^2$ in der $x z$- und $x y$-Ebene (`DensityCut_xz_*.png`, `DensityCut_xy_*.png`) auswerten.
]

#line(length: 100%, stroke: 0.5pt + luma(180))

== Zusammenfassung des Modells für Wasserstoff

=== Vollständige Quantenzahlen, Nomenklatur und $n^2$-Entartung
Die gesamte stationäre Relativwellenfunktion des Wasserstoffatoms faktorisiert in Radial- und Winkelanteil:
$ psi_(n l m) (r, theta, phi.alt) = R_(n l) (r) dot Y_l^m (theta, phi.alt) $

#definition(title: "Quantenzahlen und Entartungsgrad im Coulomb-Potential")[
  Jeder gebundene Zustand ($E < 0$) wird eindeutig durch drei ganzzahlige Quantenzahlen festgelegt:
  - *Hauptquantenzahl $n in {1, 2, 3, dots}$:* Bestimmt die Energieeigenwerte $E_n = - R_y^* Z^2 / n^2$ (mit $R_y^* approx 13.6 thin "eV"$).
  - *Bahndrehimpulsquantenzahl $l in {0, 1, dots, n - 1}$:* Bestimmt den Betrag $|arrow(L)| = planck sqrt(l(l+1))$.
  - *Magnetische Quantenzahl $m in {-l, dots, +l}$:* Bestimmt die Projektion $L_z = m planck$.

  *Spektroskopische Notation (Demtröder Tab. 5.3):*
  - $l = 0 arrow.r s$, $l = 1 arrow.r p$, $l = 2 arrow.r d$, $l = 3 arrow.r f$, $l = 4 arrow.r g$, $dots$

  *Zufällige $l$-Entartung im $1/r$-Potential:*
  Da die Energie $E_n$ im reinen Coulomb-Potential nur von $n$ abhängt (und weder von $l$ noch von $m$), fallen zu jeder Hauptquantenzahl $n$ insgesamt
  $ g_n = sum_(l=0)^(n-1) (2 l + 1) = n^2 $
  verschiedene räumliche Wellenfunktionen energetisch zusammen (ohne Spin). So ist $n = 1$ nicht entartet ($1s$), $n = 2$ vierfach entartet ($2s$ sowie $2p_(-1, 0, +1)$) und $n = 3$ neunfach entartet ($3s, 3p, 3d$).
]

=== Räumliche Gestalt der Orbitale ("Klick-Darstellung")
Stellt man sich viele wiederholte Ortsmessungen am Elektron vor, zeichnet die Aufenthaltswahrscheinlichkeitsdichte $|psi_(n l m) (r, theta, phi.alt)|^2$ im Raum eine charakteristische Punktwolke (*"Klick-Darstellung"*):
+ *$1s$-Zustand ($psi_(100)$):*
  Kugelsymmetrisch ($Y_0^0 = 1 / (2 sqrt(pi))$). Während $|psi_(100)|^2$ am Kern ($r = 0$) maximal ist, erreicht die radiale Schalenwahrscheinlichkeit $r^2 |R_(10)|^2$ ihr Maximum exakt bei $r = 1 thin a_B'$.
+ *$2s$-Zustand ($psi_(200)$):*
  Ebenfalls kugelsymmetrisch, jedoch mit einer ausgeprägten *radialen Knotenfläche* (Kugelschale verschwindender Dichte) bei $r = 2 thin a_B'$, getrennt in ein kleines inneres und ein dominantes äußeres Maximum bei ca. $5.2 thin a_B'$.
+ *$2p_z$-Zustand ($psi_(210)$):*
  Wegen $Y_1^0 prop cos theta$ ist die Aufenthaltswahrscheinlichkeit am Äquator ($theta = pi/2$) identisch Null und formt zwei symmetrische Wolken ober- und unterhalb des Kerns. Der radiale Teil $r^2 |R_(21)|^2$ besitzt ein einzelnes Maximum exakt bei $r = 4 thin a_B' = n^2 a_B'$.

=== Energieniveauschema (Grotrian-Diagramm)
Für negative Energien ($E < 0$) liegen diskrete, sich zur *Ionisationsgrenze* $E = 0$ hin gemäß $E_n prop -1/n^2$ verdichtende Energieniveaus vor. Für $E > 0$ schließt sich das kontinuierliche Spektrum freier, nicht gebundener Elektronen an.

#diagram(caption: [Termschema des Wasserstoffatoms ($n = 1, 2, 3, 4$ bis zur Ionisationsgrenze $E = 0$) mit den Übergängen der Lyman-, Balmer- und Paschen-Serie.], {
  import draw: *
  // Energieachse links
  line((0, -0.3), (0, 5.1), stroke: 1pt + black, mark: (end: ">"))
  content((-0.2, 5.1), text(size: 8.5pt)[$E$], anchor: "south-east", padding: 2pt, fill: white)

  // Energieniveaus: n=1 (0.0), n=2 (2.6), n=3 (3.5), n=4 (4.15), n=inf (4.8)
  line((0.3, 0.0), (5.8, 0.0), stroke: 1.5pt + black)
  content((-0.15, 0.0), text(size: 8pt)[$-13.6 thin "eV"$], anchor: "east", padding: 2pt, fill: white)
  content((5.95, 0.0), text(size: 8pt)[$n = 1$], anchor: "west", padding: 2pt, fill: white)

  line((0.3, 2.6), (5.8, 2.6), stroke: 1.3pt + black)
  content((-0.15, 2.6), text(size: 8pt)[$-3.40 thin "eV"$], anchor: "east", padding: 2pt, fill: white)
  content((5.95, 2.6), text(size: 8pt)[$n = 2$], anchor: "west", padding: 2pt, fill: white)

  line((0.3, 3.5), (5.8, 3.5), stroke: 1.2pt + black)
  content((-0.15, 3.5), text(size: 8pt)[$-1.51 thin "eV"$], anchor: "east", padding: 2pt, fill: white)
  content((5.95, 3.5), text(size: 8pt)[$n = 3$], anchor: "west", padding: 2pt, fill: white)

  line((0.3, 4.15), (5.8, 4.15), stroke: 1.1pt + black)
  content((-0.15, 4.15), text(size: 8pt)[$-0.85 thin "eV"$], anchor: "east", padding: 2pt, fill: white)
  content((5.95, 4.15), text(size: 8pt)[$n = 4$], anchor: "west", padding: 2pt, fill: white)

  line((0.3, 4.8), (5.8, 4.8), stroke: (thickness: 1pt, dash: "dashed", paint: luma(100)))
  content((-0.15, 4.8), text(size: 8pt)[$0 thin "eV"$], anchor: "east", padding: 2pt, fill: white)
  content((5.95, 4.8), text(size: 8pt)[$n = oo$ (Ionisation)], anchor: "west", padding: 2pt, fill: white)

  // Lyman-Serie (n -> 1)
  line((0.9, 2.6), (0.9, 0.05), stroke: 1.3pt + rgb("7048e8"), mark: (end: ">"))
  line((1.4, 3.5), (1.4, 0.05), stroke: 1.3pt + rgb("7048e8"), mark: (end: ">"))
  line((1.9, 4.15), (1.9, 0.05), stroke: 1.3pt + rgb("7048e8"), mark: (end: ">"))
  content((2.05, 1.3), align(center, text(size: 8pt, fill: rgb("7048e8"))[Lyman \ (UV)]), anchor: "west", padding: 2pt, fill: white)

  // Balmer-Serie (n -> 2)
  line((2.9, 3.5), (2.9, 2.65), stroke: 1.3pt + rgb("c92a2a"), mark: (end: ">"))
  line((3.5, 4.15), (3.5, 2.65), stroke: 1.3pt + rgb("1c7ed6"), mark: (end: ">"))
  content((3.2, 2.15), text(size: 8pt)[Balmer ($H_alpha, H_beta$)], anchor: "north", padding: 2pt, fill: white)

  // Paschen-Serie (n -> 3)
  line((4.8, 4.15), (4.8, 3.55), stroke: 1.3pt + rgb("e67700"), mark: (end: ">"))
  content((4.8, 3.15), text(size: 8pt, fill: rgb("e67700"))[Paschen (IR)], anchor: "north", padding: 2pt, fill: white)
})

#line(length: 100%, stroke: 0.5pt + luma(180))

== Klassische Korrespondenz und das Bohr-Modell

#intuition[
  Bereits 1913 – mehr als ein Jahrzehnt vor der Schrödingergleichung – gelang es Niels Bohr, die diskreten Energieniveaus und Spektrallinien des Wasserstoffatoms verblüffend genau zu berechnen. Seine halbklassische Theorie kombinierte die klassische Mechanik der Kreisbewegung mit einer ad-hoc-Quantisierungsregel für den Bahndrehimpuls.

  Heute wissen wir, dass Elektronen im Atom keine scharfen Kreisbahnen durchlaufen, sondern durch räumliche Wahrscheinlichkeitswolken beschrieben werden. Dennoch liefert das Bohrsche Modell nicht nur die exakten Energieeigenwerte, sondern bildet über das *Korrespondenzprinzip* im Grenzfall großer Quantenzahlen ($n >> 1$) den direkten Übergang zur klassischen Physik.
]

=== Die Bohrschen Postulate und Herleitung der Kreisbahnen
Um Bohrs Resultat nachzuvollziehen, kombinieren wir die klassische Mechanik der Kreisbewegung eines Elektrons (Masse $m_e$, Ladung $-e$) um den $+Z e$-Kern mit der Quantenbedingung stehender Materiewellen:

#herleitung(title: "Kräftegleichgewicht und Quantisierung stehender Materiewellen")[
  + *Klassische Mechanik (Zentripetalkraft = Coulomb-Kraft):*
    Auf einer Kreisbahn mit Radius $r$ und Umlaufgeschwindigkeit $v$ gilt:
    $ frac(m_e v^2, r) = frac(Z e^2, 4 pi epsilon_0 r^2) wide arrow.r wide m_e v^2 r = frac(Z e^2, 4 pi epsilon_0) $

  + *Quantenmechanische Bohr-Bedingung:*
    Für eine stationäre Bahn muss der Kreisumfang ein ganzzahliges Vielfaches der de-Broglie-Wellenlänge $lambda_"dB" = h / (m_e v)$ betragen:
    $ 2 pi r = n dot lambda_"dB" = frac(n h, m_e v) wide (n = 1, 2, 3, dots) $
    Multiplikation mit $m_e v / (2 pi)$ zeigt die Äquivalenz zur *Drehimpulsquantisierung* (Demtröder Kap. 3.4.2):
    $ L = r m_e v = n planck $

  + *Auflösen nach dem Bahnradius $r_n$:*
    Aus der Quantenbedingung folgt $v = frac(n h, 2 pi m_e r)$. Einsetzen in das Kräftegleichgewicht liefert:
    $ m_e r (frac(n^2 h^2, 4 pi^2 m_e^2 r^2)) = frac(Z e^2, 4 pi epsilon_0 r) $
    Nach Kürzen und Auflösen nach $r$ erhält man die quantisierten Bahnradien:
    $ r_n = (frac(epsilon_0 h^2, pi e^2 m_e Z)) dot n^2 = frac(a_B, Z) dot n^2 $
    mit dem *Bohrschen Radius* $a_B = a_0 = frac(4 pi epsilon_0 planck^2, m_e e^2) approx 0.529 thin "Å"$.

  + *Berechnung der Gesamtenergie:*
    Mit $E_"kin" = 1/2 m_e v^2 = - 1/2 E_"pot"$ (Virialsatz) ergibt sich:
    $ E_n = E_"kin" + E_"pot" = - frac(Z e^2, 8 pi epsilon_0 r_n) = - frac(m_e e^4, 8 epsilon_0^2 h^2) frac(Z^2, n^2) = - R_y frac(Z^2, n^2) $
]

=== Vergleich: Bohrsches Modell vs. exakte Quantenmechanik
Obwohl das Bohrsche Modell die Energieeigenwerte $E_n$ (bis auf die Korrektur zur reduzierten Masse $mu$) exakt vorhersagt, korrigiert die vollständige Quantenmechanik wesentliche physikalische Details (Demtröder Kap. 5.1.4 & 5.8):

#table(
  columns: (2fr, 2.5fr, 2.5fr),
  align: (left, left, left),
  stroke: 0.5pt + luma(150),
  fill: (col, row) => if row == 0 { luma(235) } else { white },
  [*Größe*], [*Bohr-Modell (1913)*], [*Schrödinger-Quantenmechanik*],
  [Energie $E_n$], [$- R_y Z^2 / n^2$], [$- R_y^* Z^2 / n^2$ (identisch bis auf $mu$)],
  [Bahndrehimpuls], [$L = n planck$ ($L = planck$ für $1s$)], [$|arrow(L)| = planck sqrt(l(l+1))$ ($L = 0$ für $1s$)],
  [Aufenthaltsort ($1s$)], [Scharfe Kreisbahn bei $r_1 = a_0$], [Kugelsymmetrische Wolke ($expval(r) = 3/2 a_0$)],
  [Entartung], [Nur ein Zustand pro $n$], [$n^2$ entartete Zustände $psi_(n l m)$]
)

=== Rydberg-Atome, zirkulare Zustände und das Korrespondenzprinzip
Im Grenzfall sehr großer Hauptquantenzahlen ($n >> 1$, sogenannte *Rydberg-Atome*, typisch $n approx 30$ bis $100$) nähert sich die Quantenmechanik gemäß dem *Bohrschen Korrespondenzprinzip* den klassischen Bahnvorstellungen an (Demtröder Kap. 5.8):

+ *Zirkulare Zustände ($l = n - 1$, $|m| = l$):*
  Wählt man zu einem großen $n$ den maximal möglichen Bahndrehimpuls $l = n - 1$, verschwindet die Anzahl der radialen Knoten ($N_"rad" = n - l - 1 = 0$). Die radiale Wahrscheinlichkeitsdichte $P_(n, n-1) (r) prop r^(2n) e^(-2 r / (n a_0))$ bildet einen einzigen, relativ scharf lokalisierten Ring genau bei:
  $ r_"max" = n^2 a_0 $
  Maximiert man zudem die Ausrichtung durch $|m| = l$ ($Y_l^(plus.minus l) prop sin^l theta$), konzentriert sich die gesamte Wellenfunktion eng um die Äquatorebene ($theta = pi/2$). Gleichzeitig stimmt der Drehimpulsbetrag im Limes $n >> 1$ mit Bohr überein:
  $ |arrow(L)| = planck sqrt(l(l + 1)) = planck sqrt((n - 1) n) approx n planck $
  Zirkulare Rydberg-Zustände verhalten sich damit räumlich nahezu wie Bohrsche Kreisbahnen!

+ *Korrespondenz der Strahlungsfrequenzen:*
  Nach der klassischen Elektrodynamik strahlt ein auf der $n$-ten Bahn umlaufendes Elektron Licht mit seiner Umlauffrequenz $nu_"kl" = v / (2 pi r_n) = frac(m_e Z^2 e^4, 4 epsilon_0^2 n^3 h^3)$ (sowie deren Oberwellen) ab.
  Quantenmechanisch gilt für einen Übergang zwischen benachbarten Niveaus $n_k = n + Delta n$ und $n_i = n$ (mit $n >> Delta n$):
  $ nu_"QM" = frac(E_(n + Delta n) - E_n, h) = frac(m_e Z^2 e^4, 8 epsilon_0^2 h^3) (frac(1, n^2) - frac(1, (n + Delta n)^2)) approx frac(m_e Z^2 e^4, 4 epsilon_0^2 n^3 h^3) Delta n = Delta n dot nu_"kl" $
  Für $Delta n = 1$ geht die quantenmechanische Übergangsfrequenz exakt in die klassische Umlauffrequenz über, und für $Delta n = 2, 3, dots$ ergeben sich die klassischen harmonischen Oberschwingungen.

#simulation("09_wasserstoff_orbitale.html", "Wasserstoff-Orbitale, Radialdichte & Drehimpuls-Kegel")[
  Erkunde die exakten Eigenfunktionen $psi_(n, l, m) (r, theta, phi.alt)$ bis $n = 15$ im Einzel- oder $x z + x y$-Dual-Schnitt: 2D-Wahrscheinlichkeits- und Phasenschnitt mit einblendbarem Bohr-Kreis $r_n = n^2 a_0$, radiale Dichte $P_(n l) (r)$ inklusive $V_"eff" (r)$ sowie interaktiv drehbares 3D-Vektorkegel-Modell (inkl. Blatt-10- und Bohr-Ring-Presets).
]

#uebung(title: "Bezug zu Blatt 10 (Aufgabe 10.3) & Bartelmann: Bohrsches Atommodell, Einheiten & QM-Korrespondenz")[
  - *Bohrsches Modell und Einheitensystem (Bartelmann, Kap. 1.4):* Das Bohrsche Modell postuliert stationäre, strahlungsfreie Zustände, die Frequenzbedingung $h nu = E_m - E_n$ sowie die Wirkungs- bzw. Drehimpulsquantelung $integral.cont p thin d q = n h arrow.r L = mu v_n r_n = n planck$ (äquivalent zu einer stehenden De-Broglie-Materiewelle entlang des Bahnumfangs, $2 pi r_n = n lambda_n$). Zusammen mit dem Kräftegleichgewicht folgen $r_n = (n^2 a'_B) \/ Z$, $v_n = (Z alpha c) \/ n$ (für Wasserstoff $v_n \/ c approx 7.3 dot 10^(-3) \/ n$) und $E_n = -frac(mu e^4, 8 epsilon_0^2 h^2) frac(Z^2, n^2) = -frac(1, 2) (frac(Z alpha, n))^2 m_e c^2$.
    *Hinweis zum Einheitensystem:* Die Herleitung im Bartelmann-Kapitel verwendet cgs-Einheiten ($F_c = Z e^2 \/ r^2$, $V(r) = -Z e^2 \/ r$), während im SI-System im Coulomb-Potential und in der Coulomb-Kraft stets der zusätzliche Faktor $1 \/ (4 pi epsilon_0)$ auftritt.

  - *Vergleich mit der vollen QM-Lösung (`Wasserstoff_Phue.py`):* Für eine feste Hauptquantenzahl $n$ kommen zirkulare Zustände mit maximalem Drehimpuls $l = n - 1$ und $|m| = l$ (z. B. $n = 7, l = 6$ oder $n = 42, l = 41$) der Bohrschen Kreisbahn vom Radius $r_"Bohr" = n^2 a'_B \/ Z$ am nächsten: Im $x y$-Schnitt konzentriert sich die Dichte eng um den äquatorialen Ring bei $r = r_"Bohr"$. Qualitativ bleibt das Elektron jedoch stets durch eine ausgedehnte Wahrscheinlichkeitsdichte $|Psi_(n l m)|^2$ statt durch eine scharfe klassische Trajektorie beschrieben. Für kleinere Drehimpulse $l < n - 1$ (bei $m = l$) treten zusätzlich $n - l - 1$ radiale Knoten und innere Schalenstrukturen auf (bei $|m| < l$, z. B. $l = 6, m = 4$, spaltet sich die Dichte zudem in polare Keulen abseits der Äquatorebene auf).

  - *Korrespondenzprinzip für Umlauf- und Rephasierungszeit (Aufgabe 10.3d):* Die klassische Umlaufdauer auf der $n$-ten Bohrschen Bahn beträgt
    $ t_n = frac(2 pi r_n, v_n) = frac(32 pi^3 epsilon_0^2 planck^3, mu Z^2 e^4) thin n^3. $
    Für eine quantenmechanische Superposition zweier benachbarter Energiezustände $ket(n)$ und #box[$ket(n + 1)$] gilt im Limes großer $n$ wegen $frac(1, n^2) - frac(1, (n+1)^2) = frac(2 n + 1, n^2 (n+1)^2) approx frac(2, n^3)$ für die Rephasierungszeit:
    $ t_"QM" = frac(2 pi planck, Delta E_n) arrow.r frac(32 pi^3 epsilon_0^2 planck^3, mu Z^2 e^4) thin n^3 = t_n. $
    Klassische Umlauffrequenz und quantenmechanische Übergangsfrequenz stimmen für große $n$ somit exakt überein.
]
