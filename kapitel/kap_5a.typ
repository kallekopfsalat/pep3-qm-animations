#import "../template.typ": *

== Wasserstoffatom und ausgestrahltes Licht

#intuition[
  Mit dem Wasserstoffatom wenden wir die Werkzeuge der dreidimensionalen Quantenmechanik erstmals auf ein reales atomares System an. Das übergeordnete Ziel dieses Kapitels besteht darin, die diskreten Spektrallinien einer Wasserstoffgasentladung aus den ersten Prinzipien der Schrödingergleichung zu verstehen.

  Dabei treten zwei wesentliche Neuerungen gegenüber unseren bisherigen eindimensionalen Modellen auf:
  1. *Zweikörper- und Relativdynamik:* Neben der bekannten freien Schwerpunktbewegung des gesamten Atoms müssen wir die interne Relativbewegung zwischen dem positiv geladenen Kern und dem negativ geladenen Elektron im $1 / r$-Coulomb-Potential lösen.
  2. *Optische Übergänge als Superpositionsdynamik:* Ein isolierter Energieeigenzustand ist stationär und besitzt eine zeitunabhängige Ladungsverteilung. Erst die kohärente Superposition zweier Energieeigenzustände führt zu einer oszillierenden Ladungsdichte, die als quantenmechanischer Dipol elektromagnetische Strahlung (Photonen) mit der Übergangsfrequenz $h nu = E_k - E_i$ emittiert oder absorbiert.
]

=== Ausgestrahltes Licht einer Wasserstoffgasentladung
Regt man verdünntes Wasserstoffgas in einer Gasentladungsröhre durch Elektronenstoß zur Dissoziation und anschließenden Lichtemission an, beobachtet man hinter einem Prismen- oder Gitterspektrographen kein kontinuierliches Spektrum, sondern ein scharfes *Linienspektrum* mit charakteristischen diskreten Wellenlängen (Demtröder Kap. 3.4.1 & 5.3).

Bereits 1885 entdeckte Johann Jakob Balmer für den sichtbaren Spektralbereich eine empirische Gesetzmäßigkeit für die Wellenzahlen $tilde(nu) = 1 / lambda$ der Emissionslinien ($H_alpha$ rot bei $656.3 thin "nm"$, $H_beta$ türkis bei $486.1 thin "nm"$, $H_gamma$ blau bei $434.0 thin "nm"$, $H_delta$ violett bei $410.2 thin "nm"$). Später wurden weitere Serien im Ultravioletten und Infraroten gefunden, die sich allesamt in einer universellen Formel vereinen lassen:

#definition(title: "Rydberg-Formel und Spektralserien des Wasserstoffs")[
  Die Wellenzahlen $tilde(nu) = 1 / lambda$ aller Emissions- und Absorptionslinien des Wasserstoffatoms gehorchen der Rydberg-Formel:
  $ tilde(nu) = frac(1, lambda) = R_y (frac(1, n_1^2) - frac(1, n_2^2)) wide "mit" wide n_1 < n_2 in {1, 2, 3, dots} $
  Dabei beträgt die empirische Rydberg-Konstante des Wasserstoffs $R_y = 109 thin 677.6 thin "cm"^(-1)$ (bzw. $R_oo = 109 thin 737.3 thin "cm"^(-1)$ für unendlich schwere Kerne).

  Je nach unterem Endzustand $n_1$ unterscheidet man die historischen Spektralserien:
  - *Lyman-Serie ($n_1 = 1$, $n_2 >= 2$):* Vakuum-Ultraviolett ($lambda < 122 thin "nm"$); tritt sowohl in Emission als auch in Absorption aus dem Grundzustand auf.
  - *Balmer-Serie ($n_1 = 2$, $n_2 >= 3$):* Sichtbarer Spektralbereich ($H_alpha, H_beta, H_gamma, dots$) bis ins nahe UV.
  - *Paschen-Serie ($n_1 = 3$, $n_2 >= 4$):* Nahes Infrarot.
  - *Brackett-Serie ($n_1 = 4$) & Pfund-Serie ($n_1 = 5$):* Mittleres bis fernes Infrarot.
]

=== Optische Übergänge und Zielsetzung
Die experimentelle Beobachtung diskreter Spektrallinien beweist unmittelbar, dass gebundene Elektronen im Atom nur diskrete Energiewerte $E_n$ annehmen können. Geht ein angeregtes Atom vom Zustand $E_(n_2)$ in einen tieferen Zustand $E_(n_1)$ über, wird ein Photon der Energie
$ h nu = planck omega = E_(n_2) - E_(n_1) $
emittiert. Um nicht nur die Übergangsenergien, sondern auch die Polarisation der emittierten Strahlung (z. B. im Magnetfeld beim *Zeeman-Effekt*, überprüft am Cadmium-Experiment) zu erklären, muss zusätzlich der *quantenmechanische Drehimpuls* eingeführt und die vollständige räumliche Wellenfunktion bestimmt werden.

#uebung(title: "Bezug zu Blatt 09 (Aufgabe 9.1): Gitterspektrometer & Balmer-Serie")[
  - *Spektrale Auflösung eines Gitterspektrometers:* Ein beleuchtetes Beugungsgitter mit Gitterkonstante $g$ lenkt Wellenlängen gemäß $g sin alpha_k = k lambda$ auf einen Ausgangsspalt bzw. eine CCD-Kamera. Nach dem Rayleigh-Kriterium (Maximum von $lambda_2$ fällt ins erste Minimum von $lambda_1$ bei $g sin beta_k = (k + 1\/N) lambda_1$) ist das fundamentale Auflösungsvermögen durch die Zahl $N$ der ausgeleuchteten Gitterlinien und die Beugungsordnung $k$ begrenzt:
    $ A = lambda / (Delta lambda) = k N. $
  - *Bestimmung der Rydberg-Konstanten:* Die vier sichtbaren Balmer-Linien ($n_2 = 2$, $n_1 in {6, 5, 4, 3}$) bei $lambda_1 = 410.289 thin "nm"$, $lambda_2 = 434.169 thin "nm"$, $lambda_3 = 486.271 thin "nm"$ und $lambda_4 = 656.460 thin "nm"$ entsprechen über $E_nu = (2 pi planck c) \/ lambda$ Photonenenergien von $3.02 thin "eV"$, $2.86 thin "eV"$, $2.55 thin "eV"$ und $1.89 thin "eV"$. Trägt man $E_nu = abs(E_(n_1) - E_2)$ gegen $1\/n_1^2$ auf, liefert die Steigung direkt die Rydberg-Energie $R_y approx 13.6 thin "eV"$.
]

=== Das Wasserstoffatom als Realsystem

#intuition[
  Auf den ersten Blick erscheint das Wasserstoffatom als simples Zweikörperproblem aus einem positiv geladenen Proton und einem negativ geladenen Elektron. Eine hochauflösende spektroskopische Analyse zeigt jedoch, dass das reale Wasserstoffatom deutlich reicher strukturiert ist als das reine elektrostatische Coulomb-Modell.
]

Systematisiert man die verschiedenen physikalischen Wechselwirkungen und Energieskalen im realen Wasserstoffatom, ergibt sich eine klare Hierarchie:

+ *Elektrostatische Coulomb-Anziehung (Grundmodell):*
  Proton ($+e$) und Elektron ($-e$) wechselwirken über das attraktive $1/r$-Potential:
  $ V(arrow(r)) = - frac(e^2, 4 pi epsilon_0 |arrow(r)|) $
  Dies liefert die Bindungsenergie des Grundzustands von $E_g approx 13.6 thin "eV"$ (bzw. $E_1 = -13.6 thin "eV"$).

+ *Elektronenspin und Feinstruktur:*
  Das Elektron ist kein spinloses Punktteilchen, sondern trägt einen intrinsischen Spin (was zwingend aus der relativistischen Quantenmechanik, der Dirac-Gleichung, folgt). Mit diesem Spin ist ein magnetisches Moment $arrow(mu)_e$ verknüpft. Durch die Kopplung von $arrow(mu)_e$ an das interne Magnetfeld $arrow(B)$, das durch die Bahnbewegung relativ zum Kern entsteht, tritt eine zusätzliche Wechselwirkungsenergie $E_"FS" = - arrow(mu)_e dot arrow(B)$ auf (*Feinstruktur*, Größenordnung $Delta E approx 10^(-4) thin "eV"$).

+ *Struktur des Protons und Hyperfeinstruktur:*
  Das Proton selbst ist kein Elementarteilchen, sondern ein zusammengesetztes Teilchen aus spinbehafteten Quarks und Gluonen. Es besitzt daher ebenfalls einen Gesamtspin und ein (wenn auch etwa 2000-fach kleineres) magnetisches Kernmoment $arrow(mu)_p$. Die magnetische Dipol-Dipol-Wechselwirkung $prop arrow(mu)_p dot arrow(mu)_e$ spaltet die Niveaus weiter auf (*Hyperfeinstruktur*, Größenordnung $Delta E approx 10^(-6) thin "eV"$).

+ *Quantenvakuum-Fluktuationen (Vielteilchenproblem):*
  In der Quantenelektrodynamik (QED) ist das Vakuum nicht leer, sondern von virtuellen Elektron-Positron-Paaren und virtuellen Photonen erfüllt. Diese Wechselwirkung führt zu einer winzigen Zitterbewegung des Elektrons und damit zu einer Verschiebung der $s$-Zustände gegenüber den $p$-Zuständen (*Lamb-Shift*, Größenordnung $Delta E approx 10^(-6) thin "eV"$).

*Vorgehensweise für das einfache Modell:*
Zunächst vernachlässigen wir die interne Struktur von Proton und Elektron sowie Spin- und QED-Effekte vollständig. Wir reduzieren das Zweikörperproblem exakt wie in der klassischen Mechanik auf eine freie *Schwerpunktsbewegung* und eine effektive Einteilchen-*Relativbewegung* mit der reduzierten Masse $mu = m_"red"$. Dabei stellt sich unmittelbar die Frage nach der Atomstabilität: Warum stürzt das Elektron im $1/r$-Potential nicht in den Kern? Wie schon beim Kastenpotential und beim harmonischen Oszillator verhindert die *Heisenbergsche Unschärferelation* den Kollaps, da eine stärkere Lokalisierung am Kern zu einer quadratisch anwachsenden minimalen kinetischen Energie führt, während die Wellenfunktion nach außen exponentiell abfällt.

#line(length: 100%, stroke: 0.5pt + luma(180))

== Wasserstoff – ein einfaches Modell

=== Das Zweikörperproblem: Schwerpunkt- und Relativkoordinaten
Wir betrachten das System aus Elektron (Masse $m_e$, Ort $arrow(r)_1$, Ladung $-e$) und Atomkern (Masse $m_K$, Ort $arrow(r)_2$, Ladung $+Z e$; für Wasserstoff gilt $Z = 1$, $m_K = m_p approx 1 thin "AMU"$).

Der vollständige Zweikörper-Hamilton-Operator lautet:
$ op(H) = op(E)_"kin" + op(E)_"pot" = frac(op(arrow(p))_2^2, 2 m_K) + frac(op(arrow(p))_1^2, 2 m_e) - frac(Z e^2, 4 pi epsilon_0 |arrow(r)_1 - arrow(r)_2|) $
In Ortsdarstellung ergibt dies die sechsdimensionale stationäre Schrödingergleichung für $Psi(arrow(r)_1, arrow(r)_2)$:
$ [ - frac(planck^2, 2 m_K) Delta_2 - frac(planck^2, 2 m_e) Delta_1 - frac(Z e^2, 4 pi epsilon_0 |arrow(r)_1 - arrow(r)_2|) ] Psi(arrow(r)_1, arrow(r)_2) = E_"ges" Psi(arrow(r)_1, arrow(r)_2) $
Dabei stehen $Delta_1 = partial^2 \/ partial x_1^2 + partial^2 \/ partial y_1^2 + partial^2 \/ partial z_1^2$ und $Delta_2 = partial^2 \/ partial x_2^2 + partial^2 \/ partial y_2^2 + partial^2 \/ partial z_2^2$ für die beiden getrennten dreidimensionalen Laplace-Operatoren bezüglich der Ortskoordinaten des *ersten Teilchens* (Elektron, $arrow(r)_1$) bzw. des *zweiten Teilchens* (Atomkern, $arrow(r)_2$). Sie beschreiben zusammen die kinetische Energie beider Teilchen, während das anziehende Coulomb-Potential ausschließlich von ihrem relativen Abstand $|arrow(r)_1 - arrow(r)_2|$ abhängt.

*Ziel der Koordinatentransformation:*
Weil das Potential die Einzelkoordinaten $arrow(r)_1$ und $arrow(r)_2$ über die Differenz $arrow(r)_1 - arrow(r)_2$ miteinander koppelt, lässt sich die Gleichung in den ursprünglichen Variablen nicht direkt lösen. Wir zerlegen die Dynamik daher in die freie *Schwerpunktsbewegung* des gesamten Atoms (Gesamtmasse $M$) und die interne *Relativbewegung* (mit der reduzierten Masse $mu$). Die folgende Kettenregel-Rechnung übersetzt lediglich die Ableitungen nach $arrow(r)_1$ und $arrow(r)_2$ in Ableitungen nach den neuen Koordinaten $arrow(r)_S$ und $arrow(r)$ – mit dem entscheidenden Gewinn, dass sich die störenden gemischten Ableitungen $partial^2 \/ (partial x_S partial x)$ beim Aufsummieren der kinetischen Energien exakt wegheben. Dadurch reduziert sich die interne Atomphysik exakt auf ein effektives Einteilchenproblem der Masse $mu$ im Coulomb-Potential $V(r)$.

#herleitung(title: "Separation in Schwerpunkts- und Relativbewegung")[
  Wir führen die *Schwerpunktskoordinate* $arrow(r)_S = vec(x_S, y_S, z_S)$ mit der Gesamtmasse $M = m_K + m_e$ sowie den *Relativvektor* $arrow(r) = vec(x, y, z)$ ein:
  $ arrow(r)_S = frac(m_K arrow(r)_2 + m_e arrow(r)_1, m_K + m_e), wide arrow(r) = arrow(r)_1 - arrow(r)_2 $

  + *Transformation der partiellen Ableitungen (Kettenregel):*
    Für die $x$-Komponenten gilt $frac(partial x_S, partial x_1) = frac(m_e, M)$ und $frac(partial x, partial x_1) = +1$:
    $ frac(partial, partial x_1) Psi(x_S, x) = (frac(m_e, M) frac(partial, partial x_S) + frac(partial, partial x)) Psi(x_S, x) $
    $ frac(partial^2, partial x_1^2) Psi = (frac(m_e^2, M^2) frac(partial^2, partial x_S^2) + frac(2 m_e, M) frac(partial^2, partial x_S partial x) + frac(partial^2, partial x^2)) Psi $
    Analog gilt für den Kern ($frac(partial x_S, partial x_2) = frac(m_K, M)$, $frac(partial x, partial x_2) = -1$):
    $ frac(partial^2, partial x_2^2) Psi = (frac(m_K^2, M^2) frac(partial^2, partial x_S^2) - frac(2 m_K, M) frac(partial^2, partial x_S partial x) + frac(partial^2, partial x^2)) Psi $

  + *Kombination der kinetischen Terme (analog für $y, z$):*
    Multiplizieren wir mit $-frac(planck^2, 2 m_e)$ bzw. $-frac(planck^2, 2 m_K)$ und addieren beide Terme, heben sich die gemischten Ableitungen $frac(partial^2, partial x_S partial x)$ exakt weg:
    $ frac(1, m_e) frac(2 m_e, M) - frac(1, m_K) frac(2 m_K, M) = 0 $
    Die Vorfaktoren der reinen Schwerpunkts- und Relativterme fassen sich zusammen zu:
    $ frac(m_e, M^2) + frac(m_K, M^2) = frac(m_e + m_K, M^2) = frac(1, M), wide frac(1, m_e) + frac(1, m_K) = frac(m_K + m_e, m_K m_e) = frac(1, mu) $
    mit der *reduzierten Masse*:
    $ mu = frac(m_K m_e, m_K + m_e) approx 0.999456 thin m_e wide ("für" ""^1"H") $

  + *Separierte Schrödingergleichung:*
    $ - frac(planck^2, 2 M) Delta_S Psi(arrow(r)_S, arrow(r)) + { - frac(planck^2, 2 mu) Delta_r - frac(Z e^2, 4 pi epsilon_0 |arrow(r)|) } Psi(arrow(r)_S, arrow(r)) = E_"ges" Psi(arrow(r)_S, arrow(r)) $
]

Mit dem Produktansatz $Psi(arrow(r)_S, arrow(r)) = Psi_S (arrow(r)_S) dot psi(arrow(r))$ und $E_"ges" = E_S + E$ zerfällt das Problem in zwei vollständig entkoppelte Gleichungen:
+ *Schwerpunktsgleichung (freies Atom):*
  $ - frac(planck^2, 2 M) Delta_S Psi_S (arrow(r)_S) = E_S Psi_S (arrow(r)_S) $
  Ihre Lösung ist eine ebene De-Broglie-Welle $Psi_S (arrow(r)_S) = A e^(i arrow(K) dot arrow(r)_S)$ für das gesamte Atom mit der De-Broglie-Wellenlänge $lambda_S = frac(h, sqrt(2 M E_S))$.
+ *Relativgleichung (Elektron im Coulomb-Potential):*
  $ [ - frac(planck^2, 2 mu) Delta_r - frac(Z e^2, 4 pi epsilon_0 r) ] psi(arrow(r)) = E psi(arrow(r)) $

=== 3D-Schrödingergleichung in Kugelkoordinaten und Separation
Da das Coulomb-Potential $V(r) = - frac(Z e^2, 4 pi epsilon_0 r)$ streng kugelsymmetrisch ist (es hängt nur vom Abstand $r = |arrow(r)|$ ab), führen wir Kugelkoordinaten $(r, theta, phi.alt)$ ein:
$ x = r sin theta cos phi.alt, wide y = r sin theta sin phi.alt, wide z = r cos theta $

#diagram(caption: [Kugelkoordinaten $(r, theta, phi.alt)$ zur Beschreibung der Relativkoordinate $arrow(r)$ und Projektion in die $x y$-Ebene.], {
  import draw: *
  // Koordinatenachsen (3D-Projektion)
  line((0, 0), (0, 3.6), stroke: 1pt + black, mark: (end: ">"))
  content((-0.2, 3.6), text(size: 8.5pt)[$z$], anchor: "east", padding: 2pt, fill: white)
  line((0, 0), (3.8, 0), stroke: 1pt + black, mark: (end: ">"))
  content((3.9, 0), text(size: 8.5pt)[$y$], anchor: "west", padding: 2pt, fill: white)
  line((0, 0), (-2.0, -1.6), stroke: 1pt + black, mark: (end: ">"))
  content((-2.1, -1.7), text(size: 8.5pt)[$x$], anchor: "north-east", padding: 2pt, fill: white)

  // Ortsvektor r zum Punkt P(2.2, 2.6)
  line((0, 0), (2.2, 2.6), stroke: 1.6pt + rgb("1c499c"), mark: (end: ">"))
  circle((2.2, 2.6), radius: 0.06, fill: rgb("1c499c"))
  content((1.1, 1.5), text(size: 8.5pt)[$arrow(r)$], anchor: "south-east", padding: 2pt, fill: white)

  // Projektion in die xy-Ebene (2.2, -0.7)
  line((2.2, 2.6), (2.2, -0.7), stroke: (thickness: 0.8pt, dash: "dashed", paint: luma(120)))
  line((0, 0), (2.2, -0.7), stroke: (thickness: 0.8pt, dash: "dashed", paint: luma(120)))
  circle((2.2, -0.7), radius: 0.04, fill: luma(100))
  content((2.3, -0.7), text(size: 8pt)[$r sin theta$], anchor: "west", padding: 2pt, fill: white)

  // Winkel theta (zwischen z-Achse und r)
  arc((0, 1.0), start: 90deg, stop: 50deg, radius: 1.0, stroke: 1pt + rgb("c92a2a"))
  content((0.4, 1.15), text(size: 8.5pt)[$theta$], anchor: "south", padding: 2pt, fill: white)

  // Winkel phi.alt (zwischen x-Achse und Projektion)
  arc((-0.78, -0.62), start: -141deg, stop: -18deg, radius: 1.0, stroke: 1pt + rgb("2b8a3e"))
  content((0.1, -1.1), text(size: 8.5pt)[$phi.alt$], anchor: "north", padding: 2pt, fill: white)
})

In Kugelkoordinaten zerfällt der Operator der kinetischen Energie exakt in einen reinen Radialteil und einen reinen Winkelteil:
$ - frac(planck^2, 2 mu) Delta_r = - frac(planck^2, 2 mu) frac(1, r^2) frac(partial, partial r) (r^2 frac(partial, partial r)) - frac(planck^2, 2 mu r^2) { frac(1, sin theta) frac(partial, partial theta) (sin theta frac(partial, partial theta)) + frac(1, sin^2 theta) frac(partial^2, partial phi.alt^2) } $
Der Ausdruck in geschweiften Klammern entspricht genau dem Quadrat des quantenmechanischen Bahndrehimpulsoperators $op(arrow(L))^2 / planck^2$:
$ op(arrow(L))^2 Y_(l m) (theta, phi.alt) = planck^2 l(l + 1) Y_(l m) (theta, phi.alt), wide op(L)_z Y_(l m) (theta, phi.alt) = planck m Y_(l m) (theta, phi.alt) $

#definition(title: "Separationsansatz, Quantenzahlen und Energieeigenwerte")[
  Mit dem Produktansatz $psi_(n l m) (r, theta, phi.alt) = R_(n l) (r) dot Y_(l m) (theta, phi.alt)$ lautet die Gesamtwellenfunktion des Wasserstoffatoms:
  $ psi_(n, l, m) (r, theta, phi.alt) = R_(n, l) (r) dot P_l^m (cos theta) dot e^(i m phi.alt) dot N_(l m) $
  wobei $P_l^m$ die assoziierten Legendre-Polynome und $N_(l m)$ der Normierungsfaktor der Kugelflächenfunktionen sind.

  Die gebundenen Zustände ($E < 0$) werden eindeutig durch drei ganzzahlige *Quantenzahlen* charakterisiert:
  - *Hauptquantenzahl:* $n = 1, 2, 3, dots$
  - *Drehimpulsquantenzahl (für gegebenes $n$):* $l = 0, 1, 2, dots, n - 1$ (spektroskopisch: $s, p, d, f, dots$)
  - *Magnetische Quantenzahl (für gegebenes $l$):* $m = -l, -l + 1, dots, l - 1, l$

  Die zugehörigen *Energieeigenwerte* hängen im reinen Coulomb-Potential ausschließlich von $n$ ab ($n^2$-fache Entartung pro Niveau ohne Spin):
  $ E_n = - frac(mu e^4, 8 h^2 epsilon_0^2) dot frac(Z^2, n^2) = - R_y^* dot frac(Z^2, n^2) wide "mit" wide R_y^* approx 13.6 thin "eV" $
]

#intuition[
  *Warum 3D-Kugelkoordinaten, woher kommt $op(arrow(L))^2$, und wie sieht das räumlich aus?*
  - *3D und Kugelkoordinaten $(r, theta, phi.alt)$:* Da sich das Elektron im dreidimensionalen Raum um den Kern bewegt, hängt die stationäre Wellenfunktion von drei Raumkoordinaten ab. Weil das Coulomb-Potential $V(r)$ nur vom Kernabstand $r$ abhängt, passen Kugelkoordinaten perfekt zur Symmetrie: $r$ gibt die Entfernung zum Kern an, die Winkel $(theta, phi.alt)$ beschreiben die Raumrichtung.
  - *Herkunft von $op(arrow(L))^2$:* Der Bahndrehimpulsoperator wird hier nicht künstlich von außen hinzugefügt, sondern steckt bereits im dreidimensionalen Laplace-Operator $Delta_r$: Zerlegt man die räumlichen zweiten Ableitungen in Kugelkoordinaten, entsprechen die Winkelableitungen exakt der Rotationsenergie $op(arrow(L))^2 \/ (2 mu r^2)$ zusätzlich zur rein radialen Bewegung.
  - *Rolle von $R_(n l) (r)$ und $Y_(l m) (theta, phi.alt)$:* Durch den Produktansatz übernimmt $R_(n l) (r)$ den rein radialen Verlauf samt kugelsymmetrischen Knotenschalen, während die Kugelflächenfunktionen $Y_(l m) (theta, phi.alt)$ die dreidimensionale Winkelform und Ausrichtung festlegen (ganz ähnlich zu stehenden Schwingungsmoden einer Kugeloberfläche).
  - *Keine auslaufende Kugelwelle, sondern 3D-stehende Welle:* Für gebundene Zustände ($E < 0$) läuft *keine* Welle nach außen ins Unendliche davon. Vielmehr bildet sich eine räumliche *stehende Materiewelle* – messbar als dreidimensionale Punktwolke („Klick-Darstellung“ wiederholter Ortsmessungen), z. B. eine dichte Kugel bei $1s$, eine Kugel mit innerem Kern und radialer Knotenschale bei $2s$ sowie zwei Keulen ober- und unterhalb der Knotenebene bei $2p_z$ (siehe Abbildung).
]

#figure(
  block(
    width: 100%,
    inset: 8pt,
    stroke: 0.5pt + col-rule,
    radius: 5pt,
    fill: luma(252),
    image("img/orbitale_3d_klickwolken.png", width: 100%),
  ),
  caption: [Dreidimensionale Aufenthaltswahrscheinlichkeit $|psi_(n l m) (r, theta, phi.alt)|^2$ als „Klick-Wolke“ für $1s$ (links), $2s$ (Mitte, vorderer Quadrant ausgeschnitten, sodass innerer Kern und radiale Knotenschale bei $r = 2 thin a_0$ sichtbar werden) sowie $2p_z$ (rechts, zwei Keulen ober- und unterhalb der äquatorialen Knotenebene $z = 0$). Während hier die vollständige 3D-Dichte inklusive Radialstruktur dargestellt ist, zeigen die späteren Polardiagramme in Abschnitt 5.3.3 ausschließlich die 2D-Winkelverteilung $|Y_l^m (theta, phi.alt)|^2$.],
)

*Vergleich der Energiespektren:*
- *Kastenpotential:* $E_n prop n^2$ (Abstände wachsen linear mit $n$).
- *Harmonischer Oszillator:* $E_n prop (n + 1/2)$ (äquidistante Niveaus).
- *Coulomb-Potential ($1/r$):* $E_n prop - 1 / n^2$ (negative Bindungsenergien, die sich gegen die Ionisationsgrenze $E = 0$ für $n -> oo$ unendlich dicht zusammenziehen).

#callout("Anschauliche Bedeutung der Quantenzahlen (n, l, m) und Zustandsübergänge", rgb("#2b6cb0"))[
  - *Bedeutung von $(n, l, m)$:* Die Hauptquantenzahl $n >= 1$ bestimmt die *Energieschale und typische Ausdehnung* des Orbitals. Die Drehimpulsquantenzahl $l in {0, 1, dots, n - 1}$ ($s, p, d, f, dots$) legt den *Betrag des Bahndrehimpulses* und die *Grundform* der Wolke fest (kugelförmig für $s$, hantelförmig für $p$ usw.). Die magnetische Quantenzahl $m in {-l, dots, +l}$ bestimmt schließlich die *räumliche Ausrichtung* bzw. $z$-Projektion $L_z = m planck$.
  - *Warum existiert kein Zustand $ket(1\, 1\, 0)$?* Weil die Rand- und Normierungsbedingungen zwingend $l <= n - 1$ fordern, ist für $n = 1$ ausschließlich $l = 0$ (und damit $m = 0$) erlaubt – in der innersten Schale gibt es nur den $1s$-Zustand $ket(1\, 0\, 0)$. Der erste $p$-Zustand ($l = 1$) tritt erst ab $n = 2$ auf, also als $ket(2\, 1\, 0)$ ($2p_z$).
  - *Wie wechselt ein Elektron zwischen Zuständen?* Im Experiment regt man Übergänge gezielt durch das Einstrahlen von Photonen passender Energie $h nu = |E_k - E_i|$ (oder durch Teilchenstöße) an; entsprechend fällt das Atom spontan oder stimuliert unter Emission eines Photons in einen tieferen Zustand zurück. Da jedes Photon selbst einen Drehimpuls von $1 thin planck$ trägt, gelten aus Drehimpulserhaltung für elektrische Dipolübergänge die strengen *Auswahlregeln* $Delta l = plus.minus 1$ und $Delta m in {0, plus.minus 1}$ (je nach Polarisation des Lichts, näher ausgeführt in Abschnitt 5.6).
]

#uebung(title: "Bezug zu Blatt 09 (Aufgabe 9.2): Exotische Atome & reduzierte Masse")[
  Da im Zweikörperproblem sowohl der verallgemeinerte Bohr-Radius $a'_B = (4 pi epsilon_0 planck^2) \/ (mu e^2) prop 1\/mu$ als auch die Bindungsenergien $E_n prop mu$ direkt von der reduzierten Masse $mu = (m_1 m_2)\/(m_1 + m_2)$ abhängen, skalieren Atomgröße, Ionisationsenergie und Spektrallinien extrem stark mit der Teilchenmasse:
  - *Myonischer Wasserstoff ($p^+ mu^-$):* Aus der verschobenen Lyman-$alpha$-Linie ($lambda_M = 0.65 thin "nm"$ statt $lambda_H approx 122 thin "nm"$) folgt $mu_M = mu_H (lambda_H \/ lambda_M) approx 187 thin m_e$ und damit eine Myonmasse von $m_mu approx 208 thin m_e$. Das Atom ist mit $a'_(B,M) approx 0.3 thin "pm"$ fast 200-mal kleiner als gewöhnlicher Wasserstoff ($a'_B approx 53 thin "pm"$) und besitzt eine Ionisationsenergie von $E_("ion",M) approx 2.5 thin "keV"$.
  - *Positronium ($e^+ e^-$):* Mit $mu_P = m_e \/ 2$ verdoppelt sich der typische Abstand auf $a'_(B,P) approx 0.1 thin "nm"$, während sich die Ionisationsenergie auf $E_("ion",P) approx 6.8 thin "eV"$ halbiert und die Lyman-$alpha$-Wellenlänge auf $lambda_P approx 243 thin "nm"$ verdoppelt.
  - *Vergleich zum Isotopeneffekt (H vs. D):* Die relative Verschiebung zwischen Wasserstoff und Deuterium beträgt lediglich $lambda_D \/ lambda_H - 1 = mu_H \/ mu_D - 1 approx -3 dot 10^(-4)$ und ist damit um Größenordnungen kleiner als bei exotischen Atomen.
]

=== Die radiale Wellenfunktion und das Effektivpotential
Setzen wir den Separationsansatz $psi(r, theta, phi.alt) = R(r) Y_(l m) (theta, phi.alt)$ in die 3D-Schrödingergleichung ein, erhalten wir für den Radialanteil $R(r)$ die gewöhnliche Differentialgleichung:
$ - frac(planck^2, 2 mu) frac(1, r^2) frac(d, d r) (r^2 frac(d R, d r)) + [ V(r) + frac(planck^2 l(l + 1), 2 mu r^2) ] R(r) = E R(r) $

*Warum vereinfacht $u(r) = r R(r)$ trotz zweiter Ableitung?*
Auf den ersten Blick wirkt der kompakte Ausdruck mit $R(r)$ harmlos. Schreibt man ihn jedoch mittels Produktregel aus,
$ frac(1, r^2) frac(d, d r) (r^2 frac(d R, d r)) = frac(d^2 R, d r^2) + frac(2, r) frac(d R, d r), $
erkennt man einen störenden ersten Ableitungsterm $(2 \/ r) frac(d R, d r)$. Die Substitution $u(r) = r R(r)$ entfernt genau diese erste Ableitung vollständig und überführt die Gleichung in die gewohnte Form einer eindimensionalen Schrödingergleichung zweiter Ordnung für $u(r)$ mit effektivem Potential $V_"eff" (r)$.

#herleitung(title: [Substitution $u(r) = r R(r)$ und effektive 1D-Gleichung])[
  Um die erste Ableitung zu eliminieren, führen wir die Hilfsfunktion $u(r) = r dot R(r)$ ein (Demtröder Kap. 5.1.2):
  $ frac(d R, d r) = frac(1, r) frac(d u, d r) - frac(u, r^2) wide arrow.r wide r^2 frac(d R, d r) = r frac(d u, d r) - u $
  Nochmaliges Differenzieren liefert:
  $ frac(d, d r) (r^2 frac(d R, d r)) = frac(d u, d r) + r frac(d^2 u, d r^2) - frac(d u, d r) = r frac(d^2 u, d r^2) $
  Damit reduziert sich der radiale Differentialoperator exakt auf eine eindimensionale Schrödingergleichung für $u(r)$ auf dem Intervall $r in [0, oo)$ (mit der Randbedingung $u(0) = 0$):
  $ - frac(planck^2, 2 mu) frac(d^2 u(r), d r^2) + V_"eff" (r) u(r) = E u(r) $
]

#definition(title: "Effektives Potential und Zentrifugalbarriere")[
  Das *effektive Potential* setzt sich aus der anziehenden Coulomb-Wechselwirkung und einem abstoßenden Drehimpulsterm zusammen:
  $ V_"eff" (r) = - frac(Z e^2, 4 pi epsilon_0 r) + frac(planck^2 l(l + 1), 2 mu r^2) $
  Der Term $frac(planck^2 l(l + 1), 2 mu r^2) >= 0$ wird als *Zentrifugalbarriere* (oder Zentrifugalpotential) bezeichnet. Für $l > 0$ dominiert er bei kleinen Radien ($r -> 0$) gegenüber dem $-1/r$-Term und drängt das Elektron vom Atomkern weg.
]

#diagram(caption: [Effektives Potential $V_"eff" (r)$ für $l = 0$ (reines Coulomb-Potential) sowie $l = 1$ und $l = 2$ (mit abstoßender Zentrifugalbarriere für kleine $r$).], {
  import draw: *
  // Achsen
  line((0, 0), (6.4, 0), stroke: 1pt + black, mark: (end: ">"))
  content((6.4, -0.35), text(size: 8.5pt)[$r$], anchor: "north-east", padding: 2pt, fill: white)
  line((0, -2.8), (0, 2.5), stroke: 1pt + black, mark: (end: ">"))
  content((-0.2, 2.5), text(size: 8.5pt)[$V_"eff" (r)$], anchor: "south-east", padding: 2pt, fill: white)

  // l = 0: reines Coulomb-Potential V = -2.2 / r (rot)
  line(
    ..range(17, 121).map(i => {
      let r = i * 0.05
      (r, -2.2 / r)
    }),
    stroke: 1.6pt + rgb("c92a2a")
  )
  content((1.4, -2.2), text(size: 8.5pt)[$l = 0$ ($-1\/r$)], anchor: "west", padding: 2pt, fill: white)

  // l = 1: V = -2.2 / r + 1.6 / r^2 (blau)
  line(
    ..range(10, 121).map(i => {
      let r = i * 0.05
      (r, -2.2 / r + 1.6 / (r * r))
    }),
    stroke: 1.6pt + rgb("1c499c")
  )
  content((1.6, -0.36), text(size: 8.5pt)[$l = 1$], anchor: "center", padding: 2pt, fill: white)

  // l = 2: V = -2.2 / r + 3.6 / r^2 (grün)
  line(
    ..range(18, 121).map(i => {
      let r = i * 0.05
      (r, -2.2 / r + 3.6 / (r * r))
    }),
    stroke: 1.6pt + rgb("2b8a3e")
  )
  content((2.6, 0.4), text(size: 8.5pt)[$l = 2$], anchor: "south", padding: 2pt, fill: white)
  content((1.25, 1.95), align(center, text(size: 8pt)[Zentrifugalbarriere \ $prop l(l+1)\/r^2$]), anchor: "west", padding: 2pt, fill: white)
})

=== Analytische Lösung: Bohr-Radius und Laguerre-Polynome
Für gebundene Zustände ($E < 0$) definieren wir den *Bohrschen Radius* (mit reduzierter Masse $mu$ als $a_B'$ bezeichnet, bzw. $a_0$ für $mu -> m_e$):
$ a_B' = frac(4 pi epsilon_0 planck^2, mu e^2) approx 0.529 thin "Å" = 5.29 dot 10^(-11) thin "m" $
Die Lösung der radialen Differentialgleichung erfolgt über den asymptotischen Abspaltungsansatz $u(r) = rho^(l+1) e^(-rho/2) f(rho)$ mit dem *skalierten Radius*:
$ rho = 2 Z frac(r, n a_B') $
Damit die Wellenfunktion für $r -> oo$ normierbar bleibt, muss die Potenzreihe $f(rho)$ nach endlich vielen Gliedern abbrechen. Dies erzwingt die Hauptquantenzahl $n >= l + 1$ sowie die quantisierten Energien $E_n = - R_y^* Z^2 / n^2$. Die verbleibenden Polynome sind die *zugeordneten Laguerre-Polynome* $L_(n-l-1)^(2l+1) (rho)$.

#definition(title: [Normierte radiale Wellenfunktionen $R_(n l) (r)$])[
  $ R_(n l) (r) = sqrt( (frac(2 Z, n a_B'))^3 frac((n - l - 1)!, 2 n (n + l)!) ) e^(- frac(rho, 2)) rho^l L_(n - l - 1)^(2l + 1) (rho) $
  *Grad des Polynoms und radiale Knotenzahl:*
  Das Laguerre-Polynom $L_(n - l - 1)^(2l + 1) (rho)$ ist ein Polynom vom Grad $n - l - 1$. Damit besitzt die radiale Wellenfunktion für $r > 0$ exakt
  $ N_"rad" = n - l - 1 $
  Nullstellen (radiale Knoten).
]

*Diskussion der tiefsten Radialfunktionen:*
+ *$1s$-Zustand ($n = 1, l = 0$):*
  Hier ist $rho = (2 Z r) / a_B'$ und $L_0^1 = (-1)^1 frac(d, d x) L_1 = 1$:
  $ R_(10) (r) = 2 (frac(Z, a_B'))^(3/2) e^(- frac(Z r, a_B')) $
  Die Funktion besitzt $1 - 0 - 1 = 0$ Nullstellen und erreicht ihr Maximum direkt am Atomkern ($r = 0$).
+ *$2s$-Zustand ($n = 2, l = 0$):*
  Mit $rho = (Z r) / a_B'$ und $L_1^1 (x) = 2 - x$ folgt:
  $ R_(20) (r) = frac(1, 2 sqrt(2)) (frac(Z, a_B'))^(3/2) (2 - frac(Z r, a_B')) e^(- frac(Z r, 2 a_B')) $
  Sie besitzt $2 - 0 - 1 = 1$ radiale Nullstelle bei $r = 2 a_B' / Z$.
+ *$2p$-Zustand ($n = 2, l = 1$):*
  Mit $n - l - 1 = 2 - 1 - 1 = 0$ hat $R_(21) (r) prop r e^(- Z r / (2 a_B'))$ für $r > 0$ *keine* radiale Nullstelle; sie verschwindet lediglich bei $r = 0$ wegen der Zentrifugalbarriere ($rho^l = rho^1$).
  *Wichtiger Zusammenhang:* Obwohl $R_(21) (r)$ keine radiale Knotenfläche besitzt, hat der $2p$-Zustand exakt dieselbe Energie wie der $2s$-Zustand ($E_2$). Die fehlende radiale Nullstelle wird durch eine Nullstelle (Knotenebene) in den *Winkelkoordinaten* ($Y_(1 m) (theta, phi.alt)$) kompensiert!

=== Radiale Aufenthaltswahrscheinlichkeit und Erwartungswerte
Fragen wir nach der Wahrscheinlichkeit $d P$, das Elektron (unabhängig von den Winkeln $theta, phi.alt$) in einer dünnen Kugelschale zwischen $r$ und $r + d r$ anzutreffen, müssen wir über die gesamte Kugeloberfläche $4 pi r^2$ integrieren. Da die Kugelflächenfunktionen auf $1$ normiert sind ($integral |Y_(l m)|^2 d Omega = 1$), folgt:

#definition(title: "Radiale Wahrscheinlichkeitsdichte")[
  $ d P = P_(n l) (r) d r = |R_(n l) (r)|^2 r^2 d r $
  Der geometrische Faktor $r^2$ sorgt dafür, dass die radiale Wahrscheinlichkeitsdichte am Kernort ($r = 0$) auch für $s$-Zustände stets bei Null startet!
]

*Auswertung für die wichtigsten Zustände (Demtröder Kap. 5.1.3):*
- *Grundzustand $1s$ ($n = 1, l = 0$):*
  $ P_(10) (r) = 4 (frac(Z, a_B'))^3 r^2 e^(- frac(2 Z r, a_B')) $
  Das Maximum (wahrscheinlichster Abstand) liegt bei $r_"max" = a_B' / Z$ (genau der erste Bohrsche Radius!), während der mittlere Abstand (Erwartungswert) durch den asymmetrischen Ausläufer etwas größer ist:
  $ expval(r)_(100) = frac(3, 2) frac(a_B', Z) $
- *Vergleich $2s$ vs. $2p$ ($n = 2$):*
  - Für $2s$ ($l = 0$) zeigt $P_(20) (r)$ ein kleines inneres Maximum und bei $r = 2 a_B' / Z$ einen Knoten, gefolgt von einem äußeren Maximum. Das Elektron hält sich mit geringer Wahrscheinlichkeit auch sehr nah am Kern auf (klassisch: gestreckte Ellipsenbahn).
  - Für $2p$ ($l = 1$) liegt ein einziges breites Maximum exakt bei $r_"max" = 4 a_B' / Z$.
- *Allgemeiner Zusammenhang zum Bohrschen Atommodell:*
  Für die Zustände mit maximalem Bahndrehimpuls $l = n - 1$ (keine radialen Knoten, sogenannte *Zirkularzustände*) besitzt $P_(n, n-1) (r)$ ein einziges scharfes Maximum genau bei:
  $ r_"max" = n^2 frac(a_B', Z) $
  Dies reproduziert exakt die Radien der Bohrschen Kreisbahnen! Der allgemeine radiale Erwartungswert lautet:
  $ expval(r)_(n l m) = frac(a_B', 2 Z) [ 3 n^2 - l(l + 1) ] $
  Für $n = 2, l = 1$ ergibt dies $expval(r)_(21) = 5 a_B' / Z$, für $n = 2, l = 0$ dagegen $expval(r)_(20) = 6 a_B' / Z$.

#diagram(caption: [Radiale Wahrscheinlichkeitsdichte $r^2 |R_(n l) (r)|^2$ für $1s$, $2s$ und $2p$ als Funktion von $r \/ a_0$ (für $Z = 1$).], {
  import draw: *
  // Achsen (x-Skala: 1 Einheit auf Achse = 2 a_0, also pos_x = 0.5 * (r/a_0); y-Skala: Faktor 5.5)
  line((0, 0), (6.4, 0), stroke: 1pt + black, mark: (end: ">"))
  content((6.4, -0.35), text(size: 8.5pt)[$r \/ a_0$], anchor: "north-east", padding: 2pt, fill: white)
  line((0, 0), (0, 3.5), stroke: 1pt + black, mark: (end: ">"))
  content((-0.2, 3.5), text(size: 8.5pt)[$r^2 |R_(n l) (r)|^2$], anchor: "south-east", padding: 2pt, fill: white)

  // Achsen-Ticks für r/a_0 = 1, 2, 4, 6, 8, 10
  line((0.5, 0), (0.5, -0.1), stroke: 0.8pt + black)
  content((0.5, -0.2), text(size: 8pt)[$1$], anchor: "north", padding: 2pt, fill: white)
  line((1.0, 0), (1.0, -0.1), stroke: 0.8pt + black)
  content((1.0, -0.2), text(size: 8pt)[$2$], anchor: "north", padding: 2pt, fill: white)
  line((2.0, 0), (2.0, -0.1), stroke: 0.8pt + black)
  content((2.0, -0.2), text(size: 8pt)[$4$], anchor: "north", padding: 2pt, fill: white)
  line((3.0, 0), (3.0, -0.1), stroke: 0.8pt + black)
  content((3.0, -0.2), text(size: 8pt)[$6$], anchor: "north", padding: 2pt, fill: white)
  line((4.0, 0), (4.0, -0.1), stroke: 0.8pt + black)
  content((4.0, -0.2), text(size: 8pt)[$8$], anchor: "north", padding: 2pt, fill: white)
  line((5.0, 0), (5.0, -0.1), stroke: 0.8pt + black)
  content((5.0, -0.2), text(size: 8pt)[$10$], anchor: "north", padding: 2pt, fill: white)

  // 1s: 4 r^2 exp(-2r) * 5.5 (blau)
  line(
    ..range(0, 121).map(i => {
      let r = i * 0.1
      (r * 0.5, 5.5 * 4.0 * r * r * calc.exp(-2.0 * r))
    }),
    stroke: 1.6pt + rgb("1c499c")
  )
  content((0.7, 3.0), text(size: 8.5pt)[$1s$], anchor: "west", padding: 2pt, fill: white)

  // 2s: (1/8) r^2 (2 - r)^2 exp(-r) * 5.5 (grün)
  line(
    ..range(0, 121).map(i => {
      let r = i * 0.1
      (r * 0.5, 5.5 * 0.125 * r * r * (2.0 - r) * (2.0 - r) * calc.exp(-r))
    }),
    stroke: 1.6pt + rgb("2b8a3e")
  )
  content((3.2, 1.25), text(size: 8.5pt)[$2s$], anchor: "south", padding: 2pt, fill: white)

  // 2p: (1/24) r^4 exp(-r) * 5.5 (rot)
  line(
    ..range(0, 121).map(i => {
      let r = i * 0.1
      (r * 0.5, 5.5 * (1.0 / 24.0) * r * r * r * r * calc.exp(-r))
    }),
    stroke: 1.6pt + rgb("c92a2a")
  )
  content((2.0, 1.35), text(size: 8.5pt)[$2p$], anchor: "south", padding: 2pt, fill: white)

  // Markierung der Maxima 1s bei r=1 und 2p bei r=4
  line((0.5, 0), (0.5, 2.98), stroke: (thickness: 0.6pt, dash: "dotted", paint: rgb("1c499c")))
  line((2.0, 0), (2.0, 1.07), stroke: (thickness: 0.6pt, dash: "dotted", paint: rgb("c92a2a")))
})

#uebung(title: "Bezug zu Blatt 09 (Aufgabe 9.3): Explizite Radialwellenfunktionen & Bohr-Korrespondenz")[
  - *Explizite Darstellungen für $n = 1, 2$:* Mit der skalierten Radiuskoordinate $rho = (2 Z r) \/ (n a'_B)$ lauten die ersten normierten Radialanteile:
    $ R_(10)(r) &= 2 (Z / a'_B)^(3\/2) e^(-(Z r) \/ a'_B), \
      R_(20)(r) &= 1 / sqrt(8) (Z / a'_B)^(3\/2) (2 - (Z r) / a'_B) e^(-(Z r) \/ (2 a'_B)), \
      R_(21)(r) &= 1 / sqrt(24) (Z / a'_B)^(3\/2) (Z r) / a'_B e^(-(Z r) \/ (2 a'_B)). $
  - *Radiale Knoten:* Die radiale Wahrscheinlichkeitsdichte $P_(n l)(r) = r^2 abs(R_(n l)(r))^2$ besitzt für $r > 0$ genau $n - l - 1$ Nullstellen.
  - *Maximale Aufenthaltswahrscheinlichkeit für $l_"max" = n - 1$:* Für zirkulare Zustände mit maximalem Drehimpuls ($l = n - 1$) hat das Laguerre-Polynom $L_0^(2n-1)(rho) = 1$ keine Nullstellen, und es gilt $P_(n, n-1)(rho) prop rho^(2n) e^(-rho)$. Nullsetzen der Ableitung liefert $rho = 2n$, also exakt den klassischen Bohrschen Bahnradius:
    $ r_"max" = (n^2 a'_B) / Z. $
]
