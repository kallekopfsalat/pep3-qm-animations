#import "../template.typ": *

== Observablen und Operatoren

#intuition[
  In der klassischen Mechanik sind physikalische Größen wie Ort $arrow(x)(t)$, Impuls $arrow(p)(t)$ oder Energie $E(t)$ kontinuierliche reelle Funktionen auf dem Phasenraum, die zu jedem Zeitpunkt prinzipiell beliebig genau und unabhängig voneinander gemessen werden können.
  
  In der Quantenmechanik wird der Zustand eines Systems durch einen abstrakten normierten Vektor $ket(psi)$ im komplexen Hilbertraum beschrieben. Eine physikalische Messgröße (*Observable*) ist kein skalarer Funktionswert mehr, sondern wird durch einen *linearen, hermiteschen Operator* $op(A)$ repräsentiert. 
  
  Der Akt der Messung projiziert den Zustand des Systems auf einen der Eigenzustände des Operators. Das Messergebnis ist stets einer der reellen Eigenwerte. Liegt der Zustand vor der Messung als echte Superposition mehrerer Eigenzustände vor, streuen die einzelnen Messergebnisse statistisch um den Erwartungswert.
]

=== Messung des Impulses: Reiner Zustand vs. Wellenpaket
Um die Notwendigkeit von Operatoren in der Quantenmechanik zu verstehen, betrachten wir zwei komplementäre physikalische Ausgangssituationen für die Messung des Impulses an einem freien Teilchen:

+ *Fall 1: Reiner Impulseigenzustand $ket(k)$ (ebene De-Broglie-Welle)*
  Wir präparieren ein Teilchen im Zustand mit einer exakt scharfen Wellenzahl $k$:
  - Führen wir wiederholte, identische Experimente ($\# 1, \# 2, \# 3, \# 4, \# 5, dots$) an diesem Zustand durch, registriert der Impulsdetektor in jedem einzelnen Durchlauf *exakt denselben Wert* $p = planck k$:
    $ E(p) = expval(p) = planck k $
  - Die statistische Streuung verschwindet identisch:
    $ "Var"(p) = (Delta p)^2 = expval(p^2) - expval(p)^2 = (planck k)^2 - (planck k)^2 = 0 $
  - Der Impuls ist in diesem Zustand eine *scharf beobachtbare Größe* (deterministisches Messergebnis).

+ *Fall 2: Allgemeines Wellenpaket $ket(psi_"wp")$ (Superposition)*
  Wir präparieren ein räumlich lokalisiertes Wellenpaket mit einer gaußförmigen spektralen Amplitudenverteilung um die zentrale Wellenzahl $k_0$:
  $ braket(k, psi_"wp") = tilde(psi)(k) = N exp(- frac((k - k_0)^2, a^2)) $
  - Die Wahrscheinlichkeitsdichte im Impulsraum $P(k) = |tilde(psi)(k)|^2$ ist eine kontinuierliche Glockenkurve.
  - Führen wir wiederholte Messungen an identisch präparierten Wellenpaketen durch ($\# 1, \# 2, \# 3, dots$), streuen die einzelnen Messwerte statistisch um den Mittelwert $planck k_0$.
  - Der Erwartungswert (Mittelwert über ein unendliches Messensemble) beträgt:
    $ expval(p) = integral_(-oo)^oo P(p) dot p d p = integral_(-oo)^oo |tilde(psi)(k)|^2 (planck k) d k = planck k_0 $
  - Da die einzelnen Messungen vom Mittelwert abweichen, ist die Varianz strikt positiv:
    $ "Var"(p) = expval(p^2) - expval(p)^2 != 0 $

#diagram(caption: "Messprozess und Eigenwertspektrum: Statistische Streuung bei einem Superpositionszustand (links) vs. scharfes Ergebnis bei einem Eigenzustand (rechts).", {
  import draw: *
  // Linke Seite: Superpositionszustand (Streuung)
  line((-0.2, 0), (4.4, 0), stroke: 1pt + black, mark: (end: ">"))
  content((4.4, -0.4), text(size: 8.5pt)[Experiment \#], anchor: "north-east", padding: 2pt, fill: white)
  line((0, -0.2), (0, 3.4), stroke: 1pt + black, mark: (end: ">"))
  content((-0.4, 3.4), text(size: 8.5pt)[Messwert $p$], anchor: "south-east", padding: 2pt, fill: white)
  
  // Erwartungswertlinie links (rot)
  line((0, 1.8), (4.2, 1.8), stroke: 1.2pt + rgb("c92a2a"))
  content((-0.3, 1.8), text(size: 8.5pt)[$expval(p) = planck k_0$], anchor: "east", padding: 2pt, fill: white)
  
  // Streuende Messpunkte (Kreuze)
  content((0.7, 1.3), text(size: 9pt)[$times$], anchor: "center")
  content((1.4, 2.3), text(size: 9pt)[$times$], anchor: "center")
  content((2.1, 1.7), text(size: 9pt)[$times$], anchor: "center")
  content((2.8, 2.2), text(size: 9pt)[$times$], anchor: "center")
  content((3.5, 1.4), text(size: 9pt)[$times$], anchor: "center")
  
  // Varianz-Klammer links
  line((4.3, 1.2), (4.3, 2.4), stroke: 0.8pt + rgb("c92a2a"), mark: (start: ">", end: ">"))
  content((4.5, 1.8), text(size: 8.5pt)[$Delta p != 0$], anchor: "west", padding: 2pt, fill: white)
  content((2.1, 3.1), text(size: 8.5pt)[*Superposition* $ket(psi_"wp")$], anchor: "south", padding: 2pt, fill: white)
  
  // Rechte Seite: Eigenzustand (Var = 0)
  line((7.2, 0), (11.8, 0), stroke: 1pt + black, mark: (end: ">"))
  content((11.8, -0.4), text(size: 8.5pt)[Experiment \#], anchor: "north-east", padding: 2pt, fill: white)
  line((7.4, -0.2), (7.4, 3.4), stroke: 1pt + black, mark: (end: ">"))
  content((7.0, 3.4), text(size: 8.5pt)[Messwert $p$], anchor: "south-east", padding: 2pt, fill: white)
  
  // Eigenwertlinie rechts (grün)
  line((7.4, 1.8), (11.6, 1.8), stroke: 1.2pt + rgb("2b8a3e"))
  content((7.1, 1.8), text(size: 8.5pt)[$p = planck k$], anchor: "east", padding: 2pt, fill: white)
  
  // Scharfe Messpunkte exakt auf der Linie
  content((8.1, 1.8), text(size: 9pt)[$times$], anchor: "center")
  content((8.8, 1.8), text(size: 9pt)[$times$], anchor: "center")
  content((9.5, 1.8), text(size: 9pt)[$times$], anchor: "center")
  content((10.2, 1.8), text(size: 9pt)[$times$], anchor: "center")
  content((10.9, 1.8), text(size: 9pt)[$times$], anchor: "center")
  
  content((9.5, 3.1), text(size: 8.5pt)[*Eigenzustand* $ket(k)$ ($"Var" = 0$)], anchor: "south", padding: 2pt, fill: white)
})

=== Der Impulsoperator und sein Erwartungswert
Um den statistischen Mittelwert einer Messung direkt aus dem Zustandsvektor zu gewinnen, führen wir den *Impulsoperator* $op(p)$ über seine Wirkung auf die Basisvektoren des Impulsraums ein:
$ op(p) ket(k) = planck k ket(k) $
Der Operator $op(p)$ wirkt auf den Zustand $ket(k)$, indem er ihn mit der reellen Zahl $p = planck k$ multipliziert.

#herleitung(title: "Erwartungswert als quantenmechanisches Matrixelement")[
  Wir zeigen nun explizit, dass der statistische Mittelwert des Impulses formidentisch mit dem quantenmechanischen Sandwich-Produkt $braket(psi, op(p) psi)$ ist:
  
  + Wir entwickeln den Ket-Zustand $ket(psi)$ und den Bra-Zustand $bra(psi)$ in der kontinuierlichen Impulsbasis:
    $ ket(psi) = integral_(-oo)^oo d k' tilde(psi)(k') ket(k'), wide bra(psi) = integral_(-oo)^oo d k tilde(psi)^*(k) bra(k) $
  
  + Wir wenden den Impulsoperator $op(p)$ auf den Ket-Zustand an:
    $ op(p) ket(psi) = op(p) integral_(-oo)^oo d k' tilde(psi)(k') ket(k') = integral_(-oo)^oo d k' tilde(psi)(k') [ op(p) ket(k') ] = integral_(-oo)^oo d k' tilde(psi)(k') (planck k') ket(k') $
  
  + Wir bilden das Skalarprodukt mit dem Bra-Zustand $bra(psi)$:
    $ braket(psi, op(p) psi) &= integral_(-oo)^oo d k tilde(psi)^*(k) bra(k) dot [ integral_(-oo)^oo d k' tilde(psi)(k') (planck k') ket(k') ] \
      &= integral_(-oo)^oo d k integral_(-oo)^oo d k' tilde(psi)^*(k) tilde(psi)(k') (planck k') braket(k, k') $
  
  + Unter Ausnutzung der Orthonormalitätsrelation der kontinuierlichen Basis $braket(k, k') = delta(k - k')$ kollabiert das innere Integral über $k'$:
    $ braket(psi, op(p) psi) = integral_(-oo)^oo d k tilde(psi)^*(k) tilde(psi)(k) (planck k) = integral_(-oo)^oo d k |tilde(psi)(k)|^2 (planck k) $
  
  + Nach der Bornschen Interpretation entspricht $|tilde(psi)(k)|^2 d k$ der Wahrscheinlichkeitsdichte $P(p) d p$. Damit gilt exakt:
    $ braket(psi, op(p) psi) = integral_(-oo)^oo P(p) dot p d p = expval(p) $
]

=== Das quantenmechanische Eigenwertproblem
Wir verallgemeinern diese Struktur nun auf beliebige physikalische Messgrößen:

#definition(title: "Eigenwertgleichung für Observable")[
  Sei $A$ eine messbare physikalische Größe (Observable). Ihr wird im Hilbertraum ein linearer Operator $op(A)$ zugeordnet.
  Ein Zustand $ket(alpha)$ heißt *Eigenzustand* von $op(A)$ zum *Eigenwert* $a$, wenn die fundamentale Eigenwertgleichung erfüllt ist:
  $ op(A) ket(alpha) = a ket(alpha) $
  In Analogie zu Eigenvektoren und Eigenwerten einer quadratischen Matrix in der linearen Algebra ändert die Anwendung des Operators auf einen Eigenzustand dessen Richtung im Hilbertraum nicht; der Zustand wird lediglich mit dem Skalar $a$ skaliert.
]

#herleitung(title: "Verschwinden der Varianz für Eigenzustände")[
  Befindet sich ein Quantensystem in einem normierten Eigenzustand $ket(alpha)$ mit $braket(alpha, alpha) = 1$, so gilt:
  + *Erwartungswert:*
    $ expval(A) = braket(alpha, op(A) alpha) = braket(alpha, a alpha) = a braket(alpha, alpha) = a $
  + *Erwartungswert des Quadrats:*
    $ op(A)^2 ket(alpha) = op(A) [ op(A) ket(alpha) ] = op(A) [ a ket(alpha) ] = a [ op(A) ket(alpha) ] = a^2 ket(alpha) $
    $ expval(A^2) = braket(alpha, op(A)^2 alpha) = a^2 braket(alpha, alpha) = a^2 $
  + *Varianz (mittlere quadratische Schwankung):*
    $ (Delta A)^2 = "Var"(A) = expval(A^2) - expval(A)^2 = a^2 - a^2 = 0 $
]

*Physikalische Konsequenz:*
Wenn $ket(alpha)$ ein Eigenzustand zum Operator $op(A)$ ist, dann ergibt jede Messung der entsprechenden Observablen (z. B. Impuls, Drehimpuls, Energie) *immer denselben Wert* $a$. Das System befindet sich in einem Zustand, in dem die Messgröße frei von statistischen Quantenfluktuationen ist:
$ "Var"(A) = 0 = expval(A^2) - expval(A)^2 $

=== Mathematische Eigenschaften hermitescher Operatoren
Da Messwerte physikalischer Größen reelle Laborwerte sein müssen ($a in RR$), dürfen in der Quantenmechanik ausschließlich solche Operatoren als physikalische Observablen fungieren, deren Eigenwerte strikt reell sind. Dies führt auf die Klasse der *hermiteschen (selbstadjungierten) Operatoren*:

#definition(title: "Hermitescher Operator")[
  Ein linearer Operator $op(A)$ heißt hermitesch, wenn für beliebige Zustände $ket(phi.alt)$ und $ket(psi)$ im Definitionsbereich gilt:
  $ braket(phi.alt, op(A) psi) = braket(op(A) phi.alt, psi) quad <-> quad op(A)^dagger = op(A) $
]

Daraus folgen fundamentale Theoreme der linearen Operatortheorie:
+ *Reelle Eigenwerte:*
  Sei $op(A) ket(a) = a ket(a)$. Aus der Hermitizität folgt:
  $ a = braket(a, op(A) a) = braket(op(A) a, a) = (braket(a, op(A) a))^* = a^* arrow.r a in RR $
+ *Orthogonalität der Eigenzustände:*
  Seien $ket(a_1)$ und $ket(a_2)$ zwei Eigenzustände zu unterschiedlichen Eigenwerten $a_1 != a_2$:
  $ a_2 braket(a_1, a_2) = braket(a_1, op(A) a_2) = braket(op(A) a_1, a_2) = a_1^* braket(a_1, a_2) = a_1 braket(a_1, a_2) $
  $ (a_1 - a_2) braket(a_1, a_2) = 0 $
  Da nach Voraussetzung $a_1 - a_2 != 0$ gilt, folgt zwingend:
  $ braket(a_1, a_2) = 0 $
  Eigenzustände zu verschiedenen Eigenwerten eines hermiteschen Operators stehen senkrecht aufeinander!
+ *Vollständigkeit (Spektralsatz):*
  Die Eigenzustände bilden eine vollständige Orthonormalbasis des Hilbertraums:
  $ op(bb(1)) = sum_n ketbra(a_n, a_n) quad "bzw." quad op(bb(1)) = integral d a ketbra(a, a) $

#line(length: 100%, stroke: 0.5pt + luma(180))

== Orts- und Impulsdarstellung

#intuition[
  Ein quantenmechanischer Zustand $ket(psi)$ existiert als geometrisches Objekt im abstrakten Hilbertraum – völlig unabhängig von der Wahl einer konkreten Basis. 
  
  Projiziert man diesen Vektor auf die kontinuierliche Ortsbasis $bra(x)$, erhält man die bekannte Schrödinger-Wellenfunktion $psi(x) = braket(x, psi)$ im Ortsraum. Projiziert man ihn auf die Impulsbasis $bra(p)$, erhält man die Impulswellenfunktion $tilde(psi)(p) = braket(p, psi)$. 
  
  Die beiden Darstellungen sind über eine kontinuierliche Fouriertransformation eineindeutig miteinander verknüpft. Je nachdem, in welcher Basis man rechnet, nehmen die Operatoren $op(x)$ und $op(p)$ völlig unterschiedliche Gestalten an: Sie treten entweder als simpler Multiplikationsoperator oder als räumlicher Differentialoperator auf.
]

=== Wirkung des Impulsoperators in Ortsdarstellung
Wir untersuchen nun, wie der abstrakte Impulsoperator $op(p)$ wirkt, wenn wir ihn in die Ortsbasis überführen:

#herleitung(title: "Herleitung des Impuls-Differentialoperators")[
  Wir betrachten das Matrixelement des Impulsoperators zwischen einem Ortseigenzustand $bra(x)$ und einem Impulseigenzustand $ket(k)$:
  + Da $ket(k)$ ein Eigenzustand von $op(p)$ mit Eigenwert $planck k$ ist:
    $ bra(x) op(p) ket(k) = bra(x) [ planck k ket(k) ] = planck k braket(x, k) $
  
  + Wir setzen die De-Broglie-Welle $braket(x, k) = frac(1, sqrt(2 pi)) e^(i k x)$ ein:
    $ bra(x) op(p) ket(k) = planck k dot frac(1, sqrt(2 pi)) e^(i k x) $
  
  + Der Faktor $k$ lässt sich durch eine partielle Ortsableitung nach $x$ erzeugen:
    $ frac(partial, partial x) ( frac(1, sqrt(2 pi)) e^(i k x) ) = i k dot frac(1, sqrt(2 pi)) e^(i k x) $
    Multiplikation beider Seiten mit $-i planck$ (wegen $(-i) dot i = 1$):
    $ -i planck frac(partial, partial x) ( frac(1, sqrt(2 pi)) e^(i k x) ) = planck k dot frac(1, sqrt(2 pi)) e^(i k x) $
  
  + Damit gilt für das Basiselement:
    $ bra(x) op(p) ket(k) = -i planck frac(partial, partial x) braket(x, k) $
  
  + Da sich jeder beliebige Zustand $ket(psi) = integral d k tilde(psi)(k) ket(k)$ als kontinuierliche Superposition schreiben lässt, folgt durch Vertauschung von Integration und Differentiation:
    $ bra(x) op(p) ket(psi) = -i planck frac(partial, partial x) braket(x, psi) = -i planck frac(partial, partial x) psi(x) $
]

*Übersicht der Operatordarstellungen:*
#definition(title: "Orts- und Impulsoperator in beiden Darstellungen")[
  #table(
    columns: (1.5fr, 2fr, 2fr),
    align: (left, left, left),
    stroke: 0.5pt + luma(150),
    fill: (col, row) => if row == 0 { luma(235) } else { white },
    [*Operator*], [*Ortsdarstellung* ($psi(x) = braket(x, psi)$)], [*Impulsdarstellung* ($tilde(psi)(p) = braket(p, psi)$)],
    [Ortsoperator $op(x)$], 
    [$op(x) psi(x) = x dot psi(x)$ \ (Multiplikation mit $x$)], 
    [$op(x) tilde(psi)(p) = i planck frac(partial, partial p) tilde(psi)(p)$ \ (Differentiation nach $p$)],
    
    [Impulsoperator $op(p)$], 
    [$op(p) psi(x) = -i planck frac(partial, partial x) psi(x)$ \ (Differentiation nach $x$)], 
    [$op(p) tilde(psi)(p) = p dot tilde(psi)(p)$ \ (Multiplikation mit $p$)],
    
    [Kin. Energie $op(T) = frac(op(p)^2, 2m)$], 
    [$op(T) = - frac(planck^2, 2m) frac(partial^2, partial x^2)$], 
    [$op(T) = frac(p^2, 2m)$]
  )
]

#callout("Praxishilfe: Basiswechsel, Heimspiel-Basis und Umgang mit Integralen", rgb("#2b6cb0"))[
  - *Warum in eine kontinuierliche Orts- oder Impulsbasis wechseln, wenn eine diskrete Eigenbasis existiert?*
    Auch wenn eine diskrete Basis von Energieeigenzuständen $ket(n)$ für Zeitentwicklungen äußerst praktisch ist, besitzt jeder Operator seine eigene *„Heimspiel-Basis“*, in der er nicht als komplizierte Ableitung, sondern als bloße Multiplikation wirkt: Im Ortsraum wird $op(x)$ (bzw. $V(op(x))$) einfach zur Zahl $x$ (bzw. $V(x)$), während im Impulsraum $op(p)^2$ und $op(E)_"kin"$ auf reine Multiplikation mit $planck^2 k^2$ bzw. $frac(planck^2 k^2, 2m)$ schrumpfen. Erst die Auswertung in dieser jeweiligen Heimspiel-Basis liefert die konkreten Zahlenwerte von Matrixelementen und Erwartungswerten, mit denen man anschließend bequem in der diskreten Basis weiterrechnen kann.
  - *Zustand $ket(0)$ vs. Wellenfunktion $psi_0 (x)$ – und warum kein Doppelintegral entsteht:*
    Man sollte sauber zwischen dem abstrakten Zustandsvektor $ket(0) = integral_(-oo)^oo d x' psi_0 (x') ket(x')$ und seiner *Ortswellenfunktion* $psi_0 (x) = braket(x, 0)$ (die selbst bereits ausgewertet ist und kein Integral mehr trägt) unterscheiden. Für die Impulswellenfunktion $tilde(psi)_0 (k) = braket(k, 0)$ wendet man die Fourier-Transformation daher genau *einmal* auf die fertige Funktion $psi_0 (x)$ an – es bleibt bei *einem einzigen Integral* über $x$ (bzw. $x'$). Tauchen beim formalen Einschieben von Vollständigkeitsrelationen dennoch zwei kontinuierliche Variablen $x$ und $x'$ auf, kollabiert das überzählige Integral unmittelbar mithilfe der Orthonormalitätsrelation $braket(x, x') = delta(x - x')$ (genau wie oben in der Herleitung für $braket(k, k') = delta(k - k')$). Berechnet man einen Erwartungswert $bra(n) op(A) ket(n)$ direkt in der Heimspiel-Basis von $op(A)$, bleibt von vornherein nur ein einziges Integral über $x$ oder $k$ stehen.
]

=== Der kanonische Kommutator und die Unschärferelation
Da die Operatoren $op(x)$ und $op(p)$ in Ortsdarstellung aus Multiplikation und Ableitung bestehen, untersuchen wir ihre Vertauschbarkeit:

#herleitung(title: "Berechnung des Kommutators [x, p]")[
  Wir wenden den Kommutator $[op(x), op(p)] = op(x) op(p) - op(p) op(x)$ auf eine beliebige Testfunktion $psi(x)$ an:
  $ [op(x), op(p)] psi(x) = op(x) ( op(p) psi(x) ) - op(p) ( op(x) psi(x) ) $
  
  + Erster Summand:
    $ op(x) ( -i planck frac(d psi, d x) ) = -i planck x frac(d psi, d x) $
  
  + Zweiter Summand (unter Anwendung der Produktregel):
    $ op(p) ( x psi(x) ) = -i planck frac(d, d x) ( x psi(x) ) = -i planck [ 1 dot psi(x) + x frac(d psi, d x) ] = -i planck psi(x) - i planck x frac(d psi, d x) $
  
  + Differenz beider Terme:
    $ [op(x), op(p)] psi(x) = [ -i planck x frac(d psi, d x) ] - [ -i planck psi(x) - i planck x frac(d psi, d x) ] = + i planck psi(x) $
  
  Da dies für jede beliebige differenzierbare Funktion $psi(x)$ gilt, folgt die fundamentale Operatoridentität:
  $ [op(x), op(p)] = i planck op(bb(1)) $
]

*Physikalische Konsequenz:*
Zwei Operatoren, die nicht miteinander vertauschbar sind ($[op(A), op(B)] != 0$), besitzen keine gemeinsame Basis aus Eigenzuständen. Eine Messung von $op(A)$ verändert unvermeidbar die Wahrscheinlichkeitsverteilung von $op(B)$. Nach dem verallgemeinerten Unschärfetheorem von Robertson folgt unmittelbar die Heisenbergsche Unschärferelation:
$ Delta x dot Delta p >= 1/2 |expval([op(x), op(p)])| = frac(planck, 2) $

#diagram(caption: "Zusammenhang zwischen abstraktem Hilbertraum, Ortsdarstellung und Impulsdarstellung mit den jeweiligen Operatorgestalten.", {
  import draw: *
  // Kasten Oben: Abstrakter Hilbertraum
  rect((-1.8, 1.8), (3.8, 3.4), stroke: 1.2pt + rgb("1c499c"), fill: rgb("e7f5ff"))
  content((1.0, 2.9), text(size: 8.5pt)[*Abstrakter Hilbertraum* $cal(H)$], anchor: "center")
  content((1.0, 2.3), text(size: 8.5pt)[Zustandsvektor $ket(psi)$, Operatoren $op(x), op(p), op(H)$], anchor: "center")
  
  // Kasten Unten Links: Ortsdarstellung
  rect((-5.5, -2.4), (-1.2, -0.6), stroke: 1.2pt + rgb("c92a2a"), fill: rgb("fff5f5"))
  content((-3.35, -1.0), text(size: 8.5pt)[*Ortsdarstellung*], anchor: "center")
  content((-3.35, -1.5), text(size: 8.5pt)[$psi(x) = braket(x, psi)$], anchor: "center")
  content((-3.35, -2.0), text(size: 8.5pt)[$op(x) -> x, quad op(p) -> -i planck partial / (partial x)$], anchor: "center")
  
  // Kasten Unten Rechts: Impulsdarstellung
  rect((3.2, -2.4), (7.5, -0.6), stroke: 1.2pt + rgb("2b8a3e"), fill: rgb("f4fce3"))
  content((5.35, -1.0), text(size: 8.5pt)[*Impulsdarstellung*], anchor: "center")
  content((5.35, -1.5), text(size: 8.5pt)[$tilde(psi)(p) = braket(p, psi)$], anchor: "center")
  content((5.35, -2.0), text(size: 8.5pt)[$op(p) -> p, quad op(x) -> i planck partial / (partial p)$], anchor: "center")
  
  // Projektionspfeile von oben nach unten
  line((-0.4, 1.8), (-2.4, -0.6), stroke: 1pt + luma(100), mark: (end: ">"))
  content((-1.8, 0.7), text(size: 8.5pt)[Projektion $bra(x)$], anchor: "east", padding: 2pt, fill: white)
  
  line((2.4, 1.8), (4.4, -0.6), stroke: 1pt + luma(100), mark: (end: ">"))
  content((3.8, 0.7), text(size: 8.5pt)[Projektion $bra(p)$], anchor: "west", padding: 2pt, fill: white)
  
  // Fouriertransformations-Doppelpfeil unten
  line((-1.2, -1.5), (3.2, -1.5), stroke: 1.4pt + rgb("1c499c"), mark: (start: ">", end: ">"))
  content((1.0, -1.1), align(center, text(size: 8pt)[Fourier-Transformation \ $cal(F)$]), anchor: "south", padding: 2pt, fill: white)
  content((1.0, -1.9), align(center, text(size: 8pt)[Kernel: \ $braket(x, p) = frac(1, sqrt(2 pi planck)) e^((i p x) / planck)$]), anchor: "north", padding: 2pt, fill: white)
})

=== Der Drehimpulsoperator
Über das klassische Korrespondenzprinzip wird der quantenmechanische Drehimpulsoperator definiert:
$ arrow(L) = arrow(x) times arrow(p) quad arrow.r quad op(arrow(L)) = op(arrow(x)) times op(arrow(p)) $

In Ortsdarstellung mit $op(arrow(p)) = -i planck arrow(nabla)$ lauten die kartesischen Komponenten:
$ op(L)_x = -i planck (y frac(partial, partial z) - z frac(partial, partial y)), quad op(L)_y = -i planck (z frac(partial, partial x) - x frac(partial, partial z)), quad op(L)_z = -i planck (x frac(partial, partial y) - y frac(partial, partial x)) $

In Kugelkoordinaten $(r, theta, phi.alt)$ nimmt die $z$-Komponente eine besonders prägnante Gestalt an:
$ op(L)_z = -i planck frac(partial, partial phi.alt) $
Die gemeinsamen Eigenzustände von $op(arrow(L))^2$ und $op(L)_z$ sind die *Kugelflächenfunktionen* $Y_l^m(theta, phi.alt) = braket(theta\, phi.alt, l\, m)$:
$ op(L)_z ket(l\, m) = m planck ket(l\, m) quad (m in {-l, -l+1, dots, +l}) $
$ op(arrow(L))^2 ket(l\, m) = l(l + 1) planck^2 ket(l\, m) quad (l in {0, 1, 2, dots}) $
Der Drehimpulsbetrag und seine Projektion auf eine frei wählbare Quantisierungsachse ($z$-Achse) sind somit diskret gequantelte Observable.

#line(length: 100%, stroke: 0.5pt + luma(180))

== Die Schrödingergleichung und Zeitentwicklung

#intuition[
  Wie entwickelt sich ein quantenmechanischer Zustand in der Zeit?
  
  In der klassischen Mechanik bestimmt die Hamilton-Funktion $H(arrow(x), arrow(p))$ über die kanonischen Gleichungen die Bahnen im Phasenraum. In der Quantenmechanik wird die Hamilton-Funktion zum *Hamilton-Operator* $op(H)$. 
  
  Die *zeitabhängige Schrödingergleichung* ist die fundamentale dynamische Bewegungsgleichung der nichtrelativistischen Quantenphysik: Sie postuliert, dass die Zeitableitung des Zustandsvektors proportional zur Wirkung des Hamilton-Operators auf diesen Zustand ist. 
  
  Für zeitinvariante Potentiale zerfällt die Dynamik über einen Separationsansatz in stationäre Schwingungsmoden: Die *zeitunabhängige Schrödingergleichung* bestimmt die räumlichen Energieeigenfunktionen, während die zeitliche Entwicklung eines jeden Eigenzustands aus einer harmonischen Phasendrehung $e^(-i E t / planck)$ besteht.
]

=== Motivation aus der Dispersion freier Materiewellen
Wir motivieren die Gestalt des Hamilton-Operators zunächst für ein freies Teilchen:
$ H = frac(p^2, 2m) quad limits(arrow.r)^(p -> op(p)) quad op(H) = frac(op(p)^2, 2m) $

Wenden wir $op(H)$ auf einen Impulseigenzustand $ket(k)$ an:
$ op(H) ket(k) = frac(1, 2m) op(p) [ op(p) ket(k) ] = frac(planck^2 k^2, 2m) ket(k) = planck omega_"dB" ket(k) $
Projizieren wir diesen Ausdruck in die Ortsbasis und betrachten die zeitabhängige ebene De-Broglie-Welle $Psi(x, t) = frac(1, sqrt(2 pi)) e^(i (k x - omega_"dB" t))$:
$ bra(x) op(H) ket(k) = frac(planck^2 k^2, 2m) braket(x, k) = planck omega_"dB" dot frac(1, sqrt(2 pi)) e^(i (k x - omega_"dB" t)) $

Differenzieren wir die Wellenfunktion partiell nach der Zeit $t$:
$ frac(partial, partial t) e^(i (k x - omega_"dB" t)) = -i omega_"dB" e^(i (k x - omega_"dB" t)) $
Multiplikation mit $i planck$ (wegen $i dot (-i) = 1$) ergibt:
$ i planck frac(partial, partial t) e^(i (k x - omega_"dB" t)) = planck omega_"dB" e^(i (k x - omega_"dB" t)) $

Durch direkten Koeffizientenvergleich verbindet sich die Energie mit der Zeitableitung:
$ bra(x) op(H) ket(k) = i planck frac(partial, partial t) bra(x) ket(k) $

=== Die allgemeine Operatorgleichung
Für ein Teilchen in einem äußeren konservativen Potentialfeld $V(arrow(x))$ setzt sich die klassische Gesamtenergie aus kinetischer und potentieller Energie zusammen:
$ H = T + V = frac(arrow(p)^2, 2m) + V(arrow(x)) $

Durch Ersetzung der klassischen Größen durch ihre quantenmechanischen Operatoren erhalten wir den Hamilton-Operator:
$ op(H) = frac(op(arrow(p))^2, 2m) + V(op(arrow(x))) $

#definition(title: "Zeitabhängige Schrödingergleichung als Operatorgleichung")[
  Die Zeitentwicklung eines beliebigen quantenmechanischen Zustandsvektors $ket(psi(t))$ im Hilbertraum wird beschrieben durch die Operator-Differentialgleichung:
  $ i planck frac(partial, partial t) ket(psi(t)) = op(H) ket(psi(t)) $
]

*Übergang zur Ortsdarstellung:*
Um von dieser abstrakten Hilbertraum-Gleichung zur partiellen Differentialgleichung für die Wellenfunktion zu gelangen, projizieren wir die Gleichung von links mit dem Ortseigenzustand $bra(arrow(x))$. Dadurch geht der Zustandsvektor $ket(psi(t))$ in die ortsabhängige Wellenfunktion $Psi(arrow(x), t) = braket(arrow(x), psi(t))$ über, und der Potentialoperator $op(V) = V(op(arrow(x)))$ wird einfach zur Multiplikation mit der Funktion $V(arrow(x))$ (da $bra(arrow(x)) V(op(arrow(x))) ket(psi(t)) = V(arrow(x)) Psi(arrow(x), t)$).

Wie wir in Abschnitt 3.2.1 gesehen haben, übersetzt sich der Impulsoperator deshalb in eine räumliche Ableitung, weil seine Wirkung exakt auf ebene De-Broglie-Wellen $braket(x, k) prop e^(i k x)$ abgestimmt ist: Einmaliges Ableiten nach $x$ holt den Faktor $i k$ aus dem Exponenten, und die anschließende Multiplikation mit $-i planck$ korrigiert wegen $(-i) dot i = 1$ den Vorfaktor genau auf den Impuls $planck k$ – eine Eigenschaft, die sich per Superposition auf beliebige Wellenfunktionen überträgt. In drei Raumdimensionen wirkt diese Regel für jede Koordinate getrennt und liefert den Nabla-Operator:
$ op(arrow(p)) -> -i planck arrow(nabla) = -i planck vec(partial_x, partial_y, partial_z) $
Wendet man ihn für den Term der kinetischen Energie $op(arrow(p))^2 \/ (2m)$ zweimal hintereinander an, sorgt $(-i)^2 = -1$ für das charakteristische Minuszeichen, während das Skalarprodukt $arrow(nabla) dot arrow(nabla) = partial_x^2 + partial_y^2 + partial_z^2 = Delta$ den Laplace-Operator ergibt:
$ op(arrow(p))^2 -> (-i planck arrow(nabla))^2 = - planck^2 arrow(nabla)^2 = - planck^2 Delta quad ("Laplace-Operator") $
Damit erhalten wir die zeitabhängige Schrödingergleichung in Ortsdarstellung:
$ i planck frac(partial, partial t) Psi(arrow(x), t) = [ - frac(planck^2, 2m) Delta + V(arrow(x)) ] Psi(arrow(x), t) $

=== Der Separationsansatz und die zeitunabhängige Schrödingergleichung
Ist das äußere Potentialfeld zeitunabhängig ($V(arrow(x), t) = V(arrow(x))$), lässt sich die zeitabhängige Schrödingergleichung durch einen Produktansatz (Separation der Variablen) exakt entkoppeln:
$ Psi(arrow(x), t) = psi(arrow(x)) dot f(t) $

#herleitung(title: "Separation in Orts- und Zeitanteil")[
  Einsetzen des Ansatzes in die zeitabhängige Schrödingergleichung liefert:
  $ i planck psi(arrow(x)) frac(d f(t), d t) = [ op(H) psi(arrow(x)) ] f(t) $
  Division beider Seiten durch $psi(arrow(x)) f(t)$ trennt die Variablen vollständig:
  $ frac(i planck, f(t)) frac(d f(t), d t) = frac(op(H) psi(arrow(x)), psi(arrow(x))) $
  
  Da die linke Seite ausschließlich von der Zeit $t$ und die rechte Seite ausschließlich vom Ort $arrow(x)$ abhängt, können beide Seiten für beliebige Orte und Zeiten nur dann identisch sein, wenn sie gleich einer gemeinsamen reellen Konstante $E$ (der Gesamtenergie) sind:
  
  + *Zeitgleichung:*
    $ frac(i planck, f(t)) frac(d f(t), d t) = E quad arrow.r quad frac(d f(t), d t) = - frac(i E, planck) f(t) $
    Integration liefert den harmonischen Phasenfaktor:
    $ f(t) = e^(-i frac(E, planck) t) $
  
  + *Ortsgleichung (Zeitunabhängige Schrödingergleichung):*
    $ op(H) psi(arrow(x)) = E psi(arrow(x)) $
    In Ortsdarstellung lautet dies:
    $ - frac(planck^2, 2m) Delta psi(arrow(x)) + V(arrow(x)) psi(arrow(x)) = E psi(arrow(x)) $
]

*Eigenschaften stationärer Zustände:*
Ein Zustand, der die zeitunabhängige Schrödingergleichung zum Energieeigenwert $E$ löst ($op(H) ket(psi_E) = E ket(psi_E)$), heißt *stationärer Zustand*.
- Seine Zeitentwicklung besteht ausschließlich in einer globalen Phasendrehung:
  $ ket(psi_E(t)) = e^(-i frac(E, planck) t) ket(psi_E(0)) $
- Die Aufenthaltswahrscheinlichkeitsdichte im Raum ist strikt zeitunabhängig:
  $ P(arrow(x), t) = |Psi_E(arrow(x), t)|^2 = |e^(-i frac(E, planck) t)|^2 dot |psi_E(arrow(x))|^2 = 1 dot |psi_E(arrow(x))|^2 = |psi_E(arrow(x))|^2 = "const"(t) $
- *Allgemeine Zeitentwicklung:* Ein beliebiger Anfangszustand $ket(psi(0))$ wird nach den Energieeigenzuständen $ket(n)$ entwickelt ($ket(psi(0)) = sum_n c_n ket(n)$ mit $c_n = braket(n, psi(0))$). Seine dynamische Evolution ist die kohärente Interferenz aller Moden:
  $ ket(psi(t)) = sum_n c_n e^(-i frac(E_n, planck) t) ket(n) $

#line(length: 100%, stroke: 0.5pt + luma(180))

#uebung(title: "Bezug zu Blatt 07")[
  Die hergeleitete Schrödingergleichung und das Konzept der Energieeigenwerte finden ihre direkte Anwendung in Aufgabe 7.3 des Übungsblatts 07:

  *Aufgabe 7.3 (Zustände im Kastenpotential und beta-Carotin):*
  + *Modell und Hamilton-Operator:*
    Ein Teilchen der Masse $m$ ist in einem eindimensionalen Kasten der Breite $d$ perfekt eingeschlossen:
    $ V(x) = cases(0 & quad "für" 0 <= x <= d, oo & quad "sonst") $
    Im Kasteninneren ($V(x) = 0$) lautet der Hamilton-Operator in Ortsdarstellung:
    $ op(H) = frac(op(p)^2, 2m) = - frac(planck^2, 2m) frac(d^2, d x^2) $
    Die stationäre Schrödingergleichung lautet:
    $ - frac(planck^2, 2m) frac(d^2 psi_n(x), d x^2) = E_n psi_n(x) $

  + *Randbedingungen und Quantisierung:*
    Da das Teilchen das Gebiet außerhalb des Kastens mit unendlich hoher Potentialwand nicht betreten kann, muss die Aufenthaltswahrscheinlichkeit dort identisch verschwinden. Aus der Stetigkeit der Wellenfunktion folgen die Dirichlet-Randbedingungen:
    $ psi(0) = 0 quad "und" quad psi(d) = 0 $
    Mit dem allgemeinen trigonometrischen Ansatz $psi(x) = A sin(k x) + B cos(k x)$ erzwingt $psi(0) = 0$ sofort $B = 0$. Die Randbedingung am rechten Rand $psi(d) = A sin(k d) = 0$ führt auf die diskrete Wellenzahlquantisierung:
    $ k_n d = n pi quad arrow.r quad k_n = frac(n pi, d) quad (n in {1, 2, 3, dots}) $
    (Der Wert $n = 0$ scheidet aus, da dann $psi(x) equiv 0$ nicht normierbar wäre).

  + *Energieeigenwerte und Nullpunktsenergie:*
    Einsetzen von $k_n$ in die Eigenwertgleichung liefert das diskrete Energiespektrum:
    $ E_n = frac(planck^2 k_n^2, 2m) = frac(planck^2, 2m) (frac(n pi, d))^2 = frac(planck^2 pi^2, 2m d^2) n^2 = frac(h^2, 8 m d^2) n^2 $
    - Die Diskretisierung des kontinuierlichen Spektrums freier Teilchen wird rein durch die geometrischen Randbedingungen des endlichen Volumens erzwungen.
    - Der Grundzustand $n = 1$ besitzt eine strikt positive *Nullpunktsenergie*:
      $ E_1 = frac(planck^2 pi^2, 2m d^2) != 0 $
      Ein ruhendes Teilchen mit $E = 0$ würde die Heisenbergsche Unschärferelation verletzen, da dann sowohl der Ort ($Delta x <= d$) als auch der Impuls ($Delta p = 0$) scharf bekannt wären.

  + *Normierte Eigenfunktionen und Knotensatz:*
    Aus der Normierungsbedingung $integral_0^d |psi_n(x)|^2 d x = |A|^2 dot d / 2 = 1$ folgt die ortsabhängige Wellenfunktion:
    $ psi_n(x) = braket(x, n) = sqrt(frac(2, d)) sin(frac(n pi, d) x) $
    Die Anzahl der Nullstellen (Knoten) der Wellenfunktion im offenen Intervall $(0, d)$ beträgt exakt $n - 1$:
    - $n = 1$ (Grundzustand): $0$ Knoten (reiner Bauch in der Mitte).
    - $n = 2$ (1. angeregter Zustand): $1$ Knoten bei $x = d / 2$.
    - $n = 3$ (2. angeregter Zustand): $2$ Knoten bei $x = d / 3$ und $x = (2 d) / 3$.

  + *Anwendung auf konjugierte Moleküle ($beta$-Carotin vs. Butadien):*
    In langgestreckten konjugierten Polyenen können sich die delokalisierten $pi$-Elektronen näherungsweise frei entlang des Kohlenstoffgerüsts bewegen. Als Kastenbreite gilt $d = (N + 1) times 0.14 thin "nm"$, wobei $N$ die Anzahl der konjugierten Doppelbindungen ist:
    - Für ein freies Elektron beträgt der universelle Skalierungsfaktor:
      $ cal(E) = frac(pi^2 planck^2, 2 m_e) approx 0.38 thin "eV nm"^2 $
      sodass die Energieniveaus der Formel $E_n = cal(E) dot (n / d)^2$ gehorchen.
    - *$beta$-Carotin ($N = 11$, $d = 12 times 0.14 thin "nm" = 1.68 thin "nm"$):*
      $E_1 approx 0.135 thin "eV"$, $E_2 approx 0.539 thin "eV"$, $E_3 approx 1.21 thin "eV"$, $E_4 approx 2.15 thin "eV"$, $E_5 approx 3.37 thin "eV"$.
    - *Butadien ($N = 2$, $d = 3 times 0.14 thin "nm" = 0.42 thin "nm"$):*
      Da der Kasten viermal kürzer ist ($d_"Butadien" = d_beta / 4$), liegen alle Energieniveaus um den Faktor $4^2 = 16$ höher:
      $E_1 approx 2.15 thin "eV"$, $E_2 approx 8.62 thin "eV"$, $E_3 approx 19.4 thin "eV"$, $E_4 approx 34.5 thin "eV"$, $E_5 approx 53.9 thin "eV"$.
    - Dies erklärt quantenmechanisch unmittelbar die Farbigkeit von Farbstoffen: Mit wachsender Kettenlänge rücken die Energieniveaus enger zusammen, sodass die optische Absorptionskante vom ultravioletten Bereich (Butadien) in das sichtbare Spektrum (oranges $beta$-Carotin) wandert.
]