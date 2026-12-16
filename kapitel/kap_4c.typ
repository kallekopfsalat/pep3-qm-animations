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

Wählen wir den Koordinatenursprung im Minimum ($x_0 = 0$) und setzen dort den Energienullpunkt fest ($V(0) = 0$), greifen drei *voneinander unabhängige* Eigenschaften ineinander:
+ *Energienullpunkt ($V(0) = 0$):* Dies ist eine reine Koordinaten- und Nullpunktswahl – ein vertikales Verschieben der Potentialkurve ändert weder ihre Steigung noch ihre Krümmung.
+ *Gleichgewichtslage ($V'(0) = 0$):* Diese Bedingung folgt *nicht* aus $V(0) = 0$, sondern daraus, dass $x_0 = 0$ ein lokales Extremum (waagerechte Tangente, kräftefreie Ruhelage) ist.
+ *Stabile Mulde ($k = V''(0) > 0$):* Die positive Krümmung stellt sicher, dass tatsächlich ein Tal vorliegt (und kein Maximum oder Sattelpunkt) und definiert die effektive Federkonstante.
+ *Steigung am Minimum vs. Kraft außerhalb:* Die Konstante $V'(0) = 0$ beschreibt ausschließlich die waagerechte Tangente exakt im tiefsten Punkt, während $V'(x)$ die Steigung an einem beliebigen Ort $x$ angibt. Leitet man die genäherte Parabel $V(x) = 1/2 k x^2$ nach $x$ ab, erhält man $V'(x) = k x$ (was für $x = 0$ wieder $0$ ergibt) und damit die rücktreibende Hookesche Kraft $F(x) = -V'(x) = -k x$. Anschaulich wirkt das Potential wie eine Schüssel: Die Kraft zeigt stets „bergab“ in Richtung Minimum (für $x > 0$ nach links, für $x < 0$ nach rechts).
+ *Kleine Auslenkungen ($|x| << 1$):* Nahe der Ruhelage können alle anharmonischen Terme höherer Ordnung ($x^3, x^4, dots$) vernachlässigt werden.

#definition(title: "Das harmonische Parabelpotential")[
  Mit der klassischen Eigenkreisfrequenz $omega = sqrt(k / m)$ lautet das harmonische Potential:
  $ V(x) = 1/2 k x^2 = 1/2 m omega^2 x^2 $
]

#callout("Physikalische Einordnung: Herkunft von ω, Sinn und Grenzen der Näherung", rgb("#2b6cb0"))[
  - *Herkunft der Kreisfrequenz $omega$:* Die Beziehung $omega = sqrt(k \/ m)$ stammt direkt aus der klassischen Newtonschen Bewegungsgleichung $m dot.double(x) = -k x$ bzw. $dot.double(x) + (k \/ m) x = 0$, deren harmonische Lösung $x(t) = A cos(omega t + phi.alt)$ mit dieser Eigenkreisfrequenz schwingt. Über die Umschreibung $k = m omega^2$ wird später die direkte Verbindung zwischen der klassischen Schwingungsfrequenz und dem quantenmechanischen Energieabstand $Delta E = planck omega$ sichtbar.
  - *Koordinatenwahl vs. eigentliche Leistung der Taylor-Reihe:* Das Weglassen von $x_0$ und $V(x_0)$ ist *keine* Näherung, sondern nur die bequeme Wahl von Orts- und Energienullpunkt. Die eigentliche Leistung der Taylor-Reihe besteht im Beweis, dass *jedes* glatte reale Bindungspotential (z. B. ein Morse- oder Lennard-Jones-Potential) ganz unten in seiner Mulde in erster Näherung parabolisch ist – und sie liefert mit $k = V''(x_0)$ sofort die konkrete Vorschrift zur Berechnung von $omega$.
  - *Grenzen der Näherung:* Das Streichen von $x^3, x^4, dots$ ist für kleine Auslenkungen (Grundzustand und niedrige Anregungen) sehr genau, da höhere Potenzen kleiner Auslenkungen rasch verschwinden. Bei hohen Energien bricht die Näherung jedoch zusammen: Reale Moleküle können bei großer Auslenkung dissoziieren (auseinanderreißen), während die idealisierte Parabel bis ins Unendliche ansteigt; bei großen Quantenzahlen müssen die anharmonischen Terme daher wieder als Korrektur berücksichtigt werden.
]

*Reale physikalische Realisierungen:*
- *Molekülschwingungen:* Die Bindung zwischen zwei Atomen (z. B. im $"HCl"$- oder $"CO"$-Molekül) wird exakt durch ein Lennard-Jones- oder Morse-Potential beschrieben. In der Umgebung des Bindungsabstands $r_e$ schwingen die Kerne mit reduzierter Masse $mu$ harmonisch um die Gleichgewichtslage.
- *Ionenfallen:* In Radiofrequenz-Paul-Fallen erzeugen oszillierende quadrupolare Wechselfelder ein effektives zeitgemitteltes pseudoharmonisches Potential, in dem einzelne Ionen gefangen und quantenmechanisch manipuliert werden.

=== Die stationäre Schrödingergleichung
Für ein Teilchen der Masse $m$ im Parabelpotential lautet die zeitunabhängige Schrödingergleichung in Ortsdarstellung:
$ - frac(planck^2, 2m) frac(d^2 phi.alt(x), d x^2) + 1/2 m omega^2 x^2 phi.alt(x) = E phi.alt(x) $

*Bedeutung von $phi.alt_n (x)$ (stationäre Bausteine vs. beliebige Momentaufnahme):*
Hier steht $phi.alt_n (x) = braket(x, n)$ – genauso wie das im Kastenpotential verwendete $psi_n (x)$ – für eine reine Ortswellenfunktion, stellt aber *keine* bloße Momentaufnahme eines beliebigen Teilchenzustands zu einem festen Zeitpunkt dar. Vielmehr bezeichnet $phi.alt_n (x)$ speziell den räumlichen Anteil eines *stationären Energieeigenzustands* $Psi_n (x, t) = phi.alt_n (x) e^(-i E_n t \/ planck)$ (mit zeitlich konstanter Aufenthaltsdichte $|Psi_n (x, t)|^2 = |phi.alt_n (x)|^2$). Ein allgemeines, im Potential schwingendes Wellenpaket erfüllt die zeitunabhängige Schrödingergleichung selbst zu einem einzelnen Zeitpunkt nicht; die Eigenfunktionen $phi.alt_n (x)$ bilden vielmehr den orthonormalen „Baukasten“, aus dem sich jeder zeitabhängige Zustand als Superposition $Psi(x, t) = sum_n c_n phi.alt_n (x) e^(-i E_n t \/ planck)$ zusammensetzt.

Zur Entdimensionierung führen wir die *charakteristische Oszillatorlänge* $a_"ho"$ (in der Literatur mitunter auch als $x_0$ oder $x_u$ notiert) ein:
#definition(title: "Charakteristische Oszillatorlänge")[
  $ a_"ho" = sqrt(frac(planck, m omega)) $
  Mit der dimensionslosen Ortsvariable $xi = x / a_"ho" = sqrt((m omega) / planck) x$ und dem Parameter $b = 1 / a_"ho"^2 = (m omega) / planck$ vereinfacht sich die Schrödingergleichung zu:
  $ frac(d^2 phi.alt, d xi^2) + (frac(2E, planck omega) - xi^2) phi.alt = 0 $
]

=== Lösung der Schrödingergleichung

*Hinweis zum Wechsel zwischen $xi$ und $x$:*
In der folgenden Grundzustandsherleitung rechnen wir bewusst noch einmal in der physikalischen Ortskoordinate $x$ mit einem zunächst offenen Parameter $b$, um durch Koeffizientenvergleich explizit zu beweisen, *warum* die Breite der Gauß-Glocke zwingend $b = (m omega) \/ planck = 1 \/ a_"ho"^2$ annehmen muss (statt $a_"ho"$ bereits vorauszusetzen). Die dimensionslose Variable $xi = x \/ a_"ho"$ bleibt dennoch unverzichtbar: *(1)* als einheitenfreies Argument der Hermite-Polynome $H_n (xi)$ (Quadratmeter lassen sich nicht von reinen Zahlen subtrahieren), *(2)* für eine universelle Standard-Differentialgleichung, die für jeden harmonischen Oszillator unabhängig von $m$ und $omega$ gleich aussieht, und *(3)* als natürliche Längenskala (wie in Abschnitt 4.6.6 gezeigt, liegen die klassischen Umkehrpunkte des Grundzustands exakt bei $xi = plus.minus 1$, also $x_u = plus.minus a_"ho"$).

#intuition[
  *Warum gerade eine Gauß-Funktion?* Der Ansatz $phi.alt_0 (x) = N e^(-b x^2 \/ 2)$ ist keineswegs geraten, sondern hat zwei tiefe Gründe:
  + *Mathematisch (Asymptotik für $|xi| >> 1$):* In der dimensionslosen Gleichung $d^2 phi.alt \/ d xi^2 = (xi^2 - 2 E \/ (planck omega)) phi.alt$ fällt für sehr große Abstände die Konstante gegenüber $xi^2$ nicht mehr ins Gewicht, sodass $d^2 phi.alt \/ d xi^2 approx xi^2 phi.alt$ gilt. Anders als bei einer konstanten Potentialstufe ($d^2 phi.alt \/ d x^2 = alpha^2 phi.alt arrow.r e^(-alpha x)$) muss der Exponent hier *quadratisch* in $xi$ sein, damit zweimaliges Ableiten einen Faktor $xi^2$ nach vorne zieht. Da $e^(+xi^2 \/ 2)$ divergiert, bleibt nur $e^(-xi^2 \/ 2)$. Der Clou: Die zweite Ableitung von $e^(-xi^2 \/ 2)$ lautet exakt $(xi^2 - 1) e^(-xi^2 \/ 2)$ – der konstante Restterm $-1$ aus der Produktregel passt damit automatisch exakt zum Energieterm $-2 E \/ (planck omega)$ und erzwingt $E_0 = 1/2 planck omega$.
  + *Physikalisch (Symmetrie & minimale Unschärfe):* Im Hamilton-Operator $op(H) = op(p)^2 \/ (2m) + 1/2 m omega^2 op(x)^2$ treten Ort und Impuls vollkommen symmetrisch quadratisch auf. Für minimal mögliche Energie darf die Wellenfunktion weder zu breit (hohe potentielle Energie) noch zu schmal (hohe Impulsunschärfe und kinetische Energie) sein. Die Gauß-Funktion ist die *einzige* Wellenfunktion, die das Heisenbergsche Unschärfeprodukt $Delta x dot Delta p = planck \/ 2$ exakt minimiert.
]

#herleitung(title: "Herleitung des Grundzustands und der Nullpunktsenergie")[
  Aufgrund des Parabelterms im Potential erwarten wir eine glockenförmige Wellenfunktion und setzen für den Grundzustand $phi.alt_0 (x)$ eine reine Gauß-Funktion an:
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
  
  + *Koeffizientenvergleich:*
    Dabei ist $E_0$ einfach der gesuchte (konstante, ortsunabhängige) Energieeigenwert $E$ aus der stationären Schrödingergleichung für den Grundzustand ($n = 0$). Da die Gleichung die Form $C_2 x^2 + C_0 = 0$ mit zwei Konstanten $C_2, C_0$ besitzt und für *alle* Orte $x in RR$ gleichzeitig gelten muss, müssen beide Vorfaktoren getrennt verschwinden (sofort ersichtlich durch Einsetzen von $x = 0 arrow.r C_0 = 0$ und anschließend $x = 1 arrow.r C_2 = 0$; wäre $E_0$ nicht konstant, könnte es den $x^2$-Term kompensieren):
    $ - frac(planck^2 b^2, 2m) + 1/2 m omega^2 = 0 quad arrow.r quad b^2 = frac(m^2 omega^2, planck^2) quad arrow.r quad b = frac(m omega, planck) = frac(1, a_"ho"^2) $
  
  + *Bestimmung der Grundzustandsenergie:*
    Der verbleibende ortsunabhängige Term liefert unmittelbar den Eigenwert:
    $ E_0 = frac(planck^2 b, 2m) = frac(planck^2, 2m) dot frac(m omega, planck) = 1/2 planck omega $
  
  Der Grundzustand ist eine reine Gauß-Kurve mit der Energie $E_0 = 1/2 planck omega$!
]

#herleitung(title: "Herleitung des ersten angeregten Zustands")[
  Für den ersten angeregten Zustand muss die Wellenfunktion einen Nulldurchgang besitzen. Wir wählen daher das Produkt aus einem linearen Faktor und der Gauß-Einhüllenden:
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
Verallgemeinert man diesen Polynomansatz auf beliebige Quantenzahlen $n$, ergibt sich die vollständige analytische Lösung des harmonischen Oszillators:

#definition(title: "Eigenfunktionen und Eigenwerte des harmonischen Oszillators")[
  Die normierten Energieeigenfunktionen lauten:
  $ phi.alt_n (x) = sqrt(frac(1, sqrt(pi) a_"ho")) frac(1, sqrt(2^n n!)) H_n (frac(x, a_"ho")) e^(- 1/2 (frac(x, a_"ho"))^2) $
  mit den äquidistanten Energieeigenwerten:
  $ E_n = planck omega (n + 1/2) quad "mit" quad n in {0, 1, 2, 3, dots} $
  wobei $H_n (xi)$ die *Hermiteschen Polynome* bezeichnen.
]

#callout("Aufbau der Lösung: Rolle der Hermite-Polynome & Normierungsfaktoren", rgb("#6b46c1"))[
  - *Aufgabe und Herkunft der Hermite-Polynome:* Alle angeregten Zustände müssen für $|x| -> oo$ wie die Gauß-Kurve abfallen, gleichzeitig aber $n$ Knoten besitzen und *orthogonal* zu allen tieferen Zuständen sein. Eine bloße Monom-Potenz wie $xi^2 e^(-xi^2 \/ 2)$ wäre etwa überall positiv und könnte niemals orthogonal auf dem überall positiven Grundzustand $phi.alt_0$ stehen – erst das Abziehen einer Konstanten ($H_2 (xi) = 4 xi^2 - 2$) drückt die Kurve in der Mitte ins Negative, erzeugt zwei Nulldurchgänge und balanciert das Überlappungsintegral exakt auf Null. Mathematisch entstehen die $H_n (xi)$ als *Abbruch-Polynome* beim Potenzreihenansatz $phi.alt(xi) = H(xi) e^(-xi^2 \/ 2)$: Nur genau für die diskreten Energien $E_n = planck omega (n + 1/2)$ bricht die unendliche Reihe nach dem Glied $xi^n$ ab, sodass die Wellenfunktion im Unendlichen normierbar bleibt.
  - *Aufschlüsselung der beiden Normierungsfaktoren:* Die verschachtelten Vorfaktoren vor $H_n$ enthalten keine neue Physik, sondern sorgen lediglich dafür, dass $integral_(-oo)^oo |phi.alt_n (x)|^2 d x = 1$ gilt:
    + $sqrt(1 \/ (sqrt(pi) a_"ho"))$ normiert die reine Gauß-Glocke (da $integral_(-oo)^oo e^(-(x \/ a_"ho")^2) d x = sqrt(pi) a_"ho"$) und verleiht $|phi.alt_n (x)|^2$ die korrekte Einheit $"m"^(-1)$ (Wahrscheinlichkeit pro Länge).
    + $1 \/ sqrt(2^n n!)$ kompensiert das rasche Anwachsen der Polynomkoeffizienten (führender Term $2^n xi^n$; das Integral $integral_(-oo)^oo H_n (xi)^2 e^(-xi^2) d xi$ liefert genau $sqrt(pi) dot 2^n n!$).
]

*Rekursionsrelation und erste Hermite-Polynome:*
Die Hermite-Polynome gehorchen der Drei-Term-Rekursionsrelation:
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

#callout("Typische Fehlvorstellung: Warum n = 0 erlaubt ist (im Gegensatz zum Kastenpotential)", rgb("#b91c1c"))[
  Aus dem Kastenpotential bleibt häufig hängen, dass $n = 0$ „verboten“ sei – beim harmonischen Oszillator taucht $n = 0$ dagegen als Grundzustand auf. Physikalisch verboten ist jedoch *niemals* der bloße Zählindex $n = 0$, sondern ein Zustand mit *identisch verschwindender Wellenfunktion* ($psi equiv 0$, nicht normierbar) oder mit *Energie $E = 0$* (Widerspruch zur Unschärferelation):
  - *Im Kastenpotential* liefert $n = 0$ tatsächlich $psi_0 (x) prop sin(0) equiv 0$ und $E_0 = 0$; daher muss der Grundzustand dort bei $n = 1$ beginnen (mit $n - 1 = 0$ Knoten).
  - *Beim harmonischen Oszillator* ist dagegen $H_0 (xi) = 1$, sodass $phi.alt_0 (x) = N e^(-xi^2 \/ 2)$ eine echte, normierbare Gauß-Glocke darstellt, und die Nullpunktsenergie steckt bereits im Term $+ 1/2$ von $E_n = planck omega (n + 1/2)$ ($E_0 = 1/2 planck omega > 0$). So zählt $n$ ab $0$ bequem sowohl die exakte Knotenanzahl als auch die Zahl der Energiequanten $planck omega$ oberhalb des Grundzustands.
]

#callout("Physikalische Intuition: Orthogonalität überlappender Wellenfunktionen im Ortsraum", rgb("#2b6cb0"))[
  Wie können zwei räumlich stark überlappende Wellenkurven im selben $x$-Intervall „orthogonal“ (senkrecht aufeinander) stehen? Ein $90 degree$-Winkel existiert nicht im gezeichneten $x$-$phi.alt(x)$-Diagramm, sondern lässt sich auf drei Wegen anschaulich fassen:
  + *Physikalisch (Messung):* Orthogonalität ($braket(n, m) = 0$ für $n != m$) bedeutet nach der Bornschen Regel $|braket(n, m)|^2 = 0$, dass sich beide Zustände bei einer Energiemessung zu $100 thin "%"$ gegenseitig ausschließen – genau wie die Pfade „oben“ und „unten“ am Strahlteiler, nur für Schwingungsmoden statt räumlicher Wege.
  + *Visuell im Ortsraum (Vorzeichen-Balance):* Im Integral $integral_(-oo)^oo phi.alt_n (x) phi.alt_m (x) d x$ fließt an jedem Punkt das Produkt samt Vorzeichen ein. Orthogonalität heißt, dass sich Bereiche mit gleichem Vorzeichen (positiver Flächenbeitrag) und Bereiche mit entgegengesetztem Vorzeichen (negativer Beitrag) flächenmäßig exakt die Waage halten – etwa bei $phi.alt_0$ (überall positiv) und $phi.alt_1$ (links negativ, rechts positiv) oder bei $phi.alt_0$ und $phi.alt_2$ (die negative Mulde in der Mitte kompensiert die beiden positiven Flügel außen auf Null).
  + *Geometrisch & Analogie:* Tastet man die $x$-Achse in unendlich feinen Punkten $x_1, x_2, dots$ ab, bilden die Funktionswerte unendlich lange Spaltenvektoren im Hilbertraum, deren Skalarprodukt verschwindet – sie stehen dort wie die unabhängigen Obertöne derselben Gitarrensaite senkrecht aufeinander.
]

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
Klassisch würde ein Teilchen durch dissipative Reibung seine gesamte kinetische Energie abgeben und exakt bei $x = 0$ mit $p = 0$ ruhen ($E_"klass,min" = 0$). Weshalb fällt das Quantenteilchen jedoch nicht einfach auf den Grund des Potentialtopfs? In der Quantenmechanik verbietet die Heisenbergsche Unschärferelation einen solchen Ruhezustand:

#herleitung(title: "Exakte Minimierung des Energieerwartungswerts via Unschärferelation")[
  Aus Symmetriegründen verschwinden die linearen Erwartungswerte im Grundzustand:
  $ expval(op(x)) = 0, wide expval(op(p)) = 0 $
  Damit entsprechen die Varianzen direkt den quadratischen Erwartungswerten:
  $ "Var"(x) = expval(op(x)^2) - expval(op(x))^2 = expval(op(x)^2), wide "Var"(p) = expval(op(p)^2) - expval(op(p))^2 = expval(op(p)^2) $
  
  + *Die Heisenbergsche Unschärferelation fordert:*
    $ "Var"(x) dot "Var"(p) >= frac(planck^2, 4) quad arrow.r quad "Var"(p) >= frac(planck^2, 4 "Var"(x)) $
  
  + *Erwartungswert des Hamilton-Operators:*
    $ expval(op(H)) = frac(expval(op(p)^2), 2m) + frac(m omega^2, 2) expval(op(x)^2) = frac(1, 2m) "Var"(p) + frac(m omega^2, 2) "Var"(x) $
    Für einen Zustand minimaler Unschärfe (Gleichheitszeichen) gilt:
    $ expval(op(H))(V_x) = frac(planck^2, 8 m) frac(1, V_x) + frac(m omega^2, 2) V_x quad "mit" quad V_x = "Var"(x) $
  
  + *Variationsrechnung / Ableitung nach der Ortsvarianz $V_x$:*
    $ frac(d expval(op(H)), d V_x) = - frac(planck^2, 8 m) frac(1, V_x^2) + frac(m omega^2, 2) limits(=)^"!" 0 $
    $ V_x^2 = frac(planck^2, 4 m^2 omega^2) quad arrow.r quad V_x = "Var"(x) = frac(planck, 2 m omega) = 1/2 a_"ho"^2 $
  
  + *Einsetzen des optimalen Werts liefert exakt:*
    $ expval(op(H))_"min" = frac(planck^2, 8 m) (frac(2 m omega, planck)) + frac(m omega^2, 2) (frac(planck, 2 m omega)) = 1/4 planck omega + 1/4 planck omega = 1/2 planck omega $
  
  Würde das Teilchen exakt im Minimum $x = 0$ lokalisiert sein ($"Var"(x) -> 0$), so würde seine Impulsunschärfe und damit seine kinetische Energie divergieren ($"Var"(p) -> oo$). Die endliche Ausdehnung der Gauß-Kurve $a_"ho"$ stellt den perfekten Kompromiss dar, der die Gesamtenergie minimiert!
]

=== Klassische Umkehrpunkte und klassisch verbotene Bereiche
In der klassischen Mechanik kehrt das Teilchen an den Stellen um, an denen die gesamte Energie als potentielle Energie vorliegt ($E = V(x_u)$):
$ 1/2 m omega^2 x_u^2 = E_n = (n + 1/2) planck omega quad arrow.r quad x_u = plus.minus sqrt(2n + 1) a_"ho" $
- Für den Grundzustand ($n = 0$) lauten die Umkehrpunkte:
  $ x_u^(n=0) = plus.minus a_"ho" = plus.minus sqrt(frac(planck, m omega)) $
- *Quantenmechanisches Tunneln:*
  Für $|x| > x_u$ ist die kinetische Energie klassisch negativ ($E - V(x) < 0$). Dennoch fällt die Wellenfunktion dort nicht abrupt ab, sondern klingt als Gaußsche Einhüllende $e^(- 1/2 (x / a_"ho")^2)$ stetig gegen Null ab. Die Wahrscheinlichkeit, das Teilchen im klassisch verbotenen Bereich anzutreffen, beträgt im Grundzustand exakt:
  $ P(|x| > a_"ho") = 2 integral_(a_"ho")^oo |phi.alt_0 (x)|^2 d x = 1 - "erf"(1) approx 15.7 thin "%" $

*Mathematischer Hinweis zur Gaußschen Fehlerfunktion:*
Das Symbol $"erf"(z)$ bezeichnet die *Gaußsche Fehlerfunktion* (engl. *error function*):
$ "erf"(z) = frac(2, sqrt(pi)) integral_0^z e^(-t^2) d t $
Sie wird als eigenständige benannte Funktion eingeführt, weil $e^(-t^2)$ keine elementare Stammfunktion besitzt (wichtige Eckwerte: $"erf"(0) = 0$, $"erf"(1) approx 0.8427$, $"erf"(oo) = 1$). Mit der Substitution $t = x \/ a_"ho"$ beträgt die Wahrscheinlichkeit, das Teilchen *innerhalb* der klassischen Umkehrpunkte zu finden:
$ P(|x| <= a_"ho") = 2 integral_0^(a_"ho") frac(1, sqrt(pi) a_"ho") e^(-(x \/ a_"ho")^2) d x = frac(2, sqrt(pi)) integral_0^1 e^(-t^2) d t = "erf"(1) approx 84.3 thin "%" $
sodass für den klassisch verbotenen Außenbereich direkt $P(|x| > a_"ho") = 1 - "erf"(1) approx 15.7 thin "%"$ verbleibt.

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

#callout("Begriffsklärung & Fehlvorstellung: Besetzungszahloperator und drei Rollen von Operatoren", rgb("#b91c1c"))[
  *Was misst eigentlich $op(n) = op(a)^dagger op(a)$?*
  Der Besetzungszahloperator $op(n)$ ist ein *hermitescher Operator* – also eine vollwertige Observable. Sein Eigenwert $n$ zählt physikalisch die Anzahl der angeregten Energiequanten $planck omega$ oberhalb der Nullpunktsenergie (im quantisierten Lichtfeld konkret die Photonenzahl); wegen $op(H) = planck omega (op(n) + 1/2)$ ist jede Messung von $op(n)$ direkt gleichwertig zu einer Energiemessung.

  *Drei verschiedene Rollen von Operatoren (Rechenwerkzeug vs. Laborbauteil):*
  Mathematisch bildet *jeder* Operator einen Zustandsvektor $ket(psi)$ auf einen anderen Vektor $op(O) ket(psi)$ ab (selbst der Ortsoperator $op(x)$ überführt $ket(0)$ in $prop ket(1)$); nur Eigenzustände bleiben bis auf einen Skalarfaktor unverändert. Dennoch haben die drei Operatortypen im Experiment völlig verschiedene Bedeutungen:
  + *Unitäre Operatoren* ($op(U)^dagger op(U) = op(bb(1))$, z. B. Strahlteiler, Phasenschieber, Zeitentwicklung $e^(-i op(H) t \/ planck)$): Nur sie stehen eins zu eins für reale physikalische Zustandsänderungen im Labor, da sie die Norm (Gesamtwahrscheinlichkeit $100 thin "%"$) erhalten.
  + *Hermitesche Operatoren / Observablen* ($op(A)^dagger = op(A)$, z. B. $op(x), op(p), op(H), op(n)$): Reine Rechenwerkzeuge zur Bestimmung möglicher Messwerte und Erwartungswerte. Eine Messung im Labor verwandelt $ket(psi)$ *nicht* in $op(A) ket(psi)$ (das wäre nicht einmal normiert), sondern projiziert auf einen Eigenzustand.
  + *Leiteroperatoren ($op(a), op(a)^dagger$):* Sie sind *weder* hermitesch *noch* unitär – es gibt kein Laborbauteil, das direkt $op(a)$ oder $op(a)^dagger$ auf ein Teilchen anwendet (sie verändern die Norm um $sqrt(n + 1)$ bzw. vernichten $ket(0)$ zu $0$). In erster Linie sind sie ein algebraisches Faktorisierungswerkzeug (das komplexe Analogon zu $u^2 + v^2 = (u - i v)(u + i v)$ für $op(H)$), aus dem wegen $[op(x), op(p)] = i planck$ die Nullpunktsenergie $+ 1/2 planck omega$ ohne Differentialgleichung folgt. Indirekt tauchen sie jedoch als Bausteine in realen Wechselwirkungs-Operatoren auf (z. B. Licht-Atom-Kopplung über $op(x) prop op(a) + op(a)^dagger$), die dann über eine *unitäre* Zeitentwicklung reale Übergänge $ket(n) arrow.r ket(n plus.minus 1)$ antreiben.
]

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
Das Ehrenfest-Theorem beantwortet, wie aus der Schrödingergleichung direkt die klassischen Newtonschen Bewegungsgleichungen für *Erwartungswerte (Mittelwerte)* hervorgehen. Betrachtet wird dabei ausdrücklich die Zeitableitung des zeitabhängigen *Erwartungswerts* $expval(op(A))(t) = bra(psi(t)) op(A)(t) ket(psi(t))$ – nicht etwa eine Zeitableitung des Operators selbst:
$ frac(d, d t) expval(op(A)) = frac(1, i planck) expval([op(A), op(H)]) + expval(frac(partial op(A), partial t)) $

*Herkunft der drei Terme (Produktregel):*
In $expval(op(A))(t) = bra(psi(t)) op(A)(t) ket(psi(t))$ können drei Faktoren von der Zeit $t$ abhängen: *(1)* der zeitentwickelte Ket $ket(psi(t))$ gemäß der Schrödingergleichung $partial_t ket(psi) = frac(1, i planck) op(H) ket(psi)$, *(2)* der konjugierte Bra $bra(psi(t))$ mit entgegengesetztem Vorzeichen $partial_t bra(psi) = -frac(1, i planck) bra(psi) op(H)$ sowie *(3)* eine eventuelle explizite Zeitabhängigkeit $partial op(A) \/ partial t$ des Operators (die bei zeitunabhängigen Operatoren wie $op(x)$ oder $op(p)$ verschwindet). Wendet man die Produktregel an, fassen sich die beiden Zustandsableitungen *(1)* und *(2)* genau zum Kommutator-Erwartungswert $frac(1, i planck) bra(psi) (op(A) op(H) - op(H) op(A)) ket(psi) = frac(1, i planck) expval([op(A), op(H)])$ zusammen!

#herleitung(title: "Klassische Bewegungsgleichungen für Erwartungswerte")[
  Mit dem Hamilton-Operator $op(H) = frac(op(p)^2, 2m) + V(op(x))$ berechnen wir die Kommutatoren:
  + *Ortsableitung:*
    $ [op(x), op(H)] = frac(1, 2m) [op(x), op(p)^2] = frac(1, 2m) (2 i planck op(p)) = frac(i planck, m) op(p) $
    $ frac(d, d t) expval(op(x)) = frac(1, i planck) dot (frac(i planck, m) expval(op(p))) = frac(expval(op(p)), m) $
  
  + *Impulsableitung:*
    $ [op(p), op(H)] = [op(p), V(op(x))] = - i planck frac(d V, d x) = - i planck V'(op(x)) $
    $ frac(d, d t) expval(op(p)) = - expval(V'(op(x))) $
]

#callout("Rechenhilfe & Gültigkeitsbereich: Kommutatoren im Alltag", rgb("#6b46c1"))[
  - *Bedeutung & konkretes Rechenrezept:* Der Kommutator $[op(A), op(B)] = op(A) op(B) - op(B) op(A)$ misst, wie stark die Reihenfolge zweier Operationen ins Gewicht fällt ($= 0$ bedeutet Vertauschbarkeit). Im Alltag berechnet man ihn nach einem festen Schema: Man hängt rechts eine beliebige Testfunktion $psi(x)$ (bzw. einen Zustand $ket(psi)$) an, führt beide Reihenfolgen $op(A)(op(B) psi)$ und $op(B)(op(A) psi)$ Schritt für Schritt aus, achtet beim Ableiten strikt auf die *Produktregel* und zieht das zweite Ergebnis vom ersten ab (vgl. Abschnitt 3.2.2 für $[op(x), op(p)]$).
  - *Wichtigste algebraische Regeln:*
    $[op(A), op(A)] = 0$, $quad [op(A), op(B)] = -[op(B), op(A)]$, $quad [op(A), op(B) + op(C)] = [op(A), op(B)] + [op(A), op(C)]$, sowie die *Produktregel* $[op(A), op(B) op(C)] = [op(A), op(B)] op(C) + op(B) [op(A), op(C)]$ (woraus oben sofort $[op(x), op(p)^2] = [op(x), op(p)] op(p) + op(p) [op(x), op(p)] = 2 i planck op(p)$ folgt).
  - *Gültigkeitsbereich nach Operatortyp:* Die Definition $[op(A), op(B)]$ ist rein algebraisch und gilt für *beliebige lineare Operatoren* (hermitesch, unitär oder nicht-hermitesche Leiteroperatoren wie $[op(a), op(a)^dagger] = op(bb(1))$). Die Ehrenfest-Gleichung in dieser Form setzt hingegen eine unitäre Zeitentwicklung mit *hermiteschem Hamilton-Operator* $op(H)$ voraus und wird typischerweise auf hermitesche Observablen $op(A)$ angewendet, damit ihre Erwartungswerte reelle Messmittelwerte beschreiben.
]

*Der harmonische Oszillator als exakter Spezialfall:*
Im allgemeinen Fall ist $expval(V'(op(x))) != V'(expval(op(x)))$. 
Für den harmonischen Oszillator ist die rücktreibende Kraft jedoch *streng linear* im Ort:
$ V'(x) = m omega^2 x quad arrow.r quad expval(V'(op(x))) = m omega^2 expval(op(x)) = V'(expval(op(x))) $
Damit gilt ohne jede quantenmechanische Näherung:
$ frac(d^2, d t^2) expval(op(x))(t) + omega^2 expval(op(x))(t) = 0 $
Der Schwerpunkt *jedes* quantenmechanischen Wellenpakets im harmonischen Oszillator bewegt sich exakt auf der klassischen Trajektorie!

=== Kohärente Zustände: Das oszillierende, nicht zerfließende Wellenpaket
Wird das harmonische Potential plötzlich um eine Strecke $x_"shift"$ verschoben (oder der Grundzustand ausgelenkt und zur Zeit $t = 0$ losgelassen), entsteht ein sogenannter *kohärenter Zustand* $ket(alpha)$ – das klassischste aller Quantenphänomene:

#definition(title: "Kohärenter Zustand (Glauber-Zustand)")[
  Ein kohärenter Zustand $ket(alpha)$ ist ein Eigenzustand des Vernichtungsoperators:
  $ op(a) ket(alpha) = alpha ket(alpha) quad "mit" quad alpha in CC $
  Für eine reine Ortsauslenkung $x_"shift"$ bei verschwindendem Anfangsimpuls ist der Parameter reell:
  $ alpha = frac(x_"shift", sqrt(2) a_"ho") $
]

*Entwicklung nach Energieeigenzuständen und Poisson-Verteilung:*
Entwickeln wir $ket(alpha)$ in die orthonormale Fock-Basis $ket(n)$:
$ ket(alpha) = e^(- frac(|alpha|^2, 2)) sum_(n=0)^oo frac(alpha^n, sqrt(n!)) ket(n) $
Die Wahrscheinlichkeit $P(n)$, bei einer Energiemessung den $n$-ten Eigenzustand anzutreffen, gehorcht einer *Poisson-Verteilung*:
$ P(n) = |braket(n, alpha)|^2 = frac(|alpha|^(2n), n!) e^(- |alpha|^2) = frac(overline(N)^n, n!) e^(- overline(N)) $
mit dem mittleren Besetzungsniveau $overline(N) = expval(op(n)) = |alpha|^2 = frac(x_"shift"^2, 2 a_"ho"^2)$ und der Energie $expval(E) = planck omega (overline(N) + 1/2) = 1/2 m omega^2 x_"shift"^2 + 1/2 planck omega$.

*Zeitentwicklung des kohärenten Zustands:*
Wenden wir den Zeitentwicklungsoperator an, so bleibt der Zustand zu allen Zeiten $t$ ein Eigenzustand von $op(a)$ mit rotierender Phase $alpha(t) = alpha e^(-i omega t)$ – er beschreibt ein *oszillierendes, nicht zerfließendes Wellenpaket*:
- Die Aufenthaltswahrscheinlichkeitsdichte bleibt eine formstabile Gauß-Glocke mit konstanter Breite $a_"ho"$:
  $ |Psi_alpha (x, t)|^2 = sqrt(frac(1, pi a_"ho"^2)) exp(- frac((x - expval(x)(t))^2, a_"ho"^2)) $
- Der Schwerpunkt vollführt eine reine klassische Kosinus-Schwingung mit der Periode $T = (2 pi) / omega$:
  $ expval(x)(t) = x_"shift" cos(omega t), wide expval(p)(t) = - m omega x_"shift" sin(omega t) $
- Im Gegensatz zum freien Wellenpaket (das linear in der Zeit zerfließt) kompensiert das Parabelpotential die quantenmechanische Dispersion exakt: Das Wellenpaket schwingt für alle Zeiten formstabil zwischen den klassischen Umkehrpunkten $plus.minus x_"shift"$ hin und her!

#intuition[
  *Was ist die „Fock-Basis“ und warum zerfließt $|Psi_alpha (x, t)|^2$ nicht?*
  Die *Fock-Basis* (Besetzungszahlbasis) ist schlicht die vollständige Orthonormalbasis der diskreten Energieeigenzustände ${ket(0), ket(1), ket(2), dots}$, in der jeder Basiszustand durch die Anzahl $n$ der Schwingungsquanten (den Eigenwert des Besetzungszahloperators $op(n) = op(a)^dagger op(a)$) eindeutig gekennzeichnet ist. Der kohärente Zustand $ket(alpha)$ ist eine maßgeschneiderte Superposition genau dieser $ket(n)$-Zustände mit poisson-verteilten Gewichten.

  Dass diese Überlagerung im Gegensatz zum freien Teilchen *nicht* zerfließt, beruht auf zwei zusammenwirkenden Ursachen: *(1)* Das Parabelpotential übt jederzeit eine rücktreibende Kraft aus, die das Paket beständig wieder in die Mulde zurückzieht, statt es auseinanderlaufen zu lassen. *(2)* Weil alle Energieniveaus streng *äquidistant* sind ($Delta E = planck omega$), drehen sich sämtliche Phasenfaktoren $e^(-i E_n t \/ planck) = e^(-i omega t \/ 2) (e^(-i omega t))^n$ perfekt im Takt. Dadurch läuft schlicht der Parameter $alpha(t) = alpha e^(-i omega t)$ mit konstanter Kreisfrequenz $omega$ auf einem Kreis in der komplexen Ebene um – die Gauß-Glocke behält dauerhaft exakt dieselbe Breite $a_"ho"$, während ihr Schwerpunkt klassisch harmonisch schwingt.
]

=== Das Bohrsche Korrespondenzprinzip für große Quantenzahlen
Wie nähert sich die stationäre quantenmechanische Wahrscheinlichkeitsdichte $|phi.alt_n (x)|^2$ für große Quantenzahlen ($n >> 1$) dem klassischen Verhalten an?

*Die klassische Wahrscheinlichkeitsdichte (Demtröder Kap. 4.2.5):*
Ein klassisches Teilchen mit Gesamtenergie $E$ oszilliert zwischen den Umkehrpunkten $plus.minus x_"max"$ mit der Impulsverteilung $p(x) = sqrt(2m (E - 1/2 m omega^2 x^2)) = m omega sqrt(x_"max"^2 - x^2)$.
Die Wahrscheinlichkeit $P_"cl" (x) d x$, das Teilchen im Intervall $[x, x + d x]$ anzutreffen, ist proportional zur Verweilzeit $d t = d x / v(x)$ bezogen auf die halbe Schwingungsperiode $T / 2 = pi / omega$:
$ P_"cl" (x) = frac(d t, T/2) frac(1, d x) = frac(2, T) frac(1, v(x)) = frac(omega, pi) frac(1, omega sqrt(x_"max"^2 - x^2)) = frac(1, pi sqrt(x_"max"^2 - x^2)) quad "für" |x| < x_"max" $
Klassisch hält sich das Teilchen bevorzugt an den Umkehrpunkten auf, da seine Geschwindigkeit dort verschwindet ($v(plus.minus x_"max") = 0$) und die Verweildauer divergiert.

*Der quantenmechanische Grenzwert:*
Für große $n$ (z. B. $n = 8$ oder $n = 10$) zeigt $|phi.alt_n (x)|^2$:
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

#simulation("08_harmonischer_oszillator.html", "Harmonischer Oszillator, Superpositionen & Kohärente Zustände")[
  Erkunde Energieeigenzustände $ket(n)$ ($n = 0 dots 15$) inklusive Tunnelwahrscheinlichkeit und Bohrscher Korrespondenz zu $P_"cl" (x)$, variiere die Paketbreite $sigma \/ a_"ho"$ für kohärente vs. atmende Gauß-Zustände oder beobachte die exakten Superpositionen $ket(D)$ und $ket(Q)$ inklusive Fock-Spektrum und Phasenraum.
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

#uebung(title: "Bezug zu Blatt 10 (Aufgabe 10.4): Numerische Methoden – Gitter-Diagonalisierung & Split-Step-Fourier")[
  Für allgemeine eindimensionale Potentiale ohne geschlossene analytische Lösung wird die Ortskoordinate auf einem äquidistanten Gitter $x_1, dots, x_N$ (Schrittweite $Delta x$) diskretisiert, sodass der Zustand als Vektor $(phi.alt(x_1), dots, phi.alt(x_N))^T$ dargestellt wird:

  - *Gitter-Diagonalisierung (`LatticeDiag.py`, `LatticeDiag_Potentials.py`):* Der Ortsoperator $op(x)$ und die potentielle Energie $op(E)_"pot" = V(op(x))$ sind Diagonalmatrizen. Impuls- und kinetischer Energieoperator werden über zentrale finite Differenzen als Bandmatrizen approximiert:
    $ op(p)_x &= -i planck frac(partial, partial x) arrow.r frac(planck, i) frac(f(x_(j+1)) - f(x_(j-1)), 2 Delta x), \
      op(E)_"kin" &= -frac(planck^2, 2 m) frac(partial^2, partial x^2) arrow.r -frac(planck^2, 2 m) frac(f(x_(j+1)) - 2 f(x_j) + f(x_(j-1)), (Delta x)^2), $
    wobei erste und letzte Matrixzeile zur Vermeidung von Randartefakten auf null gesetzt werden. Die numerische Diagonalisierung von $op(H) = op(E)_"kin" + op(E)_"pot"$ liefert Eigenenergien und Eigenfunktionen für beliebige Potentiale (Kasten, harmonischer Oszillator, Doppelmulde, lineares Gravitationspotential mit hartem Spiegel). Physikalische Ergebnisse müssen stets durch Variation der Gitterparameter ($N_"grid"$, $x_"min"$, $x_"max"$) auf Konvergenz geprüft werden; Eigenfunktionen, die bis an den Gitterrand reichen, sind besonders anfällig für numerische Artefakte.

  - *Zeitentwicklung von Superpositionen und Wellenpaketen (`LatticeDiag_TimeEvo_Sup_HarmOsc.py`, `LatticeDiag_TimeEvoWavepacket.py`):* In der Energieeigenbasis entwickelt sich jeder Eigenzustand über seinen Phasenfaktor $e^(-i E_n t \/ planck)$. Für die Oszillator-Superpositionen
    $ ket(D(0)) = frac(1, sqrt(2)) (ket(0) + ket(1)), wide ket(Q(0)) = frac(1, sqrt(2)) (ket(0) + ket(2)) $
    ergeben sich periodische Dipol- bzw. Atem-Oszillationen sowie Revivals und Fractional Revivals in $|Psi(x, t)|^2$, $Re Psi$ und $Im Psi$ (Revival-Zeit $T_"rev" = 2 pi planck \/ (E_1 - E_0)$ für $ket(D)$ und $T_"rev" \/ 2$ für $ket(Q)$; analog für kohärente Zustände $ket(alpha)$). Ein beliebiges Anfangswellenpaket $ket(Psi(0))$ lässt sich über Skalarprodukte $c_n = braket(n, Psi(0))$ in die numerische Eigenbasis zerlegen, zeitlich propagieren ($c_n (t) = c_n (0) e^(-i E_n t \/ planck)$) und zurücktransformieren – im linearen Gravitationspotential mit Spiegel entsteht so das mehrfache Quanten-Springen (*q-Bounce* mit kalten Neutronen).

  - *Split-Step-Fourier-Methode (`SplitStepFourier.py`, `SplitStepFourierFreeGauss.py`, `SplitStepFourierGaussOnPotentialStep.py`):* Zur direkten Integration von $ket(Psi(t + Delta t)) = e^(-i op(H) Delta t \/ planck) ket(Psi(t))$ ohne Matrix-Diagonalisierung spaltet man für kleine Zeitschritte $Delta t$ den Zeitentwicklungsoperator trotz $[op(x), op(p)] != 0$ in Orts- und Impulsraum-Schritte auf (Lie-Trotter-Fehler $O(Delta t)$ global, symmetrische Strang-Zerlegung $O(Delta t^2)$):
    $ phi.alt(x, t + Delta t) approx cal(F)^(-1) { e^(-i Delta t \/ planck dot planck^2 k^2 \/ (2 m)) thin cal(F) { e^(-i Delta t \/ planck thin V(x)) phi.alt(x, t) } }. $
    Über `fft` und `ifft` wirkt $op(V)$ rein multiplikativ im Ortsraum und $op(E)_"kin" = planck^2 k^2 \/ (2 m)$ rein multiplikativ im $k$-Raum:
    1. *Harmonischer Oszillator:* Die Breitenatmung eines Gauß-Pakets verschwindet genau bei der natürlichen Oszillatorbreite $sigma_0 = sqrt(planck \/ (m omega))$ (stationär für $x_0 = 0$; formstabile kohärente Oszillation für $x_0 != 0$); schmalere oder breitere Pakete zeigen zusätzliche Breitenmodulationen.
    2. *Freie Evolution ($V = 0$):* Für $p_0 = 0$ und $p_0 != 0$ ($k_0 != 0$) bleibt $|tilde(Psi)(k)|$ im Impulsraum konstant, während quadratische Phasenkrümmungen in Orts- und $k$-Raum das Dispersionszerfließen erzeugen (bei $p_0 != 0$ ergänzt um eine lineare Phasenrampe bzw. Schwerpunktbewegung).
    3. *Streuung an einer Potentialstufe:* Durch Aufsummieren von $T = sum_(x >= 0) |Psi(x)|^2$ und $R = sum_(x < 0) |Psi(x)|^2$ nach dem Stoß lässt sich der Übergang von Transmission zu Reflexion quantitativ als Funktion von Stufenhöhe $V_0$, Paketbreite $sigma$ und Anfangsgeschwindigkeit $v_"gr" = planck k_0 \/ m$ auswerten.
]

#simulation("12_wellenpaket_labor.html", "1D-Wellenpaket- & Potential-Labor (Split-Step-Fourier)")[
  Erlebe die numerische Zeitentwicklung laufender Gauß-Wellenpakete in Echtzeit: Streuung an Potentialstufe und Rechteckbarriere inklusive live mitlaufendem Impulsraum $|tilde(psi)(k)|^2$ und $R\/T$-Auswertung, Tunnel-Oszillation in einer Doppelmulde sowie Quanten-Springen im linearen Gravitationsfeld (*q-Bounce*).
]