#import "../template.typ": *

== Materiewellen – Historische Herleitung von de Broglie

#intuition[
  Nachdem Albert Einstein 1905 gezeigt hatte, dass elektromagnetische Wellen Teilcheneigenschaften besitzen (Photonen mit Energie $E = h nu$ und Impuls $p = h / lambda$), stellte Louis de Broglie 1924 in seiner Dissertation eine kühne, symmetrische Hypothese auf:
  
  Wenn Licht, das traditionell als Welle galt, Teilchencharakter aufweist, dann müssen massive Teilchen der Materie (wie Elektronen, Atome oder Moleküle), die traditionell als klassische Massepunkte galten, ebenso Welleneigenschaften besitzen.
  
  Jedem bewegten materiellen Teilchen ist eine *Materiewelle* (De-Broglie-Welle) zugeordnet. Der scheinbare Widerspruch zwischen lokalisiertem Teilchen und ausgedehnter Welle löst sich auf, wenn man erkennt, dass die klassische Punktmechanik lediglich der Grenzfall extrem kleiner Wellenlängen ist.
]

=== Die Originalherleitung: Drei Säulen von Einstein
Auf den Vorlesungsfolien (Folie 2.1) wird de Broglies historische Deduktion als Verknüpfung dreier fundamentaler Prinzipien von Albert Einstein rekonstruiert (*"3 mal Einstein"*):
+ *Plancksches/Einsteinsches Quantenpostulat:*
  Jedem periodischen Prozess der Frequenz $nu_0$ ist eine Energie $E = h nu_0$ zugeordnet.
+ *Äquivalenz von Masse und Energie (Spezielle Relativitätstheorie):*
  Ein ruhendes Teilchen der Ruhemasse $m_0$ besitzt die Ruheenergie $E_0 = m_0 c^2$.
+ *Lorentz-Transformation und Zeitdilatation:*
  Uhren und Frequenzen transformieren sich beim Übergang zwischen relativ zueinander bewegten Inertialsystemen gemäß der Lorentz-Transformation.

De Broglie ging von der Vorstellung aus, dass ein ruhendes Teilchen eine innere periodische Erscheinung der Eigenfrequenz $nu_0$ besitzt (eine Art innere Uhr):
$ nu_0 = (m_0 c^2) / h $
Im Ruhesystem des Teilchens wird diese Schwingung durch eine zeitabhängige komplexe Phase beschrieben:
$ e^(-i 2 pi nu_0 t') $

Betrachten wir das Teilchen nun aus einem Laborsystem, in dem es sich mit konstanter Geschwindigkeit $arrow(v)$ entlang der $x$-Achse bewegt. Nach der Lorentz-Transformation für die Zeitkoordinate gilt:
$ t' = frac(t - frac(arrow(v) dot arrow(x), c^2), sqrt(1 - frac(|arrow(v)|^2, c^2))) $

Setzt man diese transformierte Eigenzeit $t'$ in die Phasenschwingung ein, transformiert sich das ruhende Phänomen in eine sich im Raum ausbreitende ebene Welle:
$ e^(-i 2 pi nu_0 t') = exp(-i 2 pi nu_0 frac(t - frac(arrow(v) dot arrow(x), c^2), sqrt(1 - frac(|arrow(v)|^2, c^2)))) = exp(-i (omega_"dB" t - arrow(k)_"dB" dot arrow(x))) $

Durch Koeffizientenvergleich identifiziert man unmittelbar die Kreisfrequenz $omega_"dB"$ und den Wellenvektor $arrow(k)_"dB"$ der De-Broglie-Welle:
$ omega_"dB" = frac(2 pi nu_0, sqrt(1 - frac(|arrow(v)|^2, c^2))) = frac(2 pi, h) frac(m_0 c^2, sqrt(1 - frac(|arrow(v)|^2, c^2))) = frac(E_"ges"^"rel", planck) $
$ arrow(k)_"dB" = frac(2 pi nu_0 arrow(v), c^2 sqrt(1 - frac(|arrow(v)|^2, c^2))) = frac(m_0 arrow(v), planck sqrt(1 - frac(|arrow(v)|^2, c^2))) = frac(arrow(p)^"rel", planck) $

#definition(title: "De-Broglie-Beziehung")[
  Jedem Teilchen mit dem relativistischen Impuls $arrow(p)$ ist eine Materiewelle mit dem Wellenvektor $arrow(k)_"dB"$ und der Wellenlänge $lambda_"dB"$ zugeordnet:
  $ arrow(p) = planck arrow(k)_"dB" $
  $ lambda_"dB" = (2 pi) / (|arrow(k)_"dB"|) = h / p = h / (m v) $
  Die De-Broglie-Wellenlänge ist streng umgekehrt proportional zum Impuls des Teilchens.
]

=== Der nichtrelativistische Grenzfall ($v << c$)
Für atomphysikalische Experimente und thermische Teilchen gilt typischerweise $v << c$. Mittels Taylor-Reihenentwicklung des Lorentz-Faktors:
$ frac(1, sqrt(1 - x)) = 1 + 1/2 x + 3/8 x^2 + dots quad (x << 1) $
entwickeln wir die relativistische Energie und den Wellenvektor bis zur ersten Ordnung in $|arrow(v)|^2 / c^2$:
$ E_"ges"^"rel" = frac(m_0 c^2, sqrt(1 - frac(|arrow(v)|^2, c^2))) approx m_0 c^2 + 1/2 m_0 |arrow(v)|^2 $
$ planck arrow(k)_"dB" approx m_0 arrow(v) = arrow(p) $

Die vollständige Materiewelle eines sich frei bewegenden massiven Teilchens lautet damit:
$ psi(arrow(x), t) = exp(-i (omega_"dB" t - arrow(k)_"dB" dot arrow(x))) = exp(-i frac(m_0 c^2, planck) t) dot exp(-i (frac(m_0 |arrow(v)|^2, 2 planck) t - frac(m_0 arrow(v), planck) dot arrow(x))) $

*Physikalische Bedeutung der Ruhemasse-Phase:*
Der Phasenfaktor $exp(-i frac(m_0 c^2, planck) t)$ schwingt mit der unvorstellbar hohen Frequenz $omega_0 = (m_0 c^2) / planck$. Da dieser Faktor ortsunabhängig ist und für alle Zustände eines freien Teilchens identisch auftritt, wirkt er in nichtrelativistischen quantenmechanischen Prozessen als *reine globale Phase* und hat keinen Einfluss auf messbare Wahrscheinlichkeitsdichten $|psi(arrow(x), t)|^2$. 

Für die nichtrelativistische Quantenmechanik genügt daher die Beschreibung bezüglich der kinetischen Energie $E = p^2 / (2m) = (planck^2 k^2) / (2m)$:
$ psi(arrow(x), t) = exp(i (arrow(k) dot arrow(x) - omega t)) quad "mit" quad omega = frac(planck k^2, 2m) $

=== Dispersionsrelation: Materiewelle vs. Photon
Der funktionale Zusammenhang $omega(arrow(k))$ zwischen Frequenz und Wellenzahl heißt *Dispersionsrelation*:
- *Masseloses Teilchen (Photon / elektromagnetische Welle):*
  Wegen $E = p c = planck k c$ ist die Frequenz streng linear von der Wellenzahl abhängig:
  $ omega(k) = c k quad ("linear") $
- *Massives Teilchen (Materiewelle im nichtrelativistischen Grenzfall):*
  Wegen $E = p^2 / (2m) = (planck^2 k^2) / (2m)$ ist die Frequenz quadratisch von der Wellenzahl abhängig:
  $ omega(k) = frac(planck, 2m) |arrow(k)|^2 quad ("quadratisch") $

Im hochrelativistischen Limes ($p c >> m_0 c^2$) nähert sich die Dispersion des massiven Teilchens asymptotisch der linearen Photondispersion an ($E approx p c$).

#line(length: 100%, stroke: 0.5pt + luma(180))

== Wie sieht die Materiewelle aus?

#intuition[
  Eine ebene De-Broglie-Welle $psi(x,t) = e^(i (k x - omega t))$ ist eine komplexwertige Funktion. Sie kann experimentell nicht als direkt sichtbare mechanische Auslenkung wie eine Wasserwelle interpretiert werden.
  
  Ihr Realteil $cos(k x - omega t)$ und ihr Imaginärteil $sin(k x - omega t)$ sind um eine viertel Wellenlänge ($pi / 2$) gegeneinander verschoben. Die Spitze des komplexen Zeigers rotiert an jedem Punkt mit konstanter Länge $1$ in der Gaußschen Zahlenebene.
]

=== Mathematische Struktur und Momentaufnahme zur Zeit $t = 0$
Betrachten wir eine eindimensionale, sich in $+x$-Richtung ausbreitende Materiewelle:
$ psi(x, t) = e^(i (k_"dB" x - omega_"dB" t)) $
Zum festen Zeitpunkt $t = 0$ lautet die Ortsfunktion (Folie 2.2):
$ psi(x, 0) = e^(i k_"dB" x) = cos(k_"dB" x) + i sin(k_"dB" x) $
- *Realteil:* $Re{psi(x, 0)} = cos(k_"dB" x)$ (Kosinusschwingung, Maximum bei $x = 0$)
- *Imaginärteil:* $Im{psi(x, 0)} = sin(k_"dB" x)$ (Sinusschwingung, Nulldurchgang bei $x = 0$)
- *Betrag:* $|psi(x, 0)| = sqrt(cos^2(k_"dB" x) + sin^2(k_"dB" x)) = 1$ (vollkommen homogen über den gesamten Raum)

#diagram(caption: [Realteil und Imaginärteil einer ebenen De-Broglie-Welle zum Zeitpunkt $t = 0$ als Funktion des Ortes $x$.], {
  import draw: *
  // Koordinatenachsen
  line((-0.4, 0), (7.6, 0), stroke: 1pt + black, mark: (end: ">"))
  content((7.6, -0.35), text(size: 8.5pt)[Ort $x$], anchor: "north-east", padding: 2pt, fill: white)
  line((0, -2.4), (0, 2.7), stroke: 1pt + black, mark: (end: ">"))
  content((-0.3, 2.7), text(size: 8.5pt)[Amplitude], anchor: "south-east", padding: 2pt, fill: white)
  
  let pts-cos = range(0, 145).map(i => {
    let x = i * 0.05
    (x, 1.8 * calc.cos(x))
  })
  let pts-sin = range(0, 145).map(i => {
    let x = i * 0.05
    (x, 1.8 * calc.sin(x))
  })
  
  // Realteil: cos(x) (schwarz)
  line(..pts-cos, stroke: 1.8pt + black)
  content((0.35, 2.15), text(size: 8.5pt)[$Re{psi} = cos(k_"dB" x)$], anchor: "south-west", padding: 2pt, fill: white)
  
  // Imaginärteil: sin(x) (rot)
  line(..pts-sin, stroke: (thickness: 1.5pt, paint: rgb("c92a2a")))
  content((3.9, 2.15), text(size: 8.5pt, fill: rgb("c92a2a"))[$Im{psi} = sin(k_"dB" x)$], anchor: "south-west", padding: 2pt, fill: white)
  
  // Wellenlänge lambda_dB Kennzeichnung
  line((0, -2.1), (6.283, -2.1), stroke: 0.8pt + rgb("1c499c"), mark: (start: ">", end: ">"))
  content((3.14, -2.3), text(size: 8.5pt)[$lambda_"dB" = (2 pi) / k_"dB"$], anchor: "north", padding: 2pt, fill: white)
  
  // Nullstellen und Gittermarkierungen
  line((1.571, -0.15), (1.571, 0.15), stroke: 0.8pt + black)
  content((1.571, -0.35), text(size: 8.5pt)[$lambda / 4$], anchor: "north", padding: 2pt, fill: white)
  line((3.142, -0.15), (3.142, 0.15), stroke: 0.8pt + black)
  content((3.142, -0.35), text(size: 8.5pt)[$lambda / 2$], anchor: "north", padding: 2pt, fill: white)
  line((4.712, -0.15), (4.712, 0.15), stroke: 0.8pt + black)
  content((4.712, -0.35), text(size: 8.5pt)[$(3 lambda) / 4$], anchor: "north", padding: 2pt, fill: white)
  line((6.283, -0.15), (6.283, 0.15), stroke: 0.8pt + black)
  content((6.283, -0.35), text(size: 8.5pt)[$lambda$], anchor: "north", padding: 2pt, fill: white)
})

=== Phasen- vs. Gruppengeschwindigkeit
Verfolgt man die Bewegung der Welle in der Zeit, so muss man streng zwischen der Ausbreitung der Phasenfronten und der Bewegung des Teilchens (des Wellenpakets) unterscheiden:

#herleitung(title: "Phasengeschwindigkeit")[
  Die Phasengeschwindigkeit $v_"ph"$ ist die Geschwindigkeit, mit der sich eine Fläche konstanter Phase $phi.alt(x,t) = k_"dB" x - omega_"dB" t = "const"$ bewegt.
  
  Differenziert man die Phasenbedingung nach der Zeit:
  $ frac(d phi.alt, d t) = k_"dB" frac(d x, d t) - omega_"dB" = 0 quad arrow.r quad v_"ph" = frac(d x, d t) = frac(omega_"dB", k_"dB") $
  
  Setzt man die nichtrelativistischen Ausdrücke für kinetische Energie und Impuls ein:
  $ omega_"dB" = frac(E, planck) = frac(m v^2, 2 planck), quad k_"dB" = frac(p, planck) = frac(m v, planck) $
  folgt für die nichtrelativistische Phasengeschwindigkeit:
  $ v_"ph" = frac(frac(m v^2, 2 planck), frac(m v, planck)) = v / 2 $
  Die Phasengeschwindigkeit einer nichtrelativistischen De-Broglie-Welle beträgt *exakt die Hälfte der Teilchengeschwindigkeit*!
  
  (Relativistisch unter Einschluss der Ruheenergie ergibt sich hingegen $v_"ph" = E_"ges" / p = c^2 / v > c$. Da eine ebene Welle homogener Amplitude keine Information transportiert, steht $v_"ph" > c$ in keinem Widerspruch zur speziellen Relativitätstheorie).
]

#herleitung(title: "Gruppengeschwindigkeit")[
  Ein physikalisches Teilchen ist räumlich lokalisiert und muss durch eine Überlagerung von Wellen (ein Wellenpaket) beschrieben werden. Die Einhüllende des Pakets bewegt sich mit der *Gruppengeschwindigkeit* $v_g$:
  $ v_g = frac(d omega, d k) $
  
  Mit der quadratischen Dispersionsrelation $omega(k) = frac(planck k^2, 2m)$ folgt durch Differentiation:
  $ v_g = frac(d, d k) (frac(planck k^2, 2m)) = frac(2 planck k, 2m) = frac(planck k, m) = p / m = v $
  *Ergebnis:* Die Gruppengeschwindigkeit der Materiewelle ist *identisch mit der klassischen Teilchengeschwindigkeit* $v$. Das Zentrum des Wellenpakets bewegt sich exakt so wie das klassische Masseteilchen.
]

=== Thermische De-Broglie-Wellenlänge und Quantenentartung
In einem thermischen Gas bei der Temperatur $T$ besitzen die Teilchen eine statistische Geschwindigkeitsverteilung nach Maxwell-Boltzmann:
$ p(v) d v prop v^2 exp(- frac(m v^2, 2 k_B T)) d v $
- Mittlere thermische Geschwindigkeit: $bar(v) = sqrt(frac(8 k_B T, pi m))$
- Mittlere quadratische Geschwindigkeit ($E_"kin" = 3/2 k_B T$): $v_"rms" = sqrt(frac(3 k_B T, m))$

Daraus definiert man die *thermische De-Broglie-Wellenlänge*:
$ lambda_"th" = frac(h, sqrt(2 pi m k_B T)) quad "bzw." quad chevron.l lambda_"dB" chevron.r = frac(h, sqrt(3 m k_B T)) $

#definition(title: "Kriterium für den Übergang zur Quantenmechanik")[
  Sei $n$ die Teilchendichte und $d approx n^(-1/3)$ der mittlere geometrische Abstand zwischen zwei benachbarten Teilchen:
  + *Klassisches Gas ($lambda_"th" << d$):*
    Die De-Broglie-Wellenlängen der Teilchen sind winzig gegenüber ihrem mittleren Abstand. Die Wellenfunktionen benachbarter Atome überlappen nicht; die Teilchen können als klassische, unterscheidbare Billardkugeln auf wohldefinierten Trajektorien beschrieben werden.
  + *Quantenentartetes Gas / Bose-Einstein-Kondensation ($lambda_"th" >= d$):*
    Wird das Gas extrem abgekühlt, wächst $lambda_"th" prop 1 / sqrt(T)$ an, bis die Wellenpakete benachbarter Atome überlappen:
    $ n lambda_"th"^3 >= 2.612 $
    Die Identität der Einzelteilchen geht verloren; die Atome verschmelzen zu einer einzigen, makroskopisch kohärenten Riesenmateriewelle (Bose-Einstein-Kondensat, BEC).
]

#diagram(caption: "Vergleich der Größenskalen: Klassisches Gas bei Raumtemperatur vs. überlappende Materiewellen im ultrakalten Quantengas.", {
  import draw: *
  // Linke Seite: Klassisches Gas (T = 300 K)
  rect((-5.0, -2.2), (-0.3, 2.2), stroke: 1pt + luma(120), fill: rgb("fdfdfd"))
  content((-2.65, 2.45), text(size: 8.5pt)[*Klassisches Gas* ($T = 300 thin "K"$)], anchor: "south", padding: 2pt, fill: white)
  
  // Teilchen als kleine Punkte mit winzigen Wellenpaketen
  circle((-3.8, 1.2), radius: 0.12, fill: rgb("1c499c"))
  arc((-3.8, 1.2), start: -60deg, stop: 60deg, radius: 0.35, anchor: "origin", stroke: 0.8pt + rgb("1c499c"))
  
  circle((-1.4, 0.8), radius: 0.12, fill: rgb("1c499c"))
  arc((-1.4, 0.8), start: -60deg, stop: 60deg, radius: 0.35, anchor: "origin", stroke: 0.8pt + rgb("1c499c"))
  
  circle((-2.65, -0.35), radius: 0.12, fill: rgb("1c499c"))
  arc((-2.65, -0.35), start: -60deg, stop: 60deg, radius: 0.35, anchor: "origin", stroke: 0.8pt + rgb("1c499c"))
  
  circle((-3.9, -1.2), radius: 0.12, fill: rgb("1c499c"))
  arc((-3.9, -1.2), start: -60deg, stop: 60deg, radius: 0.35, anchor: "origin", stroke: 0.8pt + rgb("1c499c"))
  
  circle((-1.3, -1.25), radius: 0.12, fill: rgb("1c499c"))
  arc((-1.3, -1.25), start: -60deg, stop: 60deg, radius: 0.35, anchor: "origin", stroke: 0.8pt + rgb("1c499c"))
  
  // Abstand d vs lambda
  line((-3.8, 1.2), (-1.4, 0.8), stroke: (thickness: 0.7pt, dash: "dashed", paint: luma(100)), mark: (start: ">", end: ">"))
  content((-2.6, 1.25), text(size: 8.5pt)[Abstand $d$], anchor: "south", padding: 2pt, fill: white)
  content((-2.65, -1.85), text(size: 8pt)[$lambda_"dB" << d$ (kein Überlapp)], anchor: "center", padding: 2pt, fill: white)
  
  // Rechte Seite: Ultrakaltes Quantengas (T < 1 muK)
  rect((0.3, -2.2), (5.0, 2.2), stroke: 1pt + rgb("2b8a3e"), fill: rgb("f4fce3"))
  content((2.65, 2.45), text(size: 8.5pt)[*Quantengas / BEC* ($T < 1 thin mu"K"$)], anchor: "south", padding: 2pt, fill: white)
  
  // Überlappende kohärente Wellenberge
  circle((1.8, 0.85), radius: 0.1, fill: rgb("2b8a3e"))
  circle((1.8, 0.85), radius: 0.95, stroke: (thickness: 1.2pt, paint: rgb("2b8a3e")))
  
  circle((3.4, 0.65), radius: 0.1, fill: rgb("2b8a3e"))
  circle((3.4, 0.65), radius: 0.95, stroke: (thickness: 1.2pt, paint: rgb("2b8a3e")))
  
  circle((2.6, -0.35), radius: 0.1, fill: rgb("2b8a3e"))
  circle((2.6, -0.35), radius: 0.95, stroke: (thickness: 1.2pt, paint: rgb("2b8a3e")))
  
  content((2.65, -1.85), text(size: 8pt)[$lambda_"dB" >= d$ (makroskopische Kohärenz)], anchor: "center", padding: 2pt, fill: white)
})

#line(length: 100%, stroke: 0.5pt + luma(180))

== Klassische Mechanik als geometrischer Optik-Limit von Quantenmechanik

#intuition[
  Warum nehmen wir im täglichen Leben keine Materiewellen wahr? Warum fliegen geworfene Bälle auf exakt berechenbaren Parabelbahnen, anstatt wie Licht an Türen und Fenstern gebeugt zu werden?
  
  Louis de Broglie erkannte, dass die klassische Punktmechanik zur Quantenmechanik in exakt demselben Verhältnis steht wie die *geometrische Optik* (Strahlenoptik) zur *Wellenoptik*. Für makroskopische Körper ist die Wirkung $S$ gigantisch gegenüber $h$ ($lambda_"dB" arrow.r 0$). In diesem Grenzfall fallen die quantenmechanischen Wellennormalen exakt mit den klassischen Teilchenbahnen zusammen.
]

=== Das Fermatsche Prinzip und das Maupertuissche Prinzip
Die tiefste theoretische Einsicht de Broglies (Folie 2.3) besteht im mathematischen Nachweis, dass das grundlegende Variationsprinzip der geometrischen Optik und dasjenige der klassischen Mechanik formidentisch sind:

#herleitung(title: "Äquivalenz von Fermat- und Maupertuis-Prinzip")[
  + *Fermatsches Prinzip der Optik:*
    Licht bewegt sich zwischen zwei Punkten auf demjenigen Weg, für den die optische Weglänge bzw. die Zahl der Wellenlängen extremal (stationär) ist:
    $ delta integral frac(d s, lambda) = 0 $
  
  + *Einsetzen der De-Broglie-Beziehung:*
    Ersetzt man die Wellenlänge durch den De-Broglie-Ausdruck $lambda = h / p = h / (m v)$:
    $ delta integral frac(d s, frac(h, m v)) = 1 / h delta integral m v d s = 0 $
  
  + *Maupertuissches Prinzip der kleinsten Wirkung (Klassische Mechanik):*
    Da die Planck-Konstante $h$ eine Invariante ist, folgt direkt:
    $ delta integral m v d s = delta integral arrow(p) dot d arrow(r) = delta S_0 = 0 $
    Dies ist exakt das Prinzip der kleinsten Wirkung von Maupertuis und Euler für ein klassisches Teilchen in einem konservativen Kraftfeld!
]

*Konsequenz von de Broglie (1924):*
_"The rays of the phase wave are identical with the paths which are dynamically possible."_ (Die Strahlen der Phasenwelle sind identisch mit den dynamisch möglichen Bahnen des klassischen Teilchens).

=== Analogie: Brechung, Linsen und harmonische Falle
In der Optik breitet sich Licht in Medien mit ortsabhängigem Brechungsindex $n(arrow(r)) = c / v(arrow(r))$ aus. 
Für Materieteilchen in einem äußeren Potential $V(arrow(r))$ lautet die kinetische Energie:
$ E_"kin" (arrow(r)) = E - V(arrow(r)) = frac(p(arrow(r))^2, 2m) quad arrow.r quad p(arrow(r)) = sqrt(2m (E - V(arrow(r)))) $
Damit variiert die De-Broglie-Wellenlänge im Raum:
$ lambda(arrow(r)) = frac(h, sqrt(2m (E - V(arrow(r))))) $
Ein Potentialtopf wirkt für Materiewellen wie ein optisches Medium mit höherem Brechungsindex $n(arrow(r)) prop p(arrow(r)) prop 1 / lambda(arrow(r))$.

*Fokussierung in der harmonischen Falle:*
Auf Folie 2.3 betrachtet der Dozent eine harmonische Falle $V(x) = 1/2 m omega^2 x^2$:
- Klassisch oszilliert ein Teilchen mit der Frequenz $nu = omega / (2 pi)$ unabhängig von der Anfangsamplitude $x_0$.
- Nach einer Viertelperiode $T = 1 / (4 nu)$ erreichen alle Teilchen, die bei verschiedenen Auslenkungen $x_0$ losgelassen wurden, gleichzeitig den Ursprung $x = 0$. In der geometrischen Optik entspricht dies einer perfekten Linse mit Brennweite $f$, die parallele Strahlen in einen unendlich scharfen Fokus bündelt.
- *Quantenmechanisches Limit:*
  In der Realität verhindert die Wellennatur eine unendlich scharfe Fokussierung. Wie eine optische Linse durch Beugung einen Airy-Fokus endlicher Taillenbreite erzeugt, besitzt das Teilchen in der harmonischen Falle eine minimale quantenmechanische Grundzustandsbreite:
  $ Delta x_0 = sqrt(frac(planck, 2 m omega)) $
  und eine fundamentale Nullpunktsenergie $E_0 = 1/2 planck omega$.

#line(length: 100%, stroke: 0.5pt + luma(180))

== Die De-Broglie-Welle als Ortsdarstellung eines Impulseigenzustandes

#intuition[
  Bisher haben wir die De-Broglie-Welle $psi(x) = e^(i k x)$ als klassisch anmutende Wellenfunktion verwendet. Wie ordnet sich diese Funktion in das formale Axiomensystem des quantenmechanischen Hilbertraums ein?
  
  In Kapitel 1 wurde der Zustand eines Zweizustandssystems durch einen Vektor im $CC^2$ beschrieben, dessen Komponenten $c_n = braket(alpha_n, psi)$ bezüglich einer diskreten Orthonormalbasis angegeben wurden. 
  
  Die kontinuierliche Ortswellenfunktion $psi(x)$ ist nichts anderes als die *kontinuierliche Koordinate* des abstrakten Zustandsvektors $ket(psi)$ in der *Ortsbasis*: $psi(x) = braket(x, psi)$. Die De-Broglie-Welle $frac(1, sqrt(2 pi)) e^(i k x)$ ist das Skalarprodukt $braket(x, k)$ und stellt die Basistransformationsmatrix zwischen Impuls- und Ortsraum dar.
]

=== Gegenüberstellung: Zweizustandssystem vs. kontinuierlicher Hilbertraum
Folie 2.4 stellt die algebraische Struktur diskreter und kontinuierlicher Systeme systematisch gegenüber:

#definition(title: "Diskretes Zweizustandssystem vs. kontinuierliche Basis")[
  #table(
    columns: (1.35fr, 1.85fr, 2.3fr),
    align: (left, left, left),
    stroke: 0.5pt + luma(150),
    fill: (col, row) => if row == 0 { luma(235) } else { white },
    [*Eigenschaft*], [*Diskretes System ($N = 2$)*], [*Kontinuierliche Basis ($oo$-dim)*],
    [Orthonormalität], 
    [$braket(alpha_i, alpha_j) = delta_(i j)$ \ (Kronecker-Delta)], 
    [$braket(k', k'') = delta(k' - k'')$ \ $braket(x', x'') = delta(x' - x'')$ \ (Dirac-Delta-Distribution)],
    
    [Allgemeiner Zustand], 
    [$ket(psi) = sum_(n=1)^N c_n ket(alpha_n)$ \ mit $c_n = braket(alpha_n, psi)$], 
    [$ket(psi) = integral_(-oo)^oo d k' tilde(psi)(k') ket(k')$ \ mit $tilde(psi)(k') = braket(k', psi)$],
    
    [Eins-Operator (Vollständigkeit)], 
    [$op(bb(1)) = sum_(k=1)^N ketbra(alpha_k, alpha_k)$], 
    [$op(bb(1)) = integral_(-oo)^oo d k' ketbra(k', k') = integral_(-oo)^oo d x' ketbra(x', x')$],
    
    [Skalarprodukt], 
    [$braket(psi_1, psi_2) = sum_(n=1)^N c_(1, n)^* c_(2, n)$], 
    [$braket(psi_1, psi_2) = integral_(-oo)^oo d k' tilde(psi)_1^*(k') tilde(psi)_2(k')$ \ $= integral_(-oo)^oo d x' psi_1^*(x') psi_2(x')$],
    
    [Bornsche Regel], 
    [$P(alpha_n) = |braket(alpha_n, psi)|^2 = |c_n|^2$], 
    [$d P(x) = |braket(x, psi)|^2 d x = |psi(x)|^2 d x$ \ $d P(k) = |braket(k, psi)|^2 d k = |tilde(psi)(k)|^2 d k$]
  )
]

=== Das Skalarprodukt $braket(x, k)$ als De-Broglie-Welle
Wir entwickeln nun den Zustand $ket(psi)$ in der Ortsbasis, indem wir die Vollständigkeitsrelation der Impulsbasis $op(bb(1)) = integral d k ketbra(k, k)$ einschieben:
$ psi(x) = braket(x, psi) = bra(x) ( integral_(-oo)^oo d k ketbra(k, k) ) ket(psi) = integral_(-oo)^oo d k braket(x, k) braket(k, psi) = integral_(-oo)^oo d k tilde(psi)(k) braket(x, k) $

Vergleicht man dies mit der mathematischen Definition der Fourier-Rücktransformation:
$ psi(x) = frac(1, sqrt(2 pi)) integral_(-oo)^oo d k tilde(psi)(k) e^(i k x) $
folgt zwingend die fundamentale Identität:
$ braket(x, k) = frac(1, sqrt(2 pi)) e^(i k x) $
$ braket(k, x) = braket(x, k)^* = frac(1, sqrt(2 pi)) e^(-i k x) $

#definition(title: "Bedeutung der De-Broglie-Welle im Hilbertraum")[
  Die De-Broglie-Welle $braket(x, k) = frac(1, sqrt(2 pi)) e^(i k x)$ ist kein eigenständiges materielles Medium, sondern die *Projektion des Impulseigenzustandes $ket(k)$ auf die Ortsbasis $bra(x)$*.
  
  Sie fungiert als kontinuierliche Transformationsmatrix zwischen der Impulsdarstellung und der Ortsdarstellung:
  - *Ortswellenfunktion:* $psi(x) = braket(x, psi)$
  - *Impulswellenfunktion:* $tilde(psi)(k) = braket(k, psi)$
]

=== Unphysikalität reiner Impulseigenzustände
Werten wir die Wahrscheinlichkeitsdichte für einen reinen Impulseigenzustand $ket(k_0)$ im Ortsraum aus:
$ |braket(x, k_0)|^2 = abs(frac(1, sqrt(2 pi)) e^(i k_0 x))^2 = frac(1, 2 pi) dot 1 = frac(1, 2 pi) = "const" $
- Ein Teilchen mit exakt scharfem Impuls $p_0 = planck k_0$ besitzt an jedem beliebigen Punkt des gesamten Universums exakt dieselbe Aufenthaltswahrscheinlichkeitsdichte!
- Berechnet man die Gesamtnormierung über den unendlichen Raum:
  $ integral_(-oo)^oo |braket(x, k_0)|^2 d x = integral_(-oo)^oo frac(1, 2 pi) d x = oo $
- Ein Zustand mit scharfem Impuls ist *nicht quadratintegrabel* ($ket(k_0) in.not L^2(RR)$) und kann physikalisch in der Natur nicht isoliert existieren.
- Echte physikalische Teilchen sind stets *Wellenpakete* mit einer kontinuierlichen Verteilung $tilde(psi)(k)$, deren Gesamtnormierung $integral |psi(x)|^2 d x = 1$ erfüllt ist.

=== Der Grenzfall extremer Ortslokalisation
Umgekehrt beschreibt ein scharf lokalisierter Zustand $ket(x_0)$ am Ort $x_0$ eine Delta-Distribution im Ortsraum:
$ psi(x) = braket(x, x_0) = delta(x - x_0) $
Transformiert man diesen Zustand in den Impulsraum:
$ tilde(psi)(k) = braket(k, x_0) = frac(1, sqrt(2 pi)) e^(-i k x_0) $
Die Wahrscheinlichkeitsdichte im Impulsraum beträgt:
$ |tilde(psi)(k)|^2 = frac(1, 2 pi) = "const" $
Alle Impulse von $-oo$ bis $+oo$ treten mit exakt derselben Wahrscheinlichkeitsdichte auf. Dies illustriert die Heisenbergsche Unschärferelation im Extremfall:
$ Delta x = 0 quad arrow.r quad Delta p = oo $
Die Phase im Impulsraum fällt dabei streng linear mit der Steigung $-x_0$ ab: $phi.alt(k) = -k x_0$ (Folie 2.4).

#line(length: 100%, stroke: 0.5pt + luma(180))

#uebung(title: "Bezug zu Blatt 04 und Blatt 05")[
  *1. Blatt 04, Aufgabe 4.2 (De-Broglie-Wellen: Größenskalen):*
  - *Relativistische vs. nichtrelativistische Teilchen:* Für hochenergetische Elektronen ($E = 100 thin "keV"$) muss relativistisch gerechnet werden: $lambda_"dB" = h / p = (h c) / sqrt(E_"kin"^2 + 2 m_e c^2 E_"kin") approx 3.7 thin "pm"$.
  - *Cluster und Moleküle:* Für $"C"_(60)$-Fullerene ($M approx 720 thin "u"$) bei $T = 900 thin "K"$ ergibt sich $lambda_"dB" approx 2.5 thin "pm"$.
  - *Rubidium-87 ($""^(87)"Rb"$):*
    - Bei $T = 10 thin mu"K"$: $chevron.l lambda_"dB" chevron.r = h / sqrt(3 m k_B T) approx 86 thin "nm"$.
    - Bei $T = 10 thin "nK"$: $chevron.l lambda_"dB" chevron.r approx 2.7 thin mu"m"$.
    - Für eine typische Dichte $n = 10^(14) thin "cm"^(-3)$ beträgt der mittlere Teilchenabstand $d = n^(-1/3) approx 0.2 thin mu"m"$.
    - Die kritische Temperatur für Quantenentartung ($d = chevron.l lambda_"dB" chevron.r$) beträgt:
      $ T_c = frac(h^2, 3 m k_B d^2) approx 1.6 thin mu"K" $

  *2. Blatt 04, Aufgabe 4.3 (Wellendarstellung und Interferenz):*
  - Gegeben sind zwei De-Broglie-Wellen $psi_1 = A_1 e^(i (arrow(k)_1 dot arrow(r) - omega_1 t))$ und $psi_2 = A_2 e^(i (arrow(k)_2 dot arrow(r) - omega_2 t))$.
  - Realteil und Imaginärteil für $arrow(k)_2 = (k_2, 0, 0)$ bei $t = 0$: $Re{psi_2} = A_2 cos(k_2 x)$, $Im{psi_2} = A_2 sin(k_2 x)$.
  - Amplitudenbetrag $|psi_2| = A_2$ ist zeit- und ortsunabhängig; die Phase $phi.alt_2(t) = -omega_2 t$ fällt bei $x = 0$ linear mit Steigung $-omega_2$ ab.
  - Interferenz bei Superposition $psi = psi_1 + e^(i phi.alt) psi_2$ mit $omega_1 = omega_2$:
    $ |psi|^2 = A_1^2 + A_2^2 + 2 A_1 A_2 cos(Delta arrow(k) dot arrow(r) - phi.alt) $
    Für senkrecht zueinander stehende Wellenvektoren $arrow(k)_1 = (k_1, 0, 0)$ und $arrow(k)_2 = (0, k_2, 0)$ entsteht auf einem Detektor in der $x$-$z$-Ebene ein cosinusförmiges Streifenmuster parallel zur $z$-Achse mit Periodizität $Delta x = (2 pi) / k_1$. Eine Phasenverschiebung $phi.alt$ verschiebt das Streifenmuster entlang der $x$-Achse.

  *3. Blatt 05, Aufgabe 5.1 (Kontinuierliche Basiszerlegung und Fouriertransformation):*
  - Zerlegung eines Zustands $ket(psi)$ in Orts- und Impulsbasis:
    $ ket(psi) = integral_(-oo)^oo d x' psi(x') ket(x') = integral_(-oo)^oo d k' tilde(psi)(k') ket(k') $
  - Koeffizienten als Projektionen: $psi(x) = braket(x, psi)$ und $tilde(psi)(k) = braket(k, psi)$.
  - Skalarprodukt zweier Zustände über die Vollständigkeitsrelation:
    $ braket(phi.alt, psi) = integral_(-oo)^oo d x' phi.alt^*(x') psi(x') = integral_(-oo)^oo d k' tilde(phi.alt)^*(k') tilde(psi)(k') $
  - Die Orthonormalitätsbeziehung $braket(x, x') = delta(x - x')$ führt direkt zur Fourier-Darstellung der Delta-Distribution:
    $ braket(x, x') &= bra(x) ( integral_(-oo)^oo d k' ketbra(k', k') ) ket(x') = integral_(-oo)^oo d k' braket(x, k') braket(k', x') \
      &= frac(1, 2 pi) integral_(-oo)^oo e^(i k' (x - x')) d k' = delta(x - x') $
]