#import "../template.typ": *

== Ein historisches Experiment: Der Photoeffekt

#intuition[
  Klassisch wird Licht als kontinuierliche elektromagnetische Welle beschrieben. Trifft eine solche Welle auf ein Metall, sollte ihre Energie über die gesamte Wellenfront und das bestrahlte Volumen gleichmäßig auf alle Elektronen verteilt werden. Man würde daher erwarten:
  + Höhere Lichtintensität (größere Feldamplitude $E_0$) erteilt den Elektronen mehr kinetische Energie.
  + Bei sehr geringer Intensität müsste es eine signifikante zeitliche Verzögerung geben, bis ein einzelnes Elektron genügend Schwingungsenergie akkumuliert hat, um die Bindungskräfte des Metalls zu überwinden.
  
  Experimentell tritt jedoch das genaue Gegenteil auf: Das Auslösen von Elektronen geschieht *vollkommen verzögerungsfrei*, und die kinetische Energie der austretenden Elektronen hängt *ausschließlich von der Frequenz* (Farbe) des Lichts ab, während die Intensität lediglich die *Anzahl* der ausgelösten Elektronen bestimmt. Dies erzwingt das Bild lokalisierter Energiepakete – der Photonen.
]

=== Historische Entdeckung durch Heinrich Hertz (1887)
Die Entdeckung des photoelektrischen Effekts erfolgte 1887 als Nebenbeobachtung bei den Experimenten von Heinrich Hertz zur Erzeugung und zum Nachweis elektromagnetischer Wellen (*Annalen der Physik* 267, 983–1000).

Hertz verwendete zwei räumlich getrennte Funkenstrecken:
- *Funke A:* Primärer Entladungsfunke eines Funkeninduktors (aktiver Funke), der elektromagnetische Wellen abstrahlt.
- *Funke B:* Induzierter Funke in einem sekundären Resonanzkreis (passiver Funke).

*Beobachtung:* Hertz stellte fest, dass sich die maximale Schlagweite des Funkens B drastisch verringerte, sobald er ein lichtdichtes Gehäuse um Funken B anbrachte. Schirmte er lediglich die direkte Sichtlinie zwischen Funke A und Funke B ab, zeigte sich derselbe Effekt. Das ultraviolette Licht von Funke A erleichterte den Durchschlag an Funke B:
#math.equation(block: true, numbering: none, $ "UV-Photonen schlagen Elektronen aus den Elektroden" arrow.r "Gasentladung zündet leichter" $)

Hertz untersuchte systematisch die Durchlässigkeit verschiedener Medien zwischen den Funkenstrecken:
- *Abschirmend (undurchlässig für den Effekt):* Normales Fensterglas, Glimmer, Metalle, Hartgummi, Paraffin sowie organische Gase wie Benzol und Leuchtgas.
- *Durchlässig:* Quarzglas (*Quarz*) lässt die Wirkung nahezu ungeschwächt passieren.

Da Quarz im Gegensatz zu gewöhnlichem Glas im kurzwelligen Ultraviolett transparent ist, bewies Hertz zweifelsfrei, dass die Wirkung auf optischer Strahlung im UV-Bereich jenseits des sichtbaren Spektrums beruht.

=== Quantitative Experimente: Hallwachs und Lenard
- *Wilhelm Hallwachs (1888):* Bestrahlte eine isolierte, negativ geladene Zinkplatte mit einer UV-Lichtbogenlampe und beobachtete eine rasche Entladung über ein Elektrometer. War die Zinkplatte hingegen positiv geladen, fand keine Entladung statt. *Schlussfolgerung:* Das Licht löst ausschließlich negative Ladungsträger (Elektronen) aus der Metalloberfläche ab.
- *Philipp Lenard (1902):* Führte die Gegenfeldmethode in einer evakuierten Photozelle ein (Kathode und Anode im Glaskolben mit Quarzfenster), um die Geschwindigkeitsverteilung der emittierten Photoelektronen präzise zu vermessen.

#diagram(caption: "Versuchsaufbau einer Photozelle zur Vermessung des photoelektrischen Effekts mit Gegenfeldmethode.", {
  import draw: *
  // Glaskolben (Vakuum)
  rect((-2.3, -1.6), (2.3, 1.75), stroke: 1pt + luma(100), fill: luma(252))
  content((0, 1.95), text(size: 8.5pt)[Evakuierter Glaskolben (Quarzfenster)], anchor: "south", padding: 2pt, fill: white)
  
  // Photokathode links
  rect((-1.8, -1.1), (-1.5, 1.05), stroke: 1.2pt + black, fill: luma(180))
  content((-1.5, 1.22), text(size: 8.5pt)[Kathode (Cs/Zn)], anchor: "south", padding: 2pt, fill: white)
  
  // Anode rechts
  rect((1.5, -1.1), (1.8, 1.05), stroke: 1.2pt + black, fill: luma(210))
  content((1.65, 1.22), text(size: 8.5pt)[Anode], anchor: "south", padding: 2pt, fill: white)
  
  // Einfallendes Licht
  line((-3.4, 1.3), (-1.9, 0.5), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  line((-3.4, 0.8), (-1.9, 0.0), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  line((-3.4, 0.3), (-1.9, -0.5), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  content((-2.5, 1.5), text(size: 8.5pt)[Licht $h nu$ ($lambda$)], anchor: "south-east", padding: 2pt, fill: white)
  
  // Emittierte Photoelektronen
  circle((-0.8, 0.4), radius: 0.08, fill: rgb("c92a2a"))
  line((-0.8, 0.4), (-0.2, 0.45), stroke: 1pt + rgb("c92a2a"), mark: (end: ">"))
  circle((-0.5, -0.2), radius: 0.08, fill: rgb("c92a2a"))
  line((-0.5, -0.2), (0.1, -0.15), stroke: 1pt + rgb("c92a2a"), mark: (end: ">"))
  circle((-1.0, -0.5), radius: 0.08, fill: rgb("c92a2a"))
  line((-1.0, -0.5), (-0.4, -0.45), stroke: 1pt + rgb("c92a2a"), mark: (end: ">"))
  content((-0.2, 0.7), text(size: 8.5pt)[Photoelektronen $e^-$], anchor: "south", padding: 2pt, fill: white)
  
  // Äußerer Stromkreis
  line((-1.65, -1.1), (-1.65, -2.5))
  line((-1.65, -2.5), (-0.6, -2.5))
  
  // Amperemeter
  circle((-0.2, -2.5), radius: 0.4, stroke: 1pt + black, fill: white)
  content((-0.2, -2.5), text(size: 8.5pt)[$I$], anchor: "center")
  
  line((0.2, -2.5), (0.8, -2.5))
  
  // Regelbare Spannungsquelle
  rect((0.8, -2.8), (1.8, -2.2), stroke: 1pt + black, fill: rgb("e7f5ff"))
  line((0.95, -3.0), (1.65, -2.0), stroke: 1pt + black, mark: (end: ">"))
  content((1.3, -3.1), text(size: 8.5pt)[Quelle $U$], anchor: "north", padding: 2pt, fill: white)
  
  line((1.8, -2.5), (2.7, -2.5))
  line((2.7, -2.5), (2.7, 0.0))
  line((2.7, 0.0), (1.8, 0.0))
})

#definition(title: "Gegenfeldmethode und Abschaltspannung")[
  Wird zwischen Kathode und Anode eine regelbare Spannung $U$ angelegt, misst man den Photostrom $I(U)$:
  - Bei positiver Anodenspannung ($U > 0$) werden alle ausgelösten Photoelektronen abgesaugt; der Strom erreicht einen konstanten Sättigungswert $I_s$, der streng proportional zur Lichtleistung $P$ ist.
  - Bei negativer Gegenspannung ($U < 0$) werden die Elektronen abgebremst. Bei der materialspezifischen Abschaltspannung $U_a$ sinkt der Strom exakt auf null. Die schnellsten Elektronen vermögen das Gegenfeld gerade noch zu überwinden:
  $ E_("kin,max") = 1/2 m_e v_max^2 = e U_a $
]

Die Messkurven lieferten drei experimentelle Kernbefunde, die mit der klassischen Wellentheorie unvereinbar waren:
1. *Keine Abhängigkeit von der Feldamplitude / Intensität:* Die Abschaltspannung $U_a$ und somit $E_("kin,max")$ ändert sich nicht mit der Bestrahlungsstärke. Eine Steigerung der Intensität vervielfacht lediglich den Sättigungsstrom $I_s$.
2. *Lineare Frequenzabhängigkeit:* $E_("kin,max")$ wächst streng linear mit der Lichtfrequenz $nu$ oberhalb einer charakteristischen Schwellenfrequenz $nu_0$.
3. *Verzögerungsfreiheit:* Selbst bei extrem schwacher Beleuchtung setzt der Photostrom innerhalb von unter $10^(-9) thin "s"$ ohne jede Verzögerung ein.

#herleitung(title: "Versagen der klassischen Wellentheorie (Klassische Akkumulationszeit)")[
  Betrachten wir nach Demtröder eine Zinkplatte (Austrittsarbeit $W_A approx 4 thin "eV"$) im Abstand $R = 1 thin "m"$ von einer Lichtquelle, die $P_L = 1 thin "W"$ bei $lambda = 250 thin "nm"$ isotrop emittiert.
  
  Die Intensität auf der Platte beträgt:
  $ I_L = P_L / (4 pi R^2) approx 8 dot 10^(-6) thin "W/cm"^2 $
  
  Im klassischen Wellenmodell verteilt sich die Energie gleichmäßig auf alle Leitungselektronen innerhalb der optischen Eindringtiefe ($z approx 10 thin "nm"$, Dichte $N_e approx 2.5 dot 10^(18) thin "Elektronen/cm"^2$). Die im Mittel pro Elektron absorbierte Leistung ist:
  $ P_("el") = I_L / N_e approx 3.2 dot 10^(-24) thin "W" approx 2 dot 10^(-5) thin "eV/s" $
  
  Um die Austrittsarbeit von $4 thin "eV"$ aufzunehmen, müsste ein Elektron über eine Zeitspanne von
  $ Delta t = W_A / P_("el") approx (4 thin "eV") / (2 dot 10^(-5) thin "eV/s") = 2 dot 10^5 thin "s" approx 55 thin "Stunden" $
  Energie sammeln. Experimentell tritt die Emission jedoch instantan auf.
]

=== Einsteins Lichtquantenhypothese (1905)
Albert Einstein postulierte 1905 (*Ann. Phys.* 322, 132–148), dass elektromagnetische Strahlung nicht kontinuierlich verteilt ist, sondern aus einem Strom lokalisierter Energiequanten (Photonen) der Energie $E = h nu$ besteht.

#definition(title: "Einsteinsche Photoeffekt-Gleichung")[
  Trifft ein Photon auf ein Elektron im Leitungsband, überträgt es seine gesamte Energie $h nu$ in einem unteilbaren Elementarprozess vollständig auf dieses eine Elektron. Aus dem Energiesatz folgt für die maximale kinetische Energie:
  $ E_("kin,max") = h nu - W_A $
  bzw. über die Gegenfeldspannung $U_a$:
  $ e U_a = h nu - W_A = (h c) / lambda - W_A $
  wobei $W_A$ die materialspezifische Austrittsarbeit bezeichnet. Trägt man $e U_a$ über der Frequenz $nu$ auf, ergibt sich eine Gerade mit der universellen Steigung $h$ (Plancksches Wirkungsquantum) und dem negativen Achsenabschnitt $-W_A$.
]

*Relevante Größenordnungen und Umrechnungen:*
$ 1 thin "eV" = 1.602176634 dot 10^(-19) thin "J" $
$ lambda = 1 thin mu"m" quad <-> quad nu = c / lambda approx 3 dot 10^(14) thin "Hz" quad <-> quad E = h nu approx 1.24 thin "eV" $
$ E ["eV"] approx (1239.84 thin "eV nm") / (lambda ["nm"]) $

=== Die Rolle der Planck-Konstante im Internationalen Einheitensystem
Mit der grundlegenden Neudefinition des Internationalen Einheitensystems (SI) am 20. Mai 2019 erhielt das Plancksche Wirkungsquantum eine unmittelbare Bedeutung weit über die Atomphysik hinaus:
- Das Platin-Iridium-Urkilo in Sèvres wurde abgeschafft.
- Das Kilogramm ist seither über die Festlegung des Planckschen Wirkungsquantums auf einen exakten Zahlenwert definiert:
  $ h = 6.62607015 dot 10^(-34) thin "J s" $
- Da das Joule die Einheit $["J"] = ["kg" thin "m"^2 / "s"^2]$ besitzt, folgt für die Planck-Konstante:
  $ [h] = ["J s"] = ["kg" thin "m"^2 / "s"] $
- Da die Sekunde über die Hyperfeinstruktur-Übergangsfrequenz des Cäsium-133-Atoms ($Delta nu_("Cs") = 9 thin 192 thin 631 thin 770 thin "Hz"$) und der Meter über die Lichtgeschwindigkeit ($c = 299 thin 792 thin 458 thin "m/s"$) exakt festgelegt sind, ist die Masse $["kg"]$ direkt an den Zahlenwert von $h$ gekoppelt (realisiert über die Kibble-Waage).

#line(length: 100%, stroke: 0.5pt + luma(180))

== Laserstrahl als Fluss von Photonen

#intuition[
  Ein idealer kontinuierlicher Laserstrahl erscheint makroskopisch als völlig gleichmäßige Welle konstanter Intensität. Misst man das Licht jedoch mit extrem hoher zeitlicher Auflösung auf der Nanoskala, löst sich das Kontinuum in einen Fluss diskreter Energiepakete auf.
  
  Da die Photonen in einem idealen Laserstrahl (kohärenter Zustand) statistisch völlig unabhängig voneinander emittiert werden, ist ihr Fluss *nicht* äquidistant getaktet wie Perlen auf einer Schnur. Vielmehr unterliegt die Photonenzahl in jedem Zeitintervall intrinsischen quantenmechanischen Fluktuationen – dem sogenannten *Schrotrauschen (Shot Noise)*.
]

=== Klassische Beschreibung einer ebenen Lichtwelle
Eine linear in $x$-Richtung polarisierte, sich entlang der $z$-Achse ausbreitende elektromagnetische Welle wird klassisch beschrieben durch:
$ arrow(E)(z,t) = E_0 arrow(e)_x cos(k z - omega t) = E_0 arrow(e)_x "Re"{e^(i(k z - omega t))} $
mit der Dispersionsrelation im Vakuum:
$ k = (2 pi) / lambda, quad omega = 2 pi nu, quad lambda nu = c quad arrow.r quad omega = c k $

Die momentane Leistungsflussdichte ist durch den Poynting-Vektor gegeben:
$ arrow(S) = 1 / mu_0 (arrow(E) times arrow(B)) $
Der zeitliche Mittelwert des Betrags über eine Periode $T = 1 / nu$ liefert die klassische Intensität:
$ chevron.l |arrow(S)| chevron.r_t = 1/2 c epsilon_0 E_0^2 $

Klassisch ist der Energieinhalt des elektromagnetischen Feldes in einem Volumen $V$ kontinuierlich variabel:
$ E_("klassisch") = 1/2 integral_V d V (epsilon_0 |arrow(E)|^2 + 1 / mu_0 |arrow(B)|^2) in [0, infinity) $

Im quantenmechanischen Bild ist dieser Energieinhalt strikt quantisiert:
$ E_("QM") = N dot h nu quad (N in NN_0) $

#herleitung(title: "Berechnung des Photonenflusses")[
  Ein Laserstrahl der optischen Leistung $P$ und Wellenlänge $lambda$ transportiert pro Sekunde die Energie $P$. Da jedes Photon die Energie $E_("ph") = h nu = (h c) / lambda$ trägt, beträgt der mittlere Photonenfluss (Photonenzahl pro Zeiteinheit):
  $ dot(N) = (d #expval($N$)) / (d t) = P / (h nu) = (P lambda) / (h c) $
  In einem Zeitintervall $Delta t$ beträgt die mittlere Anzahl der Photonen:
  $ #expval($N$) = dot(N) dot Delta t = (P Delta t lambda) / (h c) $
]

=== Statistische Analyse in ultrakurzen Laserpulsen
Um diese Quantennatur eines kontinuierlichen Laserstrahls direkt zu prüfen, zerlegen wir ihn gedanklich in ultrakurze Pulse der Dauer $Delta t = 10^(-12) thin "s" = 1 thin "ps"$:
- Bei $c approx 3 dot 10^8 thin "m/s"$ entspricht ein 1-ps-Puls einer räumlichen Paketlänge von:
  $ Delta l = c dot Delta t = 3 dot 10^8 thin "m/s" dot 10^(-12) thin "s" = 300 thin mu"m" = 0.3 thin "mm" $
- Bei einer Leistung von $P = 1 thin "mW"$ und $lambda = 532 thin "nm"$ ergibt sich die mittlere Photonenzahl pro Puls zu:
  $ #expval($N$) = (10^(-3) thin "W" dot 10^(-12) thin "s" dot 532 dot 10^(-9) thin "m") / (6.626 dot 10^(-34) thin "J s" dot 3 dot 10^8 thin "m/s") approx 2678 thin "Photonen/Puls" $

Würde der Laserstrahl aus einem perfekt geordneten, äquidistanten Strom bestehen, müsste in jedem einzelnen Puls exakt dieselbe Photonenzahl $N = 2678$ gemessen werden.
*Experimentelle Realität:* Zählt man die Photonen wiederholter Pulse ($\# 1, \# 2, \# 3, dots$), schwankt das Messergebnis von Puls zu Puls statistisch um den Erwartungswert.

=== Statistik des kohärenten Zustands: Poisson-Verteilung
Da die Photonen im Laserlicht voneinander statistisch unabhängig sind, folgt die Wahrscheinlichkeit, in einem Intervall $Delta t$ exakt $n$ Photonen zu detektieren, der Poisson-Verteilung:

#definition(title: "Poisson-Verteilung für Photonen")[
  $ P_n = e^(-#expval($N$)) frac(#expval($N$)^n, n!) $
  wobei $#expval($N$)$ die mittlere Photonenzahl bezeichnet.
]

#herleitung(title: "Erwartungswert und Varianz")[
  + *Erwartungswert:*
    $ #expval($n$) &= sum_(n=0)^infinity n P_n = sum_(n=1)^infinity n e^(-#expval($N$)) frac(#expval($N$)^n, n!) = e^(-#expval($N$)) #expval($N$) sum_(n=1)^infinity frac(#expval($N$)^(n-1), (n-1)!) \
      &= #expval($N$) e^(-#expval($N$)) sum_(m=0)^infinity frac(#expval($N$)^m, m!) = #expval($N$) $
  
  + *Zweites Moment:*
    $ #expval($n^2$) = sum_(n=0)^infinity n^2 P_n = sum_(n=1)^infinity [n(n-1) + n] P_n = #expval($N$)^2 + #expval($N$) $
  
  + *Varianz und Standardabweichung:*
    $ "Var"(n) = #expval($n^2$) - #expval($n$)^2 = (#expval($N$)^2 + #expval($N$)) - #expval($N$)^2 = #expval($N$) $
    $ Delta N = sqrt("Var"(n)) = sqrt(#expval($N$)) $
]

=== Grenzfall großer Photonenzahlen: Übergang zur Gauß-Verteilung
Für große mittlere Photonenzahlen ($#expval($N$) >= 30$) geht die diskrete Poisson-Verteilung nach dem zentralen Grenzwertsatz in eine kontinuierliche Gauß-Verteilung (Normalverteilung) über:
$ P_n approx 1 / sqrt(2 pi #expval($N$)) exp(- frac((n - #expval($N$))^2, 2 #expval($N$))) $
- Peak bei $n = #expval($N$)$.
- Standardabweichung (Halbwertsbreite der Fluktuationen): $sigma = sqrt(#expval($N$))$.
- Für $#expval($N$) = 2678$ beträgt die absolute Streuung $Delta N = sqrt(2678) approx 51.7 approx 52$ Photonen.

=== Physikalische Konsequenz: Das Schrotrauschen
Die *relative Fluktuation* der Photonenzahl beträgt:
$ frac(Delta N, #expval($N$)) = frac(sqrt(#expval($N$)), #expval($N$)) = 1 / sqrt(#expval($N$)) $
- Im makroskopischen Grenzfall ($#expval($N$) arrow.r infinity$, intensive Laserstrahlen) geht die relative Schwankung gegen null: $frac(Delta N, #expval($N$)) arrow.r 0$. Das Licht erscheint klassisch rauschfrei und kontinuierlich.
- Bei schwachen Feldern dominiert das Schrotrauschen. Dieses Rauschen ist kein technischer Mangel des Lasers, sondern eine fundamentale quantenmechanische Eigenschaft des kohärenten Zustands.

#line(length: 100%, stroke: 0.5pt + luma(180))

== Detektoren für einzelne Photonen und Ein-Photon-Quellen

#intuition[
  Ein einzelnes optisches Photon besitzt eine winzige Energie von lediglich $E_("ph") approx 2$ bis $3 thin "eV"$ ($approx 3$ bis $5 dot 10^(-19) thin "J"$). Um ein derartiges Quantenereignis makroskopisch messbar zu machen (z. B. als Spannungspuls am Oszilloskop), muss der Detektor einen *internen Lawinenverstärkungsmechanismus* bereitstellen, der aus einem einzigen primären Photoelektron eine makroskopische Ladungslawine von $10^6$ bis $10^8$ Elektronen erzeugt (typischer Strompuls: Klick).
]

=== Photomultiplier Tube (PMT / Sekundärelektronenvervielfacher)
Der Photomultiplier ist der historische Standard-Einzelphotondetektor im Vakuum:
1. *Photokathode:* Ein einfallendes Photon löst über den äußeren Photoeffekt ein einzelnes primäres Photoelektron ins Vakuum aus. Die Quantenausbeute beträgt typischerweise $eta approx 10$ bis $30 thin %$.
2. *Dynodenkette:* Hinter der Kathode befindet sich eine Serie von gekrümmten Elektroden (Dynoden), an denen über eine Widerstandskette eine kaskadierte Hochspannung anliegt (typisch $100$ bis $200 thin "V"$ Spannungsabfall pro Stufe).
3. *Sekundäremission:* Das Primärelektron wird durch das elektrische Feld beschleunigt und schlägt beim Aufprall auf die erste Dynode $delta approx 3$ bis $5$ Sekundärelektronen heraus.
4. *Lawinenverstärkung:* Bei $k approx 10$ bis $14$ Dynodenstufen wächst die Zahl der Elektronen exponentiell an:
   $ "Gesamtverstärkung" quad G = delta^k approx 10^6 "bis" 10^8 $
5. *Anode:* An der Anode trifft ein Ladungspaket von $Q approx 10^7 e approx 1.6 thin "pC"$ ein, das über einen Lastwiderstand $R$ einen steilen, makroskopischen Spannungspuls von einigen Millivolt erzeugt (Klick).

#diagram(caption: "Schematischer Aufbau eines Photomultipliers (PMT) mit Photokathode, Dynodenkaskade und Anode.", {
  import draw: *
  // Kolben
  rect((-3.0, -2.2), (3.6, 2.0), stroke: 1pt + luma(120), fill: luma(252))
  content((0.3, 2.2), text(size: 8.5pt)[Vakuum-Glaskolben], anchor: "south", padding: 2pt, fill: white)
  
  // Photokathode links
  rect((-2.7, -1.25), (-2.4, 1.3), stroke: 1.2pt + black, fill: luma(180))
  content((-2.1, -1.45), text(size: 8.5pt)[Photokathode], anchor: "north", padding: 2pt, fill: white)
  
  // Einfallendes Photon
  line((-4.4, 0.4), (-2.8, 0.2), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  content((-3.85, 0.55), text(size: 8.5pt)[Photon $h nu$], anchor: "south", padding: 2pt, fill: white)
  
  // Primärelektron zur Dynode 1
  line((-2.4, 0.2), (-1.5, 0.7), stroke: (thickness: 1pt, dash: "dashed", paint: rgb("c92a2a")), mark: (end: ">"))
  
  // Dynodenkaskade
  // Dynode 1
  rect((-1.5, 0.5), (-1.1, 1.2), stroke: 1pt + black, fill: rgb("ffe8cc"))
  content((-1.3, 1.38), text(size: 8.5pt)[Dynode 1], anchor: "south", padding: 2pt, fill: white)
  
  // Elektronen D1 -> D2
  line((-1.2, 0.7), (-0.4, -0.6), stroke: (thickness: 1pt, dash: "dashed", paint: rgb("c92a2a")), mark: (end: ">"))
  line((-1.2, 0.6), (-0.3, -0.5), stroke: (thickness: 1pt, dash: "dashed", paint: rgb("c92a2a")), mark: (end: ">"))
  
  // Dynode 2
  rect((-0.5, -1.2), (-0.1, -0.5), stroke: 1pt + black, fill: rgb("ffe8cc"))
  content((-0.3, -1.4), text(size: 8.5pt)[Dynode 2], anchor: "north", padding: 2pt, fill: white)
  
  // Elektronen D2 -> D3
  line((-0.1, -0.7), (0.7, 0.5), stroke: (thickness: 1pt, dash: "dashed", paint: rgb("c92a2a")), mark: (end: ">"))
  line((0.0, -0.6), (0.8, 0.6), stroke: (thickness: 1pt, dash: "dashed", paint: rgb("c92a2a")), mark: (end: ">"))
  line((0.1, -0.5), (0.9, 0.7), stroke: (thickness: 1pt, dash: "dashed", paint: rgb("c92a2a")), mark: (end: ">"))
  
  // Dynode 3
  rect((0.7, 0.5), (1.1, 1.2), stroke: 1pt + black, fill: rgb("ffe8cc"))
  content((0.9, 1.38), text(size: 8.5pt)[Dynode 3], anchor: "south", padding: 2pt, fill: white)
  
  // Elektronen D3 -> Anode
  line((1.1, 0.7), (2.2, 0.2), stroke: (thickness: 1.2pt, dash: "dashed", paint: rgb("c92a2a")), mark: (end: ">"))
  line((1.1, 0.8), (2.2, 0.0), stroke: (thickness: 1.2pt, dash: "dashed", paint: rgb("c92a2a")), mark: (end: ">"))
  line((1.1, 0.9), (2.2, -0.2), stroke: (thickness: 1.2pt, dash: "dashed", paint: rgb("c92a2a")), mark: (end: ">"))
  content((1.15, -0.35), align(center, text(size: 8pt)[Lawine \ ($10^6$ bis $10^8 e^-$)]), anchor: "north", padding: 2pt, fill: white)
  
  // Anode
  rect((2.3, -0.8), (2.6, 0.8), stroke: 1.2pt + black, fill: rgb("d0ebff"))
  content((2.45, 0.98), text(size: 8.5pt)[Anode], anchor: "south", padding: 2pt, fill: white)
  
  // Ausgangssignal
  line((2.6, 0.0), (3.3, 0.0), stroke: 1.2pt + black)
  line((3.3, 0.0), (3.3, -1.2))
  rect((3.0, -1.6), (3.6, -1.2), stroke: 1pt + black, fill: white)
  content((3.3, -1.4), text(size: 8.5pt)[$R$], anchor: "center")
  line((3.3, -1.6), (3.3, -2.45))
  content((3.3, -2.6), text(size: 8.5pt)[Masse], anchor: "north", padding: 2pt, fill: white)
  
  // Spannungspuls
  line((3.3, 0.0), (4.2, 0.0), stroke: 1pt + black, mark: (end: ">"))
  content((4.4, 0.0), text(size: 8.5pt)[Signalpuls $U(t)$], anchor: "west", padding: 2pt, fill: white)
})

=== Halbleiter-Detektoren: Single-Photon Avalanche Diode (SPAD)
Halbleiter-Photodioden nutzen den *inneren Photoeffekt*:
- Ein absorbiertes Photon hebt ein Elektron vom Valenz- ins Leitungsband und erzeugt ein Elektron-Loch-Paar.
- *Geiger-Modus:* Die Diode wird mit einer Sperrspannung *oberhalb* der Durchbruchspannung betrieben ($U_("rev") > U_("breakdown")$).
- Das starke interne elektrische Feld in der Raumladungszone beschleunigt die Ladungsträger so stark, dass sie durch Stoßionisation eine sich selbst erhaltende makroskopische Lawine auslösen.
- *Quenching:* Ein externer oder integrierter Widerstandskreis senkt die Spannung kurzzeitig unter die Durchbruchspannung ab, um die Lawine zu löschen und den Detektor für das nächste Photon scharfzuschalten (Totzeit typisch $10$ bis $50 thin "ns"$).

=== Supraleitende Nanodraht-Einzelphotonendetektoren (SNSPD)
Die höchsten Detektionseffizienzen und kürzesten Totzeiten erreichen heute moderne kryogene Nanodraht-Detektoren:
- Ein ultradünner Nanodraht aus einem supraleitenden Material (z. B. NbN) wird unterhalb seiner Sprungtemperatur gekühlt ($T < T_c$) und von einem Ruhestrom $I_b$ knapp unterhalb des kritischen Stroms $I_c$ durchflossen. Der elektrische Widerstand ist exakt null: $R = 0$.
- *Detektionsmechanismus:*
  #math.equation(block: true, numbering: none, $ "Photon absorbiert" arrow.r Delta E arrow.r Delta T > 0 arrow.r T > T_c $)
- Die lokale Erwärmung zerstört die Supraleitung punktuell und erzeugt einen normalleitenden Hotspot mit endlichem Widerstand $R > 0$.
- Der Strom $I_b$ wird schlagartig aus dem Draht in einen parallelen Auslesekreis verdrängt, was einen extrem schnellen, rauscharmen Spannungspuls liefert. Anschließend kühlt der Hotspot in Sub-Nanosekunden wieder unter $T_c$ ab.

=== Zusatz: Einzelphotonenquellen und SPDC (Spontaneous Parametric Down-Conversion)
Klassische abgeschwächte Laserquellen liefern stets kohärente Zustände mit Poisson-Statistik. Selbst wenn man den Strahl so weit abschwächt, dass im Mittel $#expval($N$) = 0.1$ Photonen pro Puls enthalten sind, besteht immer noch eine Restwahrscheinlichkeit für Mehrphotonen-Ereignisse:
$ P(n >= 2) approx 1/2 #expval($N$)^2 = 1/2 (0.1)^2 = 0.5 thin % $
Für viele quantenoptische Experimente (z. B. abhörsichere Quantenkryptographie BB84) benötigt man jedoch strikte *Einzelphotonen*.

#definition(title: "Spontaneous Parametric Down-Conversion (SPDC)")[
  Das historische und experimentelle Arbeitspferd zur Erzeugung korrelierter Photonenpaare basiert auf der nichtlinearen Optik zweiter Ordnung ($chi^((2))$-Nichtlinearität) in doppelbrechenden Kristallen (z. B. BBO, KTP, $"LiNbO"_3$).
  
  Ein hochenergetisches Pumpphoton der Frequenz $omega_p$ spaltet sich spontan im Kristall in zwei niederenergetische Photonen auf – traditionell genannt:
  - *Signal-Photon ($omega_s$)*
  - *Idler-Photon ($omega_i$)*
  
  Dabei gelten streng die Erhaltungssätze:
  + *Energieerhaltung:*
    $ planck omega_p = planck omega_s + planck omega_i quad arrow.r quad nu_p = nu_s + nu_i $
    Im entarteten Fall gilt: $lambda_s = lambda_i = 2 lambda_p$.
  + *Impulserhaltung (Phasenanpassung):*
    $ planck arrow(k)_p = planck arrow(k)_s + planck arrow(k)_i $
]

*Herold-Verfahren (Heralded Single Photons):*
Da die Photonen immer paarweise exakt zur gleichen Zeit entstehen, dient der Nachweis des Idler-Photons an einem Detektor als elektronisches Herold-Signal (Trigger): Es kündigt mit $100 thin %$ Sicherheit die Anwesenheit von genau einem Signal-Photon im Partnerstrahl an.

#line(length: 100%, stroke: 0.5pt + luma(180))

#uebung(title: "Bezug zu Blatt 01")[
  *Aufgabe 1.1 (Originalliteratur Heinrich Hertz):*
  - Behandelt Hertz' Originalversuch mit Primärfunke A und Sekundärfunke B.
  - Verifiziert die Materialeigenschaften: Fensterglas und Glimmer unterdrücken die Funkenverstärkung, da sie UV-Licht absorbieren; Quarzglas bleibt durchlässig.
  
  *Aufgabe 1.2 (Photozelle mit Cs-Kathode):*
  - *Setup:* Grüne Laserdiode ($lambda = 532 thin "nm"$, Leistung $P = 1 thin "mW"$, Strahldurchmesser $2 thin "mm"$), Cäsium-Kathode mit $W_A approx 2.0 thin "eV"$.
  - *Photonenenergie:* 
    $ E_("ph") = (h c) / lambda = (1239.84 thin "eV nm") / (532 thin "nm") approx 2.33 thin "eV" $
  - *Abschaltspannung:* 
    $ e U_a = E_("ph") - W_A = 2.33 thin "eV" - 2.0 thin "eV" = 0.33 thin "eV" arrow.r U_a = -0.33 thin "V" $
  - *Photonenfluss an der Kathode:*
    $ dot(N) = P / (h nu) = (P lambda) / (h c) = (10^(-3) thin "W" dot 532 dot 10^(-9) thin "m") / (1.986 dot 10^(-25) thin "J m") approx 2.68 dot 10^(15) thin "Photonen/s" $
  - *Maximaler Sättigungs-Photostrom (bei $100 thin %$ Quantenausbeute):*
    $ I_s^max = dot(N) dot e = 2.68 dot 10^(15) thin "s"^(-1) dot 1.602 dot 10^(-19) thin "C" approx 0.43 thin "mA" $
  
  *Aufgabe 1.3 (Laserstrahl als Photonstrom & Strahlteiler):*
  - *Teil a:* Für den 1-ps-Puls ($P = 1 thin "mW"$, $lambda = 532 thin "nm"$) ergibt sich $#expval($N$) approx 2678$ und $Delta N = sqrt(2678) approx 52$. Bei $plus.minus 1 sigma$ liegen ca. $68.3 thin %$ aller Pulse im Intervall $[2626, 2730]$; bei $plus.minus 2 sigma$ ca. $95.4 thin %$ im Intervall $[2574, 2782]$.
  
  - *Teil b (Verhalten am Strahlteiler):*
    Ein kohärenter Zustand mit $#expval($N$) = 1000$ trifft auf einen asymmetrischen Strahlteiler mit Transmission $T = 90 thin %$ und Reflexion $R = 10 thin %$.
    - *Eingang:*
      $ #expval($N$)_("in") = 1000, quad Delta N_("in") = sqrt(1000) approx 31.62 quad arrow.r quad frac(Delta N, #expval($N$))_("in") = 1 / sqrt(1000) approx 3.16 thin % $
    - *Transmittierter Ausgang 1:*
      $ #expval($N_1$) = T dot #expval($N$)_("in") = 900, quad Delta N_1 = sqrt(900) = 30 quad arrow.r quad frac(Delta N_1, #expval($N_1$)) = 30 / 900 = 1 / 30 approx 3.33 thin % $
    - *Reflektierter Ausgang 2:*
      $ #expval($N_2$) = R dot #expval($N$)_("in") = 100, quad Delta N_2 = sqrt(100) = 10 quad arrow.r quad frac(Delta N_2, #expval($N_2$)) = 10 / 100 = 1 / 10 = 10.0 thin % $
    
    *Fazit:* Beide Einzelausgänge weisen ein größeres relatives Rauschen auf als der Eingangsstrahl. Ein Strahlteiler dämpft die absolute Leistung, erhöht jedoch das relative Schrotrauschen in den Teilbündeln.
]