#import "../template.typ": *

== Beobachtung und Anwendung von Materiewellen-Beugung

#intuition[
  Nachdem Louis de Broglie 1924 postuliert hatte, dass jedem bewegten Teilchen eine Materiewelle der Wellenlänge $lambda_"dB" = h / p$ zugeordnet ist, fehlte zunächst der direkte experimentelle Nachweis. Da das Plancksche Wirkungsquantum $h$ mit $approx 6.626 dot 10^(-34) thin "J s"$ verschwindend klein ist, liegen die De-Broglie-Wellenlängen selbst für mikroskopische Teilchen wie Elektronen typischerweise im Sub-Nanometerbereich ($10^(-10) thin "m" = 0.1 thin "nm"$).
  
  Klassische optische Spalte oder Gitter (Gitterkonstante $d approx 1 thin mu"m"$) waren um mehrere Größenordnungen zu grob, um makroskopische Beugungswinkel hervorzurufen. Der experimentelle Durchbruch gelang erst durch die Erkenntnis, dass die natürlichen Netzebenenabstände in regelmäßigen Kristallen exakt in der Größenordnung der atomaren De-Broglie-Wellenlänge liegen.
]

=== Historische Beugungsexperimente: Davisson-Germer und Thomson (1927)
Der erste zweifelsfreie Nachweis der Wellennatur massiver Teilchen gelang 1927 auf zwei komplementären Wegen:

+ *Das Davisson-Germer-Experiment (Reflexion an Einkristallen):*
  Clinton Davisson und Lester Germer bestrahlten die Oberfläche eines gereinigten Nickel-Einkristalls unter Normalinzidenz mit niederenergetischen Elektronen ($E = 54 thin "eV"$) und maßen die Intensität der elastisch reflektierten Elektronen als Funktion des Streuwinkels $alpha$ (Folie 2.8).
  - *Experimenteller Befund:* Bei einer kinetischen Energie von $E = 54 thin "eV"$ trat unter dem Streuwinkel $alpha approx 50 degree$ ein ausgeprägtes relatives Intensitätsmaximum auf.
  - *Klassische De-Broglie-Vorhersage:* Für $E = 54 thin "eV"$ berechnet sich der Impuls und die Wellenlänge zu:
    $ lambda_"dB" = h / sqrt(2 m_e E) = (1239.84 thin "eV nm") / sqrt(2 dot (511 thin 000 thin "eV") dot (54 thin "eV")) approx 0.167 thin "nm" = 1.67 thin "Å" $
  - *Bragg-Bedingung an der Kristalloberfläche:* Der Atomabstand im Nickelgitter entlang der Oberfläche betrug $d = 0.215 thin "nm"$. Für konstruktive Interferenz an einem Oberflächengitter gilt:
    $ d sin alpha = n lambda_"dB" quad arrow.r quad lambda = (0.215 thin "nm") dot sin(50 degree) approx 0.165 thin "nm" $
    Die gemessene Lage des Beugungspeaks stimmte innerhalb der Messgenauigkeit perfekt mit der De-Broglie-Formel überein.

+ *Das Experiment von George Paget Thomson (Transmission durch Polykristalle):*
  Zeitgleich durchstrahlte G. P. Thomson dünne polykristalline Metallfolien (Gold und Aluminium) mit schnellen Elektronen ($E approx 15$ bis $60 thin "keV"$) und fing die gebeugten Elektronen auf einer photographischen Platte ab.
  - *Beobachtung:* Es zeigten sich scharfe, konzentrische Interferenzringe (Debye-Scherrer-Ringe), die völlig identisch zu den Beugungsbildern von Röntgenstrahlen gleicher Wellenlänge an Pulverproben waren (Demtröder Abb. 3.18).
  - *Nobelpreis 1937:* Davisson und Thomson erhielten gemeinsam den Nobelpreis für Physik – eine bemerkenswerte historische Pointe: J. J. Thomson hatte 1906 den Nobelpreis für den Nachweis erhalten, dass das Elektron ein *Teilchen* ist; sein Sohn G. P. Thomson erhielt ihn 1937 für den Nachweis, dass das Elektron eine *Welle* ist.

*Handschriftliche Foliennotiz zum Beugungswinkel:*
Auf Folie 2.8 betont der Dozent: Bei typischen Beschleunigungsspannungen in Elektronenbeugungsapparaturen ergibt sich für einen Schirmabstand von $L = 1 thin "m"$ ein Beugungsring-Radius von $r approx 40 thin "cm"$:
$ frac(r, L) approx frac(40 thin "cm", 1 thin "m") = 0.4 quad arrow.r quad alpha approx 23 degree ! $
Elektronenbeugung liefert demnach makroskopisch riesige, mit bloßem Auge auf einem Fluoreszenzschirm sichtbare Beugungswinkel.

=== Vergleich: Elektronenbeugung vs. Röntgenstrahlung
Röntgenphotonen und Elektronen können dieselbe Wellenlänge besitzen ($lambda approx 0.1 thin "nm"$). Ihr physikalisches Wechselwirkungsverhalten unterscheidet sich jedoch grundlegend (Folie 2.8 Seite 2):
- *Röntgenstrahlung:* Besitzt keine elektrische Ladung. Sie wechselwirkt schwach elektromagnetisch mit der Elektronendichte der Atome und dringt viele Mikrometer bis Millimeter tief in den Kristall ein (*Volumenbeugung*).
- *Elektronen:* Tragen die Elementarladung $e$. Sie spüren das ungeschirmte elektrostatische Coulombpotential der Atomkerne und die Hüllenelektronen über elastische und inelastische Streuprozesse.
- *Geringe Eindringtiefe:* Elektronen besitzen im Energiebereich von $10$ bis $500 thin "eV"$ eine extrem geringe freie Weglänge ($lambda_"inel" approx 0.5$ bis $2 thin "nm"$). Sie werden praktisch ausschließlich an den obersten $1$ bis $3$ Atomlagen gestreut.
- *Anwendung:* Elektronenbeugung niederer Energie (*LEED* – Low-Energy Electron Diffraction) sowie RHEED (Reflection High-Energy Electron Diffraction) sind die sensitivsten spektroskopischen Werkzeuge zur Analyse von Festkörperoberflächen, Adsorbaten und Rekonstruktionen.

=== Beugung neutraler Teilchen: Neutronen und Atome
Da Beugung eine universelle Welleneigenschaft ist, tritt sie bei allen Quantenobjekten auf:

#definition(title: "Neutronenbeugung und Bragg-Reflexion")[
  Neutronen aus einem Kernreaktor werden durch elastische Stöße mit Moderatormaterialien (z. B. Paraffin oder schwerem Wasser) auf thermische Energien abgekühlt ($T approx 300 thin "K"$):
  $ E_"kin" approx frac(3, 2) k_B T approx 0.025 thin "eV" quad arrow.r quad lambda_"dB" = h / sqrt(2 m_n E_"kin") approx 0.18 thin "nm" $
  Trifft ein kollimierter thermischer Neutronenstrahl unter dem Winkel $alpha$ auf parallele Netzebenen mit Abstand $d$, lautet die Bragg-Bedingung:
  $ 2 d sin alpha = n lambda_"dB" $
  Da Neutronen ungeladen sind, besitzen sie eine enorme Eindringtiefe. Da sie zudem einen Eigenspin $s = 1/2$ und ein magnetisches Moment tragen, eignen sie sich herausragend zur Bestimmung magnetischer Kristallstrukturen (Antiferromagnetismus) und zur Lokalisierung leichter Atome (wie Wasserstoff in biologischen Makromolekülen), die für Röntgenstrahlen nahezu unsichtbar sind.
]

*Atombeugung an Oberflächen:*
Bereits 1930 demonstrierten Immanuel Estermann und Otto Stern die Beugung von Wasserstoffmolekülen und Heliumatomen an Lithiumfluorid-Kristallen ($"LiF"$).
- Ein Heliumatomstrahl aus einem Ofen ($T approx 300 thin "K"$, $v approx 800$ bis $1300 thin "m/s"$) besitzt $lambda_"dB" approx 0.08$ bis $0.12 thin "nm"$.
- Auf Folie 2.8 (Seite 4) wird der Beugungswinkel abgeschätzt:
  $ theta approx frac(lambda_"dB", d) approx 1.25 dot 10^(-4) thin "rad" $
- Da Neutralatome thermischer Energie nicht einmal in die oberste Atomlage eindringen können, tastet die Heliumbeugung rein die äußere quantenmechanische Elektronendichtekontur der Oberfläche ab (*Helium-Atom-Streuung*, HAS).
- *Detektion metastabiler Atome:* Energetisch angeregte Heliumatome im langlebigen metastabilen Zustand ($"He"^*$) schlagen beim Auftreffen auf eine Metallplatte Sekundärelektronen heraus (Auger-Deexzitation), die über ein Channeltron (Elektronenvervielfacher) als einzelne elektrische Strompulse nachgewiesen werden (Folie 2.9).

=== Materiewellen am Doppelspalt: Das Experiment von Bach et al. (2013)
Richard Feynman bezeichnete das Doppelspaltexperiment mit Elektronen in seinen berühmten *Lectures on Physics* als ein Phänomen, _"which has in it the heart of quantum mechanics. In reality, it contains the only mystery."_ Feynman ging damals davon aus, dass dieses Experiment ein reines Gedankenexperiment bleiben müsse, da die erforderlichen Dimensionen technisch unmöglich zu fertigen seien.

Im Jahr 2013 gelang Roger Bach, Damian Pope, Sy-Hwang Liou und Herman Batelaan (*New Journal of Physics* 15, 033018) die vollständige, kontrollierte Realisierung von Feynmans Gedankenexperiment:

#definition(title: "Parameter des kontrollierten Elektronen-Doppelspaltversuchs")[
  - *Elektronenenergie:* $E = 600 thin "eV"$, erzeugt durch eine thermionische Wolfram-Glühkathode und elektrostatische Linsen.
  - *De-Broglie-Wellenlänge:* 
    $ lambda_"dB" &= h / sqrt(2 m_e E) = (6.626 dot 10^(-34) thin "J s") / sqrt(2 dot 9.109 dot 10^(-31) thin "kg" dot 600 dot 1.602 dot 10^(-19) thin "J") \
      &approx 50.07 thin "pm" approx 50 thin "pm" $
  - *Kollimationsspalt:* Breite $b_"koll" = 2 thin mu"m"$, Höhe $10 thin mu"m"$, platziert im Abstand $15 thin "cm"$ von der Quelle.
  - *Doppelspalt:* Platziert $D = 30.5 thin "cm"$ hinter dem Kollimationsspalt. Zwei Spalte der Breite $b = 62 thin "nm"$ und Höhe $4 thin mu"m"$ mit einem Mittenabstand von $d = 272 thin "nm"$.
  - *Herstellung:* Mittels fokussiertem Gallium-Ionenstrahl (FIB, $30 thin "keV"$) in eine freitragende, $100 thin "nm"$ dünne Siliciumnitrid-Membran ($"Si"_3"N"_4$) gefräst und anschließend mit einer $2 thin "nm"$ dünnen Goldschicht bedampft, um elektrostatische Aufladungen zu verhindern.
  - *Verschiebbare Nanomaske:* Eine Maske mit einer Öffnung von $4.5 thin mu"m"$ Breite, die im Abstand von $240 thin mu"m"$ hinter dem Doppelspalt über einen piezoelektrischen Aktor präzise quer verschoben werden kann.
  - *Detektionssystem:* Eine elektrostatische Quadrupol-Linse vergrößert das Interferenzmuster auf eine zweidimensionale Mikrokanalplatte (MCP) mit nachgeschaltetem Phosphorschirm, dessen Lichtblitze von einer hochempfindlichen CCD-Kamera registriert werden.
]

#diagram(caption: "Aufbau des kontrollierten Elektronen-Doppelspaltversuchs nach Bach et al. mit beweglicher Nanomaske.", {
  import draw: *
  // Elektronenkanone links
  rect((-5.2, -0.65), (-3.6, 0.65), stroke: 1.2pt + black, fill: luma(220))
  content((-4.4, 0), align(center, text(size: 8pt)[$e^-$-Kanone \ $600 thin "eV"$]), anchor: "center")
  
  // Strahlachse
  line((-3.6, 0), (4.65, 0), stroke: (thickness: 0.6pt, dash: "dashed", paint: luma(140)))
  
  // Kollimationsspalt
  line((-2.8, -1.2), (-2.8, -0.15), stroke: 1.5pt + black)
  line((-2.8, 0.15), (-2.8, 1.2), stroke: 1.5pt + black)
  content((-2.8, 1.35), align(center, text(size: 8pt)[Kollimator \ ($2 thin mu"m"$)]), anchor: "south", padding: 2pt, fill: white)
  
  // Wellenfronten zwischen Kollimator und Doppelspalt
  arc((-2.8, 0), start: -30deg, stop: 30deg, radius: 1.0, anchor: "origin", stroke: 0.8pt + rgb("1c499c"))
  arc((-2.8, 0), start: -30deg, stop: 30deg, radius: 1.8, anchor: "origin", stroke: 0.8pt + rgb("1c499c"))
  
  // Doppelspalt
  line((-0.8, -1.3), (-0.8, -0.3), stroke: 1.5pt + black)
  line((-0.8, -0.15), (-0.8, 0.15), stroke: 1.5pt + black)
  line((-0.8, 0.3), (-0.8, 1.3), stroke: 1.5pt + black)
  content((-0.8, 1.4), align(center, text(size: 8pt)[Doppelspalt \ ($d = 272 thin "nm"$)]), anchor: "south", padding: 2pt, fill: white)
  
  // Verschiebbare Maske direkt dahinter
  rect((-0.5, 0.2), (-0.3, 1.1), fill: rgb("c92a2a"), stroke: 0.8pt + black)
  rect((-0.5, -1.1), (-0.3, -0.6), fill: rgb("c92a2a"), stroke: 0.8pt + black)
  content((-0.4, -1.4), text(size: 8.5pt)[Maske (Piezo)], anchor: "north", padding: 2pt, fill: white)
  
  // Beugungskeulen zum Detektor
  line((-0.8, 0.22), (2.8, 0.9), stroke: 1pt + rgb("1c499c"))
  line((-0.8, -0.22), (2.8, 0.9), stroke: 1pt + rgb("1c499c"))
  line((-0.8, 0.22), (2.8, 0), stroke: 1.2pt + rgb("1c499c"))
  line((-0.8, -0.22), (2.8, 0), stroke: 1.2pt + rgb("1c499c"))
  line((-0.8, 0.22), (2.8, -0.9), stroke: 1pt + rgb("1c499c"))
  line((-0.8, -0.22), (2.8, -0.9), stroke: 1pt + rgb("1c499c"))
  
  // Detektor (MCP + Schirm)
  rect((2.8, -1.4), (3.1, 1.4), stroke: 1pt + black, fill: rgb("d0ebff"))
  rect((3.1, -1.4), (3.3, 1.4), stroke: 1pt + black, fill: rgb("d3f9d8"))
  content((3.0, 1.6), text(size: 8.5pt)[MCP + Phosphor], anchor: "south", padding: 2pt, fill: white)
  
  // Kamera
  rect((3.8, -0.5), (4.65, 0.5), stroke: 1pt + black, fill: rgb("ffe8cc"))
  content((4.225, 0), text(size: 8pt)[CCD], anchor: "center")
  line((3.3, 0.5), (3.8, 0.3), stroke: 0.6pt + luma(100))
  line((3.3, -0.5), (3.8, -0.3), stroke: 0.6pt + luma(100))
})

#herleitung(title: "Räumliche Kohärenz und Einzelteilchen-Bedingung")[
  + *Räumliche Kohärenzbedingung:*
    Damit die beiden Spalte des Doppelspalts kohärent beleuchtet werden, muss das zentrale Beugungsmaximum des Kollimationsspalts in der Doppelspaltebene deutlich breiter sein als der Spaltabstand $d$.
    Der Abstand zwischen den ersten Beugungsminima der Einzelspaltbeugung am Kollimationsspalt beträgt im Abstand $D = 30.5 thin "cm"$:
    $ Delta x approx 2 frac(lambda_"dB" D, b_"koll") = 2 dot frac(50.07 dot 10^(-12) thin "m" dot 0.305 thin "m", 2 dot 10^(-6) thin "m") approx 1.53 dot 10^(-5) thin "m" approx 15 thin mu"m" $
    Da $Delta x approx 15 thin mu"m"$ fast sechzigmal größer ist als der Spaltabstand $d = 272 thin "nm"$, ist die Wellenfront über beide Spalte hinweg perfekt transversal kohärent.
  
  + *Ausschluss von Elektron-Elektron-Wechselwirkungen:*
    Die Intensität der Elektronenquelle wurde so weit gedrosselt, dass die Detektionsrate auf dem Schirm lediglich $R approx 1 thin "Hz"$ ($1 thin "Elektron/s"$) betrug.
    Bei einer Elektronenenergie von $E = 600 thin "eV"$ beträgt die Fluggeschwindigkeit:
    $ v = sqrt(frac(2 E, m_e)) approx 1.45 dot 10^7 thin "m/s" approx 0.05 c $
    Die Durchflugzeit durch die gesamte, etwa $1 thin "m"$ lange Vakuumapparatur beträgt nur:
    $ Delta t_"Flug" = frac(1 thin "m", 1.45 dot 10^7 thin "m/s") approx 6.9 dot 10^(-8) thin "s" = 69 thin "ns" $
    Der mittlere räumliche Abstand zwischen zwei aufeinanderfolgenden Elektronen im Strahl beträgt:
    $ bar(s) = v dot Delta t = (1.45 dot 10^7 thin "m/s") dot (1 thin "s") = 1.45 dot 10^7 thin "m" $
    (bzw. unter Berücksichtigung des vollen Raumwinkels $2.3 dot 10^6 thin "m"$). Zu jedem Zeitpunkt befindet sich mit überwältigender Wahrscheinlichkeit *höchstens ein einziges Elektron in der Apparatur*. Jedes Elektron interferiert ausschließlich mit sich selbst!
]

*Die beiden Kernbefunde nach Feynman:*
1. *Wellenaspekt (Kontrolle der Spalte):*
   - Maske verdeckt Spalt 2: Man misst die reine Einzelspalt-Intensitätsverteilung $P_1(x) = |phi.alt_1(x)|^2$.
   - Maske verdeckt Spalt 1: Man misst die verschobene Einzelspalt-Verteilung $P_2(x) = |phi.alt_2(x)|^2$.
   - Maske zentriert (beide Spalte offen): Man misst die Interferenzstruktur:
     $ P_(12)(x) = |phi.alt_1(x) + phi.alt_2(x)|^2 = P_1(x) + P_2(x) + 2 Re{phi.alt_1^*(x) phi.alt_2(x)} != P_1(x) + P_2(x) $
2. *Teilchenaspekt (Punktweiser Aufbau / Klicks):*
   Jedes Elektron erzeugt beim Auftreffen auf die Mikrokanalplatte genau einen punktförmigen Lichtblitz an einer scheinbar völlig zufälligen Position. Erst durch die zeitliche Akkumulation von tausenden Einzelereignissen über Stunden hinweg formt sich aus den diskreten Punkten die kontinuierliche Interferenzverteilung exakt heraus.

#simulation("05_elektronen_doppelspalt.html", "Elektronen-Doppelspalt (Einzelklick-Aufbau nach Bach et al.)")[
  Verschiebe die Piezo-Maske zwischen Einzelspalt 1, Doppelspalt und Einzelspalt 2 und sammle Elektronen-Klicks auf dem 2D-Detektorschirm, um den schrittweisen Aufbau von $P_(12)(x) = |phi.alt_1 + phi.alt_2|^2$ live zu verfolgen.
]

=== Beugung massiver Riesenmoleküle und die Dekohärenzgrenze
In der Arbeitsgruppe von Markus Arndt (Wien) wurde die Materiewellen-Interferenz an immer größeren Objekten nachgewiesen:
- $"C"_(60)$- und $"C"_(70)$-Fullerene ($M approx 720$ bis $840 thin "u"$, 1999).
- Komplexe organische Farbstoffmoleküle (Phthalocyanin, Tetraphenylporphyrin, Abb. 3.22).
- Bis hin zu künstlichen Riesenmolekülen und Clustern aus ca. $7500$ Natrium-Atomen mit einer Gesamtmasse von $M = 172 thin 000 thin "u"$ (*Nature* 2026).

*Fundamentale Fragestellung (Folie 2.8 Seite 6):*
_"Gibt es eine kritische Grenze, ab der die Quantenmechanik klassisch wird?"_
Die Antwort der modernen Quantenphysik lautet: *Nein, es gibt keine prinzipielle Massenobergrenze.* Der Übergang zur klassischen Physik wird durch *Dekohärenz* erzwungen:
Wird ein großes Molekül auf seinem Weg durch den Raum von einem thermischen Photon der Hintergrundstrahlung getroffen oder stößt es mit einem Restgasmolekül zusammen, so überträgt der Stoß Weg-Information in die Umgebung. Sobald die Umgebung prinzipiell "weiß", welchen Weg das Molekül genommen hat, bricht die quantenmechanische Phasenbeziehung zusammen und das Interferenzmuster wird vollständig ausgewaschen. Um Quanteninterferenz makroskopischer Objekte zu beobachten, muss die Wechselwirkung mit der Umwelt durch Ultrahochvakuum und kryogene Kühlung extrem unterdrückt werden.

#line(length: 100%, stroke: 0.5pt + luma(180))

== Atom-Interferometer

#intuition[
  Während optische Interferometer (wie das Michelson- oder Mach-Zehnder-Interferometer) Photonen an materiellen Strahlteilern spalten, kehrt die moderne Atomoptik dieses Prinzip um: 
  
  In einem *Atom-Interferometer* werden materielle Atome durch Lichtgitter oder mikrostrukturierte mechanische Gitter kohärent aufgespalten und wieder überlagert. Da Atome eine Ruhemasse $m > 0$, eine endliche elektrische Polarisierbarkeit und magnetische Momente besitzen, reagieren ihre quantenmechanischen Phasen extrem empfindlich auf Gravitationsfelder, Trägheitskräfte (Rotationen, Beschleunigungen) und elektromagnetische Potentiale. Sie stellen die heute präzisesten Quantensensoren der Physik dar.
]

=== Das Drei-Gitter-Mach-Zehnder-Interferometer
Auf den Vorlesungsfolien (Folie 2.9) wird das Funktionsprinzip eines mechanischen Drei-Gitter-Interferometers für Atomstrahlen (z. B. Natrium oder Cäsium) analysiert:
- Drei identische Transmissionsgitter mit Nanometer-Spaltabstand $d$ sind im gleichen Abstand $L$ hintereinander angeordnet.
- *Gitter 1 ($z = 0$, Strahlteiler):* Spaltet den einfallenden kollimierten Atomstrahl durch Beugung in die $0$. und $+1$. Ordnung auf. Die Beugungsamplitude pro Ordnung bezeichnen wir mit $eta$.
- *Gitter 2 ($z = L$, Spiegel):* Beugt die divergierenden Teilstrahlen zurück, sodass sie aufeinander zulaufen.
- *Gitter 3 ($z = 2 L$, Rekombinator / Analysator):* Am Ort der Wiedervereinigung interferieren die beiden Pfade (1) und (2).

#herleitung(title: "Wellenfunktion und Interferenz am Ausgang")[
  Die Wellenfunktionen der Atome auf den beiden Wegen (1) und (2) erfahren an den Gittern jeweils zwei Beugungs- bzw. Transmissionsprozesse (Gesamteffizienz $eta^2$):
  $ psi_1 = eta^2 e^(i k L_1), quad psi_2 = eta^2 e^(i k L_2) $
  Die Superposition am Ausgang lautet (Folie 2.9 Seite 2):
  $ psi_("tot") = psi_1 + psi_2 = eta^2 e^(i k L_1) + eta^2 e^(i k L_2) = eta^2 e^(i k L_1) (1 + e^(i k (L_2 - L_1))) $
  wobei $e^(i k L_1)$ als irrelevante globale Phase ausgeklammert werden kann.
  
  *Einfluss einer Gitterverschiebung um $Delta x$:*
  Wird das dritte Gitter transversal um die Strecke $Delta x$ verschoben, modulieren sich die Fourier-Koeffizienten gemäß (Folie 2.9 Seite 3):
  $ T(x - Delta x) &= sum_(n=-oo)^oo g_n e^(i n G (x - Delta x)) = sum_(n=-oo)^oo [ g_n e^(-i n G Delta x) ] e^(i n G x) \
    &= sum_(n=-oo)^oo [ g_n e^(-i 2 pi n frac(Delta x, d)) ] e^(i n G x) $
  Für den Interferenzterm zwischen Weg (1) (ungebeugt an Gitter 3, $n = 0$) und Weg (2) (gebeugt an Gitter 3, $n = 1$) resultiert eine zusätzliche Phasendifferenz:
  $ Delta phi.alt = 2 pi frac(Delta x, d) $
  Für symmetrische Pfadlängen ($L_1 = L_2 = L$) wird die interferierende Gesamtwelle:
  $ psi = eta^2 e^(i k L) [ 1 + e^(i 2 pi frac(Delta x, d)) ] $
  Die detektierte Zählrate oszilliert mit der Periode der Gitterkonstanten $d$:
  $ I(Delta x) = |psi|^2 prop abs(1 + e^(i 2 pi frac(Delta x, d)))^2 = 2 [ 1 + cos(2 pi frac(Delta x, d)) ] = 4 cos^2(pi frac(Delta x, d)) $
]

#diagram(caption: [Geometrie des mechanischen Drei-Gitter-Mach-Zehnder-Interferometers mit Gitterperiode $d$, Gitterabstand $L$ und transversaler Verschiebung $Delta x$ des dritten Gitters.], {
  import draw: *

  let draw-grating(x) = {
    for k in range(0, 9) {
      let y0 = -1.1 + k * 0.3
      line((x, y0), (x, y0 + 0.16), stroke: 2pt + black)
    }
  }

  // Drei Transmissionsgitter bei z = 0, L, 2L
  draw-grating(-3.0)
  draw-grating(0.0)
  draw-grating(3.0)

  // Gitter-Beschriftungen oben
  content((-3.0, 1.75), align(center, text(size: 8pt)[*Gitter 1* ($z = 0$) \ Strahlteiler]), anchor: "south", padding: 2pt)
  content((0.0, 1.75), align(center, text(size: 8pt)[*Gitter 2* ($z = L$) \ Spiegel]), anchor: "south", padding: 2pt)
  content((3.0, 1.75), align(center, text(size: 8pt)[*Gitter 3* ($z = 2 L$) \ Rekombinator]), anchor: "south", padding: 2pt)

  // Gitterperiode d links an Gitter 1 (oben an Stegmitten y = 1.08 und 1.38)
  line((-3.35, 1.08), (-3.10, 1.08), stroke: 0.6pt + luma(90))
  line((-3.35, 1.38), (-3.10, 1.38), stroke: 0.6pt + luma(90))
  line((-3.24, 0.80), (-3.24, 1.08), stroke: 0.7pt + black, mark: (end: ">"))
  line((-3.24, 1.66), (-3.24, 1.38), stroke: 0.7pt + black, mark: (end: ">"))
  content((-3.40, 1.23), text(size: 8pt)[$d$], anchor: "east", padding: 1pt)

  // Einlaufender kollimierter Atomstrahl
  line((-5.1, -0.5), (-3.05, -0.5), stroke: 1.5pt + black, mark: (end: ">"))
  content((-4.1, -0.32), text(size: 8pt)[Atomstrahl], anchor: "south", padding: 2pt)

  // Pfad 1 (unten -> oben rechts): 0. Ord. an Gitter 1, +1. Ord. an Gitter 2
  line((-3.0, -0.5), (0.0, -0.5), stroke: 1.5pt + rgb("1c499c"))
  content((-1.5, -0.68), text(size: 8pt, fill: rgb("1c499c"))[$0.$ Ord. (Pfad 1)], anchor: "north", padding: 2pt)
  line((0.0, -0.5), (3.0, 0.9), stroke: 1.5pt + rgb("1c499c"))
  content((1.75, 0.12), text(size: 8pt, fill: rgb("1c499c"))[$+1.$ Ord.], anchor: "north-west", padding: 2pt)

  // Pfad 2 (oben): +1. Ord. an Gitter 1, -1. Ord. an Gitter 2
  line((-3.0, -0.5), (0.0, 0.9), stroke: 1.5pt + rgb("2b8a3e"))
  content((-1.35, 0.35), align(center, text(size: 7.8pt, fill: rgb("2b8a3e"))[$+1.$ Ord. \ (Pfad 2)]), anchor: "south-east", padding: 2pt)
  line((0.0, 0.9), (3.0, 0.9), stroke: 1.5pt + rgb("2b8a3e"))
  content((1.5, 1.05), text(size: 8pt, fill: rgb("2b8a3e"))[$-1.$ Ord.], anchor: "south", padding: 2pt)

  // Knotenpunkte
  for p in ((-3.0, -0.5), (0.0, -0.5), (0.0, 0.9), (3.0, 0.9)) {
    circle(p, radius: 0.055, fill: black, stroke: none)
  }

  // Interferierender Ausgangsstrahl & Detektor
  line((3.0, 0.9), (4.65, 0.9), stroke: 1.6pt + rgb("c92a2a"), mark: (end: ">"))
  content((3.85, 1.08), text(size: 7.5pt, fill: rgb("c92a2a"))[Interferenz], anchor: "south", padding: 2pt)
  rect((4.65, 0.5), (5.95, 1.3), stroke: 1pt + black, fill: rgb("d0ebff"))
  content((5.30, 0.9), text(size: 8.5pt)[Detektor], anchor: "center")

  // Abstand L unten
  for gx in (-3.0, 0.0, 3.0) {
    line((gx, -1.15), (gx, -1.65), stroke: (thickness: 0.6pt, dash: "dashed", paint: luma(120)))
  }
  line((-2.95, -1.55), (-0.05, -1.55), stroke: 0.9pt + black, mark: (start: ">", end: ">"))
  content((-1.5, -1.65), text(size: 8.5pt)[$L$], anchor: "north", padding: 2pt)
  line((0.05, -1.55), (2.95, -1.55), stroke: 0.9pt + black, mark: (start: ">", end: ">"))
  content((1.5, -1.65), text(size: 8.5pt)[$L$], anchor: "north", padding: 2pt)

  // Transversale Verschiebung Delta x an Gitter 3
  line((3.35, -0.75), (3.35, 0.15), stroke: 1.1pt + rgb("c92a2a"), mark: (start: ">", end: ">"))
  content((3.50, -0.30), text(size: 8.5pt, fill: rgb("c92a2a"))[$Delta x$], anchor: "west", padding: 2pt)
})

=== Phasenverschiebung durch äußere Potentiale (Der De-Broglie-Brechungsindex)
Wird in einen der beiden Interferometerarme (z. B. Weg 2) ein konstantes äußeres Potential $V$ (z. B. über ein statisches elektrisches Feld $V = -1/2 alpha_"pol" E^2$) auf einer Wechselwirkungslänge $L$ eingebracht (Folie 2.9 Seite 5), ändert sich die lokale kinetische Energie:
$ E'_"kin" = E_"ges" - V = frac(planck^2 k'^2, 2 m) quad arrow.r quad k' = sqrt(k^2 - frac(2 m V, planck^2)) = k sqrt(1 - frac(V, E_"ges")) $

#definition(title: "Optischer Brechungsindex für Materiewellen")[
  In vollkommener Analogie zur Lichtoptik definiert man den *De-Broglie-Brechungsindex* eines Potentials:
  $ n_"dB" = frac(k', k) = frac(lambda_"dB"^"frei", lambda_"dB"^"Potential") = sqrt(1 - frac(V, E_"ges")) approx 1 - frac(V, 2 E_"ges") quad (V << E_"ges") $
  - Ein anziehendes Potential ($V < 0$) erhöht die kinetische Energie, verkürzt die De-Broglie-Wellenlänge und wirkt als optisch dichteres Medium ($n_"dB" > 1$).
  - Ein abstoßendes Potential ($V > 0$) verlangsamt die Atome, verlängert die Wellenlänge und wirkt als optisch dünneres Medium ($n_"dB" < 1$).
]

#herleitung(title: "Phasenverschiebung und Bedingung für destruktive Interferenz")[
  Die durch das Potential akkumulierte Phasendifferenz beträgt (Folie 2.9 Seite 6):
  $ Delta phi.alt &= (k - k') L = k L [ 1 - sqrt(1 - frac(V, E_"ges")) ] approx k L dot frac(V, 2 E_"ges") \
    &= k L dot frac(V, 2 dot frac(planck^2 k^2, 2 m)) = frac(m V L, planck^2 k_"dB") = frac(V L, planck v) $
  wobei $v = (planck k) / m$ die Teilchengeschwindigkeit ist. Die Phasenverschiebung entspricht exakt der potentiellen Energie multipliziert mit der Flugzeit $Delta t = L / v$, geteilt durch $planck$:
  $ Delta phi.alt = frac(V Delta t, planck) $
  
  Soll durch das Potential eine exakte Auslöschung (Phasensprung um $Delta phi.alt = pi$, Dunkelfeld) erzeugt werden, muss die Barrierenhöhe betragen (Folie 2.9 Seite 7):
  $ frac(m V L, planck^2 k_"dB") = pi quad arrow.r quad V = frac(planck^2 k_"dB", m) dot frac(pi, L) $
]

=== Lichtpulse als Strahlteiler: Das Kasevich-Chu-Interferometer
Moderne Hochpräzisions-Atominterferometer nutzen keine mechanischen Festkörpergitter mehr, da diese durch Van-der-Waals-Kräfte an den Stegwänden gestört werden können. Stattdessen werden Atome im freien Fall durch resonante Laserpulse manipuliert (*stimulierte Raman-Übergänge*, Kasevich & Chu 1991):

- Die Atome besitzen zwei langlebige Hyperfeinstruktur-Grundzustände $ket(g)$ und $ket(e)$ (z. B. beim Cäsium-133- oder Rubidium-87-Atom).
- Zwei gegenläufige Laserstrahlen mit Wellenvektoren $arrow(k)_1$ und $arrow(k)_2 approx -arrow(k)_1$ induzieren einen stimulierten Zwei-Photonen-Raman-Übergang.
- Bei jedem Übergang $ket(g) arrow.r ket(e)$ absorbiert das Atom ein Photon aus Strahl 1 und wird durch Strahl 2 zur stimulierten Emission gezwungen. Dabei erfährt das Atom einen wohldefinierten mechanischen Rückstoßimpuls:
  $ planck arrow(k)_"eff" = planck arrow(k)_1 - planck arrow(k)_2 approx 2 planck arrow(k)_L $

#definition(title: [Die Pulssequenz $pi/2$ – $pi$ – $pi/2$])[
  + *$pi/2$-Puls zur Zeit $t = 0$ (Strahlteiler):*
    Dauert genau so lange, dass das Atom in eine quantenmechanische $50:50$-Superposition aus Grund- und angeregtem Zustand gebracht wird:
    $ ket(g\, arrow(p)_0) quad arrow.r quad 1 / sqrt(2) ket(g\, arrow(p)_0) + 1 / sqrt(2) ket(e\, arrow(p)_0 + planck arrow(k)_"eff") $
    Der angeregte Teilchenast fliegt mit einer zusätzlichen Rückstoßgeschwindigkeit $arrow(v)_"rec" = (planck arrow(k)_"eff") / m$ davon. Die Wellenpakete trennen sich im Raum.
  
  + *$pi$-Puls zur Zeit $t = T$ (Spiegel):*
    Invertiert die internen Zustände und kehrt die Relativimpulse um ($ket(g) arrow.l.r ket(e)$):
    Der zuvor ruhende Ast erhält den Rückstoßimpuls und fliegt dem anderen hinterher, während der zuvor schnelle Ast abgebremst wird. Die beiden räumlich getrennten Trajektorien konvergieren wieder.
  
  + *$pi/2$-Puls zur Zeit $t = 2 T$ (Rekombinator):*
    Bringt die beiden am selben Raumpunkt eintreffenden Wellenpakete zur Interferenz und bildet die relative quantenmechanische Phase auf die Besetzungswahrscheinlichkeiten der Zustände $ket(g)$ und $ket(e)$ ab.
]

#diagram(caption: [Raum-Zeit-Trajektorien in einem Mach-Zehnder-Atominterferometer mit $pi/2$–$pi$–$pi/2$-Laserpulsen.], {
  import draw: *
  // Zeitachse vertikal
  line((-4.2, -1.8), (-4.2, 2.4), stroke: 1pt + black, mark: (end: ">"))
  content((-4.2, 2.6), text(size: 8.5pt)[Zeit $t$], anchor: "south", padding: 2pt, fill: white)
  
  // Zeitmarkierungen t = 0, T, 2T
  line((-4.3, -1.2), (-4.1, -1.2), stroke: 1pt + black)
  content((-4.5, -1.2), text(size: 8.5pt)[$t = 0$], anchor: "east", padding: 2pt, fill: white)
  line((-4.3, 0.2), (-4.1, 0.2), stroke: 1pt + black)
  content((-4.5, 0.2), text(size: 8.5pt)[$t = T$], anchor: "east", padding: 2pt, fill: white)
  line((-4.3, 1.6), (-4.1, 1.6), stroke: 1pt + black)
  content((-4.5, 1.6), text(size: 8.5pt)[$t = 2T$], anchor: "east", padding: 2pt, fill: white)
  
  // Laserpulse (horizontale gepunktete Linien)
  line((-3.5, -1.2), (3.8, -1.2), stroke: (thickness: 1.2pt, dash: "dashed", paint: rgb("c92a2a")))
  content((3.8, -1.2), text(size: 8.5pt)[$pi / 2$-Puls (Strahlteiler)], anchor: "west", padding: 2pt, fill: white)
  
  line((-3.5, 0.2), (3.8, 0.2), stroke: (thickness: 1.5pt, dash: "dashed", paint: rgb("c92a2a")))
  content((3.8, 0.2), text(size: 8.5pt)[$pi$-Puls (Spiegel)], anchor: "west", padding: 2pt, fill: white)
  
  line((-3.5, 1.6), (3.8, 1.6), stroke: (thickness: 1.2pt, dash: "dashed", paint: rgb("c92a2a")))
  content((3.8, 1.6), text(size: 8.5pt)[$pi / 2$-Puls (Rekombinator)], anchor: "west", padding: 2pt, fill: white)
  
  // Atomtrajektorien (Parallele Pfade)
  // Start bei (-1.0, -1.8) bis t = 0 (-1.0, -1.2)
  line((-1.0, -1.8), (-1.0, -1.2), stroke: 1.5pt + black)
  content((-1.0, -2.0), text(size: 8.5pt)[$ket(g\, p_0)$], anchor: "north", padding: 2pt, fill: white)
  
  // Zweig 1: bleibt |g> (geradeaus/schwach abgelenkt)
  line((-1.0, -1.2), (-1.0, 0.2), stroke: 1.5pt + rgb("1c499c"))
  content((-1.3, -0.5), text(size: 8.5pt)[$ket(g)$], anchor: "east", padding: 2pt, fill: white)
  
  // Zweig 2: wird |e> (erhält Rückstoßimpuls, wandert nach rechts)
  line((-1.0, -1.2), (1.4, 0.2), stroke: 1.5pt + rgb("2b8a3e"))
  content((0.45, -0.65), text(size: 8pt)[$ket(e\, p_0 + planck k_"eff")$], anchor: "north-west", padding: 2pt, fill: white)
  
  // Nach dem pi-Puls bei t = T vertauschen sich die Rollen:
  // Zweig 1 wird |e> und wandert nach rechts
  line((-1.0, 0.2), (1.4, 1.6), stroke: 1.5pt + rgb("2b8a3e"))
  
  // Zweig 2 wird |g> und fliegt geradeaus
  line((1.4, 0.2), (1.4, 1.6), stroke: 1.5pt + rgb("1c499c"))
  
  // Ausgänge nach t = 2T
  line((1.4, 1.6), (1.4, 2.2), stroke: 1.2pt + rgb("1c499c"), mark: (end: ">"))
  content((1.3, 2.35), text(size: 8.5pt)[Ausgang 1 ($ket(g)$)], anchor: "south-east", padding: 2pt, fill: white)
  
  line((1.4, 1.6), (2.4, 2.2), stroke: 1.2pt + rgb("2b8a3e"), mark: (end: ">"))
  content((2.5, 2.35), text(size: 8.5pt)[Ausgang 2 ($ket(e)$)], anchor: "south-west", padding: 2pt, fill: white)
  
  // Umschlossene Fläche
  content((0.65, 0.6), align(center, text(size: 8pt)[Fläche \ $cal(A)$]), anchor: "center", padding: 2pt, fill: white)
})

=== Gravitative Phasenverschiebung und Atomfontänen
Verläuft das Atominterferometer in einem homogenen Erdschwerefeld $arrow(g) = -g arrow(e)_z$, so spüren die Atome das Gravitationspotential $V(z) = m g z$.

#herleitung(title: "Herleitung der gravitativen Phasenverschiebung")[
  Befinden sich die beiden Pfade während der Zeit $t$ in unterschiedlichen Höhen $z_1(t)$ und $z_2(t) = z_1(t) + Delta h(t)$, beträgt die Differenz der potentiellen Energien:
  $ Delta V(t) = m g Delta h(t) $
  Da der obere Ast durch den ersten Laserpuls den Rückstoßimpuls $planck k_"eff"$ erhalten hat, trennen sich die Pfade mit der Geschwindigkeit $v_"rec" = (planck k_"eff") / m$:
  $ Delta h(t) = v_"rec" dot t = frac(planck k_"eff", m) t quad (0 <= t <= T) $
  
  Die gesamte Phasendifferenz ergibt sich durch Integration der Wirkung entlang der beiden klassischen Trajektorien bzw. direkt über die Phasenabfrage der Laserpulse an den Scheitelpunkten der Trajektorien:
  $ Delta phi.alt_"grav" = frac(1, planck) integral_0^(2 T) Delta V(t) d t = k_"eff" g T^2 $
]

*Relevante Zahlenwerte und experimentelle Realisierung (Folie 2.9 Seite 8):*
- In einer *Atomfontäne* werden lasergekühlte Cäsium- oder Rubidiumatome (Temperatur im Mikrokelvinbereich) senkrecht ballistisch nach oben geschossen.
- Auf Folie 2.9 (Seite 8) berechnet der Dozent für Cäsium-Atome ($m_("Cs") approx 133 thin "u"$):
  Ein winziger Höhenunterschied von wenigen Zentimetern führt zu einer Energiedifferenz von:
  $ Delta E = m_("Cs") g Delta h approx 13 thin mu"eV" $
- Bei Pulsabständen von $T approx 0.5 thin "s"$ (Flugzeit über $1 thin "s"$, Fallhöhe über $1 thin "m"$) erreicht die Phasenempfindlichkeit atemberaubende Werte:
  $ g plus.minus 10^(-9) g quad "bis" quad 10^(-10) g $
- *Anwendungsgebiete:*
  1. *Geodäsie und Geophysik:* Absolute Gravimetrie zur Detektion von Grundwasserspiegelschwankungen, Magmabewegungen und tektonischen Hebungen.
  2. *Inertialnavigation:* Driftfreie Beschleunigungsmesser und Gyroskope für U-Boote und Raumfahrt.
  3. *Präzisionstests der Grundlagenphysik:* Messung der Feinstrukturkonstante $alpha$ über den atomaren Photon-Rückstoß $planck / m$, Tests des Äquivalenzprinzips (Universalität des freien Falls) durch simultane Messung zweier unterschiedlicher Isotope (z. B. $""^(85)"Rb"$ vs. $""^(87)"Rb"$).

#line(length: 100%, stroke: 0.5pt + luma(180))

#uebung(title: "Bezug zu Blatt 07")[
  Die experimentellen und theoretischen Grundlagen der Elektroneninterferenz spiegeln sich detailliert in Aufgabe 7.2 des Übungsblatts 07 wider:

  *Aufgabe 7.2 (Doppelspaltversuch mit Elektronen nach Bach et al. 2013):*
  + *Experimenteller Aufbau und Dimensionen:*
    - Elektronenkanone ($E = 600 thin "eV"$).
    - Kollimationsschlitz: $b_"koll" = 2 thin mu"m"$, Höhe $10 thin mu"m"$, Abstand $15 thin "cm"$ von der Quelle.
    - Doppelspaltmaske: Abstand $D = 30.5 thin "cm"$ hinter dem Kollimator. Spaltbreite $b = 62 thin "nm"$, Mittenabstand $d = 272 thin "nm"$, Höhe $4 thin mu"m"$ mit $150 thin "nm"$ Stützsteg in der Mitte.
    - Substrat: Freitragende, $100 thin "nm"$ dünne Siliciumnitrid-Membran, per $"Ga"^+$-FIB ($30 thin "keV"$) gefräst und mit $2 thin "nm"$ Gold bedampft.
    - Verschiebbare Maske: Öffnung $4.5 thin mu"m"$ mal $20 thin mu"m"$, Abstand $240 thin mu"m"$ hinter dem Doppelspalt.
    - Detektionsspalt: $5 thin mu"m"$, Abstand $24 thin "cm"$ hinter den Ablenkplatten ($2 thin "cm"$ Plattenabstand).
    - Detektor: Elektrostatische Quadrupol-Linse, Mikrokanalplatte (MCP), Phosphorschirm und CCD-Kamera.

  + *De-Broglie-Wellenlänge:*
    $ lambda_"dB" = frac(h, sqrt(2 m_e E)) = frac(2 pi planck, sqrt(2 m_e E)) approx 50.07 thin "pm" approx 50 thin "pm" $

  + *Breite der Einzelspaltbeugung am Kollimationsspalt:*
    Mit dem Abstand $D = 30.5 thin "cm"$ und der Kollimatorbreite $b_"koll" = 2 thin mu"m"$ berechnet sich der Abstand zwischen den ersten Beugungsminima zu:
    $ Delta x approx 2 frac(lambda_"dB" D, b_"koll") = 2 dot frac(50.07 dot 10^(-12) thin "m" dot 0.305 thin "m", 2 dot 10^(-6) thin "m") approx 15.3 thin mu"m" approx 15 thin mu"m" $
    Dies ist fast sechzigmal breiter als der Doppelspaltabstand $d = 272 thin "nm"$ und belegt die exzellente transversale Kohärenz des Elektronenstrahls.

  + *Detektionsmechanismus und Bildersequenz:*
    - *MCP-Verstärkung:* Ein eintreffendes Einzelelektron löst an den Kanalwänden der Mikrokanalplatte Sekundärelektronen aus. Durch kaskadierte Lawinenbildung verlässt eine Ladungswolke von $10^6$ bis $10^7$ Elektronen den Kanal und erzeugt auf dem Phosphorschirm einen sichtbaren Lichtfleck, der von der CCD-Kamera registriert wird.
    - *Maskenverschiebung (Fig. 2):* Durch piezoelektrisches Verschieben der Nanomaske wird kontinuierlich von Einzelspalt 1 ($P_1$) über den offenen Doppelspalt ($P_(12)$) zu Einzelspalt 2 ($P_2$) geblendet.
    - *Punktweiser Aufbau (Fig. 3):* Bei einer Zählrate von ca. $1 thin "Hz"$ wird der deterministische Aufbau des Interferenzmusters aus einzelnen, scheinbar zufälligen Treffern visualisiert: von $2$ über $7$, $209$, $1004$ bis hin zu $6235$ detektierten Elektronen. Dies beweist das simultane Vorliegen von Welle- und Teilcheneigenschaften im selben quantenmechanischen Experiment.
]