#import "../template.typ": *

== Ein Photon und ein Strahlteiler

#intuition[
  Ein Strahlteiler teilt einen einfallenden klassischen Lichtstrahl makroskopisch in zwei Teilbündel auf: einen reflektierten Strahl mit Intensität $I_R = R I_"in"$ und einen transmittierten Strahl mit Intensität $I_T = T I_"in"$.
  
  Sendet man jedoch ein einzelnes Photon auf einen 50:50-Strahlteiler, so kann dieses unteilbare Energiepaket der Energie $E = h nu$ nicht räumlich zerschnitten oder halbiert werden. Das Photon entscheidet sich an zwei Detektoren rein stochastisch für genau einen Ausgang. Dieses Verhalten manifestiert den fundamentalen, nicht weiter reduzierbaren *intrinsischen Quantenzufall* der Natur.
]

=== Klassische Optik vs. Einzelphoton am Strahlteiler
Klassisch wird eine elektromagnetische Welle mit einfallender Intensität $I_"in"$ an einer dielektrischen Grenzschicht (dem Strahlteiler ST) in zwei kohärente Teilwellen zerlegt:
- Reflektierte Intensität: $I_R = R I_"in"$
- Transmittierte Intensität: $I_T = T I_"in"$
Unter Energieerhaltung gilt für einen verlustfreien Strahlteiler streng:
$ R + T = 1 $

Im Experiment mit einzelnen Photonen (erzeugt über stark abgeschwächte Laserpulse oder heraldisierte Einzelphotonenquellen mittels SPDC) treffen Photonen einzeln nacheinander auf den Strahlteiler:
- *Befund 1 (Unteilbarkeit):* Zwei Detektoren $D_1$ (im transmittierten Strahl) und $D_2$ (im reflektierten Strahl) registrieren niemals ein Koinzidenzsignal. Das Photon wird niemals in zwei Hälften der Energie $1/2 h nu$ zerlegt.
- *Befund 2 (Intrinsischer Quantenzufall):* Die Quantenmechanik kann für ein individuelles Photon *prinzipiell nicht vorhersagen*, welchen Ausgang es wählen wird:
  #math.equation(block: true, numbering: none, $ "Einzelnes Photon am Strahlteiler" arrow.r "intrinsischer Zufall!" $)
  Dieses Phänomen lässt sich direkt technisch nutzen: Registriert Detektor $D_1$ einen Klick, wird das Bit $0$ ausgegeben; klickt Detektor $D_2$, das Bit $1$. Man erhält einen physikalisch perfekten Quantenzufallszahlengenerator (QRNG).
- *Befund 3 (Statistische Vorhersagbarkeit des Ensembles):* Der Mittelwert über ein Ensemble vieler identisch präparierter Photonen sowie dessen statistische Fluktuationen (Poisson-Rauschen $Delta N = sqrt(#expval($N$))$) sind quantitativ exakt bestimmt. Bei einem 50:50-Strahlteiler ($R = T = 1/2$) beträgt die Nachweiswahrscheinlichkeit an jedem Detektor exakt:
  $ P_1 = T = 1/2, quad P_2 = R = 1/2 $

=== Pfadzustände als orthogonale Basiszustände
Um den Weg des Photons nach dem Strahlteiler mathematisch zu beschreiben, führen wir zwei Richtungszustände (Pfadzustände) ein:
- #ket($arrow.t$): Photon bewegt sich nach oben (reflektierter Pfad)
- #ket($arrow.b$): Photon bewegt sich nach unten bzw. geradeaus (transmittierter Pfad)

Da ein Photon, das nach oben fliegt, mit Sicherheit nicht nach unten fliegt, schließen sich die beiden Möglichkeiten gegenseitig aus. Die Zustände sind orthonormal:
$ #braket($arrow.t$, $arrow.t$) = 1, quad #braket($arrow.b$, $arrow.b$) = 1, quad #braket($arrow.t$, $arrow.b$) = #braket($arrow.b$, $arrow.t$) = 0 $

#diagram(caption: "Optischer 50:50-Strahlteiler für ein einzelnes Photon mit Pfadzuständen und Detektoren.", {
  import draw: *
  // Strahlteiler-Würfel und dielektrische Schicht
  rect((-1, -1), (1, 1), stroke: 0.8pt + luma(120), fill: luma(245))
  line((-1, -1), (1, 1), stroke: 1.8pt + rgb("1c499c"))
  content((0, -1.25), text(size: 8.5pt)[ST (50:50)], anchor: "north", padding: 2pt, fill: white)
  
  // Eingangsstrahl
  line((-3.4, 0), (-1, 0), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  content((-2.25, 0.35), text(size: 8.5pt)[Eingang: 1 Photon], anchor: "south", padding: 2pt, fill: white)
  
  // Transmittierter Pfad
  line((1, 0), (3.5, 0), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  content((2.2, -0.35), text(size: 8.5pt)[Pfad #ket($arrow.b$) ($T=1/2$)], anchor: "north", padding: 2pt, fill: white)
  
  // Reflektierter Pfad
  line((0, 1), (0, 3.2), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  content((0.5, 2.1), text(size: 8.5pt)[Pfad #ket($arrow.t$) ($R=1/2$)], anchor: "west", padding: 2pt, fill: white)
  
  // Detektor D1
  rect((3.5, -0.6), (4.0, 0.6), stroke: 1pt + black, fill: rgb("d0ebff"))
  content((4.25, 0), text(size: 8.5pt)[Detektor $D_1$], anchor: "west", padding: 2pt, fill: white)
  
  // Detektor D2
  rect((-0.6, 3.2), (0.6, 3.7), stroke: 1pt + black, fill: rgb("d0ebff"))
  content((0, 4.1), text(size: 8.5pt)[Detektor $D_2$], anchor: "south", padding: 2pt, fill: white)
})

#line(length: 100%, stroke: 0.5pt + luma(180))

== Ein Photon und zwei Strahlteiler in einem Interferometer

#intuition[
  Schaltet man zwei 50:50-Strahlteiler und zwei Spiegel zu einem Mach-Zehnder-Interferometer (MZI) zusammen, so führt eine klassische Wahrscheinlichkeitsbetrachtung zu einem dramatischen Widerspruch.
  
  Klassische Wahrscheinlichkeiten verlangen, dass das Photon nach dem ersten Strahlteiler entweder den oberen oder den unteren Pfad wählt. Am zweiten Strahlteiler müsste sich dieser Zufall wiederholen – an beiden Detektoren müsste stets mit $50 thin %$ Wahrscheinlichkeit ein Klick erfolgen, völlig unabhängig von einer Phasenverschiebung im Interferometerarm.
  
  Tatsächlich misst man jedoch vollständige Interferenz: Die Ausgangswahrscheinlichkeiten lassen sich durch Verschieben eines Glasblocks kontinuierlich zwischen $0 thin %$ und $100 thin %$ modulieren! Dies erzwingt die Erkenntnis, dass sich nicht Wahrscheinlichkeiten, sondern komplexe *Wahrscheinlichkeitsamplituden* kohärent überlagern.
]

=== Aufbau des Mach-Zehnder-Interferometers (MZI)
Das Interferometer besteht aus:
+ *Erster Strahlteiler (ST1):* Teilt den Eingangsstrahl in zwei räumliche Pfade auf:
  - Oberer Pfad: Pfad 4 (reflektiert, Richtung #ket($arrow.t$))
  - Unterer Pfad: Pfad 3 (transmittiert, Richtung #ket($arrow.b$))
+ *Zwei Umlenkspiegel (M1, M2):* Führen die beiden räumlich getrennten Pfade wieder aufeinander zu.
+ *Phasenschieber:* Ein dielektrischer Glasblock der Dicke $d$ und des Brechungsindex $n$ in einem der Pfade erzeugt eine kontrollierte optische Phasenverschiebung:
  $ phi = Delta k dot d = (2 pi) / lambda (n - 1) d $
+ *Zweiter Strahlteiler (ST2):* Überlagert die beiden Pfade wieder vor den Ausgängen:
  - Ausgang 5: Detektor $D_1$
  - Ausgang 6: Detektor $D_2$

#diagram(caption: "Schema des Mach-Zehnder-Interferometers mit zwei Strahlteilern, zwei Spiegeln und Phasenschieber.", {
  import draw: *
  // ST1 bei (0,0)
  rect((-0.5, -0.5), (0.5, 0.5), stroke: 0.8pt + luma(140), fill: luma(250))
  line((-0.5, -0.5), (0.5, 0.5), stroke: 1.5pt + rgb("1c499c"))
  content((0, -0.9), text(size: 8.5pt)[ST1], anchor: "north", padding: 2pt, fill: white)
  
  // Spiegel M1 bei (0,3)
  rect((-0.5, 2.5), (0.5, 3.5), stroke: 0.8pt + luma(140), fill: luma(250))
  line((-0.5, 3.5), (0.5, 2.5), stroke: 2pt + luma(60))
  content((-0.8, 3.0), text(size: 8.5pt)[M1], anchor: "east", padding: 2pt, fill: white)
  
  // Spiegel M2 bei (4,0)
  rect((3.5, -0.5), (4.5, 0.5), stroke: 0.8pt + luma(140), fill: luma(250))
  line((3.5, 0.5), (4.5, -0.5), stroke: 2pt + luma(60))
  content((4.0, -0.9), text(size: 8.5pt)[M2], anchor: "north", padding: 2pt, fill: white)
  
  // ST2 bei (4,3)
  rect((3.5, 2.5), (4.5, 3.5), stroke: 0.8pt + luma(140), fill: luma(250))
  line((3.5, 2.5), (4.5, 3.5), stroke: 1.5pt + rgb("1c499c"))
  content((4.8, 2.3), text(size: 8.5pt)[ST2], anchor: "north-west", padding: 2pt, fill: white)
  
  // Phasenschieber bei (2,3)
  rect((1.6, 2.7), (2.4, 3.3), stroke: 1pt + rgb("2b8a3e"), fill: rgb("ebfbee"))
  content((2.0, 3.7), text(size: 8.5pt)[Phase $phi$], anchor: "south", padding: 2pt, fill: white)
  
  // Strahlengang
  line((-2.0, 0), (-0.5, 0), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  content((-2.1, 0.4), text(size: 8.5pt)[Eingang #ket($arrow.t$)], anchor: "south-west", padding: 2pt, fill: white)
  
  // Pfad 4 (oben)
  line((0, 0.5), (0, 2.5), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  content((-0.6, 1.5), text(size: 8.5pt)[Pfad 4], anchor: "east", padding: 2pt, fill: white)
  line((0.5, 3), (1.6, 3), stroke: 1.5pt + rgb("c92a2a"))
  line((2.4, 3), (3.5, 3), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  
  // Pfad 3 (unten)
  line((0.5, 0), (3.5, 0), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  content((2.0, -0.4), text(size: 8.5pt)[Pfad 3], anchor: "north", padding: 2pt, fill: white)
  line((4, 0.5), (4, 2.5), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  
  // Ausgänge
  line((4.5, 3), (6.0, 3), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  rect((6.0, 2.6), (6.5, 3.4), stroke: 1pt + black, fill: rgb("d0ebff"))
  content((6.7, 3), text(size: 8.5pt)[$D_1$ (Ausgang 5)], anchor: "west", padding: 2pt, fill: white)
  
  line((4, 3.5), (4, 5.0), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  rect((3.6, 5.0), (4.4, 5.5), stroke: 1pt + black, fill: rgb("d0ebff"))
  content((4, 5.8), text(size: 8.5pt)[$D_2$ (Ausgang 6)], anchor: "south", padding: 2pt, fill: white)
})

=== Klassische Wellenoptik
In der klassischen Elektrodynamik interferieren die elektrischen Feldamplituden der beiden Teilstrahlen am zweiten Strahlteiler. Unter Berücksichtigung des Phasensprungs von $pi / 2$ bei Reflexion an einem dielektrischen Strahlteiler ergeben sich die Ausgangsintensitäten zu:
$ I_1(phi) = I_"in" cos^2(phi / 2) = 1/2 I_"in" (1 + cos phi) $
$ I_2(phi) = I_"in" sin^2(phi / 2) = 1/2 I_"in" (1 - cos phi) $

*Befunde der klassischen Wellenoptik:*
- Die beiden Ausgänge sind um $pi$ außer Phase ($180 degree$ phasenverschoben).
- Die Gesamtenergie bleibt stets strikt erhalten:
  $ I_"out" = I_1(phi) + I_2(phi) = I_"in" $
- Bei $phi = 0$ (konstruktive Interferenz an $D_1$) tritt das gesamte Licht an Ausgang 5 aus ($I_1 = I_"in"$, $I_2 = 0$).
- Bei $phi = pi$ (destruktive Interferenz an $D_1$) tritt das gesamte Licht an Ausgang 6 aus ($I_1 = 0$, $I_2 = I_"in"$).

=== Das Paradoxon: Scheitern klassischer Wahrscheinlichkeiten
Untersucht man das MZI mit einzelnen Photonen, so versagt die klassische stochastische Modellierung vollständig:

#herleitung(title: "Fehlschlag des klassischen Teilchenbildes")[
  *Annahme (Klassisches Teilchenbild):* Das Photon verhält sich wie ein klassisches Kügelchen und nimmt am ersten Strahlteiler ST1 entweder Pfad 4 (oben) oder Pfad 3 (unten). Da der Strahlteiler ein 50:50-Teiler ist, gilt:
  $ p(4) = 1/2, quad p(3) = 1/2 $
  
  Am zweiten Strahlteiler ST2 wird jedes Teilchen erneut mit $50 thin %$ Wahrscheinlichkeit reflektiert bzw. transmittiert:
  $ p(5 bar 4) = 1/2, quad p(6 bar 4) = 1/2 $
  $ p(5 bar 3) = 1/2, quad p(6 bar 3) = 1/2 $
  
  Nach dem Gesetz der totalen Wahrscheinlichkeit für disjunkte Pfade berechnet sich die Nachweiswahrscheinlichkeit an den Detektoren zu:
  $ p(5) = p(4) p(5 bar 4) + p(3) p(5 bar 3) = 1/2 dot 1/2 + 1/2 dot 1/2 = 1/4 + 1/4 = 1/2 $
  $ p(6) = p(4) p(6 bar 4) + p(3) p(6 bar 3) = 1/2 dot 1/2 + 1/2 dot 1/2 = 1/4 + 1/4 = 1/2 $
  
  *Widerspruch zum Experiment:* Das klassische Wahrscheinlichkeitsmodell sagt voraus, dass an beiden Detektoren stets exakt die Hälfte aller Photonen registriert wird – vollkommen *unabhängig von der Dicke $d$ des Glasblocks und der Phase $phi$*.
  
  Tatsächlich misst man experimentell aber auch bei einzelnen Photonen die quantenmechanische Interferenzkurve: Für $phi = 0$ schlägt Detektor $D_1$ mit $100 thin %$ Wahrscheinlichkeit an und $D_2$ niemals.
]

*Schlussfolgerung des Dozenten (Folie 1.5):*
Klassische Wahrscheinlichkeiten reichen fundamental nicht aus, um die experimentellen Befunde mit dem Photonbild in Einklang zu bringen. Das Photon kann nicht entweder den oberen oder den unteren Pfad genommen haben. Die quantenmechanische Beschreibung verlangt einen abstrakten Zustandsraum, in dem das Photon in einer *Superposition beider Pfade* existiert, sowie die Einführung von *Wahrscheinlichkeitsamplituden*.

#line(length: 100%, stroke: 0.5pt + luma(180))

== Quantenmechanischer Zustandsraum, Superposition und Skalarprodukt

#intuition[
  In der klassischen Punktmechanik ist der Zustand eines Teilchens durch seinen Ort $arrow(r)$ und seinen Impuls $arrow(p)$ im Phasenraum festgelegt.
  
  In der Quantenmechanik wird der Zustand eines Systems durch einen Vektor in einem abstrakten, komplexen Vektorraum – dem *Hilbertraum* $cal(H)$ – beschrieben. Lineare Überlagerungen (Superpositionen) von Zuständen sind wieder gültige Zustände. Superposition bedeutet physikalisch ein echtes *UND* und kein stochastisches *ENTWEDER-ODER*.
]

#definition(title: "Axiome des quantenmechanischen Zustandsraums")[
  + *Zustandsvektoren (Dirac-Kets):* Jeder physikalische Zustand eines Systems wird durch einen Ket-Vektor #ket($psi$) in einem komplexen Hilbertraum $cal(H)$ repräsentiert.
  + *Superpositionsprinzip (Linearität der QM):* Sind #ket($psi_1$) und #ket($psi_2$) zwei physikalisch mögliche Zustände des Systems, so ist auch jede beliebige Linearkombination
    $ #ket($psi$) = c_1 #ket($psi_1$) + c_2 #ket($psi_2$) quad (c_1, c_2 in CC) $
    wieder ein physikalisch möglicher Zustand. Der Zustandsraum ist bezüglich Linearkombinationen algebraisch abgeschlossen.
  + *Skalarprodukt (Bra-Ket-Klammer):* Jedem Paar von Zuständen #ket($alpha$), #ket($beta$) wird eine komplexe Zahl zugeordnet:
    $ #braket($alpha$, $beta$) in CC $
    wobei #bra($alpha$) als Element des dualen Raums (Bra) und #ket($beta$) als Vektor (Ket) bezeichnet wird (Diracs Bra-Ket-Notation).
]

=== Mathematische Eigenschaften des Hilbertraum-Skalarprodukts
Das Skalarprodukt im komplexen Hilbertraum erfüllt drei fundamentale Axiome:
+ *Konjugierte Symmetrie (Hermitezität):*
  $ #braket($alpha$, $beta$) = #braket($beta$, $alpha$)^* $
+ *Linearität im Ket (rechts) und Antilinearität im Bra (links):*
  $ #braket($alpha$, $c_1 beta + c_2 gamma$) = c_1 #braket($alpha$, $beta$) + c_2 #braket($alpha$, $gamma$) $
  $ #braket($c_1 beta + c_2 gamma$, $alpha$) = c_1^* #braket($beta$, $alpha$) + c_2^* #braket($gamma$, $alpha$) $
+ *Positive Definitheit und Norm:*
  $ #braket($alpha$, $alpha$) >= 0 quad "und" quad #braket($alpha$, $alpha$) = 0 arrow.l.r.double #ket($alpha$) = 0 $
  Die Norm (Länge) eines Zustands ist definiert als $norm(#ket($psi$)) = sqrt(#braket($psi$, $psi$))$. Ein physikalischer Zustand muss stets auf $1$ normiert sein:
  $ #braket($psi$, $psi$) = 1 $

=== Analogie zum dreidimensionalen Anschauungsraum $RR^3$
Auf den Folien wird die physikalische Bedeutung des Skalarprodukts durch den Vergleich mit dem gewöhnlichen Vektorraum $RR^3$ verdeutlicht:
- Im $RR^3$ lässt sich jeder Vektor $arrow(u)$ nach einer Orthonormalbasis ${arrow(e)_x, arrow(e)_y, arrow(e)_z}$ zerlegen:
  $ arrow(u) = u_x arrow(e)_x + u_y arrow(e)_y + u_z arrow(e)_z $
- Um die Komponente $u_x$ zu extrahieren, bildet man das euklidische Skalarprodukt:
  $ u_x = arrow(e)_x dot arrow(u) $
  *Didaktische Kernfrage des Dozenten (Folie 1.6):* Das Skalarprodukt $arrow(e)_x dot arrow(u)$ beantwortet präzise die Frage: *"Wieviel $arrow(e)_x$ ist im Vektor $arrow(u)$ enthalten?"*

Im $N$-dimensionalen quantenmechanischen Hilbertraum gilt exakt dieselbe Struktur:
- Gegeben sei eine diskrete Orthonormalbasis (ONB) ${#ket($alpha_i$)}$, für die gilt:
  $ #braket($alpha_i$, $alpha_j$) = delta_(i j) = cases(1 quad &"für" i = j, 0 quad &"für" i != j) $
- Ein beliebiger Zustand #ket($psi$) lässt sich als Superposition entwickeln:
  $ #ket($psi$) = sum_(i=1)^N c_i #ket($alpha_i$) quad "mit komplexen Koeffizienten" c_i in CC $
- Multipliziert man von links mit dem Bra-Vektor #bra($alpha_j$), so filtert die Orthonormalität den Koeffizienten $c_j$ heraus:
  $ #braket($alpha_j$, $psi$) = #bra($alpha_j$) sum_(i=1)^N c_i #ket($alpha_i$) = sum_(i=1)^N c_i #braket($alpha_j$, $alpha_i$) = sum_(i=1)^N c_i delta_(j i) = c_j $
  *Bedeutung:* Das quantenmechanische Skalarprodukt $c_j = #braket($alpha_j$, $psi$)$ quantifiziert exakt: *"Wieviel vom Basiszustand #ket($alpha_j$) steckt im Zustand #ket($psi$)?"*

=== Vollständigkeitsrelation (Eins-Operator)
Setzt man $c_i = #braket($alpha_i$, $psi$)$ in die Basisentwicklung ein, erhält man:
$ #ket($psi$) = sum_(i=1)^N #ket($alpha_i$) #braket($alpha_i$, $psi$) = ( sum_(i=1)^N #ketbra($alpha_i$, $alpha_i$) ) #ket($psi$) $
Da dies für jeden beliebigen Zustand #ket($psi$) gilt, folgt die fundamentale *Vollständigkeitsrelation*:
$ #op($bb(1)$) = sum_(i=1)^N #ketbra($alpha_i$, $alpha_i$) $
Der Ausdruck #ketbra($alpha_i$, $alpha_i$) stellt den Projektionsoperator auf den eindimensionalen Unterraum des Basiszustands #ket($alpha_i$) dar.

#line(length: 100%, stroke: 0.5pt + luma(180))

== Bornsche Interpretation und Wahrscheinlichkeitsamplituden

#intuition[
  In der Quantenphysik ist das Skalarprodukt $c_i = #braket($alpha_i$, $psi$)$ selbst keine direkt messbare Wahrscheinlichkeit, da es eine komplexe Zahl ist ($c_i in CC$).
  
  Max Born erkannte 1926, dass $c_i$ als *Wahrscheinlichkeitsamplitude* fungiert. Erst das *Betragsquadrat* $|c_i|^2$ liefert die reelle, experimentell messbare Wahrscheinlichkeit, das System im Basiszustand #ket($alpha_i$) vorzufinden. Da Amplituden komplexe Phasen tragen, können sie sich bei der Summation konstruktiv verstärken oder destruktiv auslöschen – die Quelle aller quantenmechanischen Interferenzeffekte.
]

#definition(title: "Bornsche Interpretation (Axiom der Quantenmechanik)")[
  Befindet sich ein Quantensystem im normierten Zustand
  $ #ket($psi$) = sum_(i=1)^N c_i #ket($alpha_i$) quad "mit" quad #braket($alpha_i$, $alpha_j$) = delta_(i j) $
  so ist die Wahrscheinlichkeit $P(alpha_j)$, bei einer Messung das System im Basiszustand #ket($alpha_j$) zu finden, gegeben durch das Betragsquadrat der Wahrscheinlichkeitsamplitude:
  $ P(alpha_j) = |#braket($alpha_j$, $psi$)|^2 = |c_j|^2 = c_j^* c_j $
  Aus der Gesamtwahrscheinlichkeit von $1$ folgt zwingend die Normierungsbedingung:
  $ sum_(j=1)^N P(alpha_j) = sum_(j=1)^N |c_j|^2 = #braket($psi$, $psi$) = 1 $
]

=== Komplexe Zahlen und Phasen
Jede komplexe Zahl $c = a + i b in CC$ lässt sich in der Gaußschen Zahlenebene in Polardarstellung schreiben (Folie 1.7):
$ c = |c| e^(i phi) = |c| (cos phi + i sin phi) = a + i b $
mit dem Betrag $|c| = sqrt(c c^*) = sqrt(a^2 + b^2)$ und der reellen Phase $phi = arctan(b / a)$.
Für das Betragsquadrat gilt stets:
$ |c|^2 = c dot c^* = (|c| e^(i phi)) dot (|c| e^(-i phi)) = |c|^2 $

=== Parametrisierung eines Zweizustandssystems
Betrachten wir das Photon am Strahlteiler als allgemeines Zweizustandssystem in der Orthonormalbasis ${#ket($arrow.t$), #ket($arrow.b$)}$:
$ #ket($psi$) = c_arrow.t #ket($arrow.t$) + c_arrow.b #ket($arrow.b$) = tilde(c)_arrow.t e^(i phi_arrow.t) #ket($arrow.t$) + tilde(c)_arrow.b e^(i phi_arrow.b) #ket($arrow.b$) $
Zunächst besitzt dieser Zustand vier reelle Parameter: zwei Amplitudenbeträge $tilde(c)_arrow.t, tilde(c)_arrow.b in RR$ und zwei reelle Phasen $phi_arrow.t, phi_arrow.b in [0, 2 pi)$.

Zwei physikalische Bedingungen reduzieren diese Freiheiten auf genau zwei Parameter:
+ *Reduktion durch Normierung (Ein Parameter $theta$ für die Beträge):*
  $ #braket($psi$, $psi$) = |c_arrow.t|^2 + |c_arrow.b|^2 = tilde(c)_arrow.t^2 + tilde(c)_arrow.b^2 = 1 $
  Diese Kreisgleichung wird durch trigonometrische Funktionen identisch erfüllt, wenn man einen Polarwinkel $theta in [0, pi]$ einführt:
  $ tilde(c)_arrow.t = cos(theta / 2), quad tilde(c)_arrow.b = sin(theta / 2) $
  (Der Halbwinkel $theta / 2$ stellt sicher, dass für $theta in [0, pi]$ sowohl Kosinus als auch Sinus stets positiv reell sind).
+ *Reduktion durch Irrelevanz der globalen Phase (Ein Parameter $phi$ für die Phase):*
  Klammert man die Phase $e^(i phi_arrow.t)$ des ersten Terms als globale Phase $phi_g = phi_arrow.t$ aus:
  $ #ket($psi$) = e^(i phi_g) [ cos(theta / 2) #ket($arrow.t$) + sin(theta / 2) e^(i (phi_arrow.b - phi_arrow.t)) #ket($arrow.b$) ] $
  Für jedes denkbare Skalarprodukt mit einem beliebigen Zustand #bra($beta$) gilt:
  $ |#braket($beta$, $e^(i phi_g) psi$)|^2 = |e^(i phi_g) #braket($beta$, $psi$)|^2 = e^(i phi_g) e^(-i phi_g) |#braket($beta$, $psi$)|^2 = |#braket($beta$, $psi$)|^2 $
  *Ergebnis:* Eine *globale Phase* $e^(i phi_g)$ hat keinerlei messbare Auswirkung auf quantenmechanische Wahrscheinlichkeiten und kann physikalisch willkürlich auf $phi_g = 0$ gesetzt werden.
  
  Messbar ist ausschließlich die *relative Phase* zwischen den beiden Basiszuständen:
  $ phi = phi_arrow.b - phi_arrow.t in [0, 2 pi) $

#definition(title: "Standarddarstellung auf der Blochkugel")[
  Jeder reine Zustand eines quantenmechanischen Zweizustandssystems lässt sich eindeutig parametrisieren durch:
  $ #ket($psi$) = cos(theta / 2) #ket($arrow.t$) + sin(theta / 2) e^(i phi) #ket($arrow.b$) $
  mit den Wertebereichen:
  $ theta in [0, pi], quad phi in [0, 2 pi) $
  Dies entspricht eineindeutig den Polarkoordinaten eines Punktes auf der Oberfläche einer Einheitskugel (der *Blochkugel*) mit dem reellen Blochvektor:
  $ arrow(r) = vec(x, y, z) = vec(sin theta cos phi, sin theta sin phi, cos theta) $
]

*Besondere Punkte auf der Blochkugel (Folie 1.7):*
- *Nordpol ($theta = 0$):* $arrow(r) = vec(0, 0, 1) arrow.r #ket($psi$) = #ket($arrow.t$)$
- *Südpol ($theta = pi$):* $arrow(r) = vec(0, 0, -1) arrow.r #ket($psi$) = e^(i phi) #ket($arrow.b$) tilde(=) #ket($arrow.b$)$
- *Äquator ($theta = pi / 2$):* Symmetrische 50:50-Superpositionen mit $cos(pi / 4) = sin(pi / 4) = 1 / sqrt(2)$:
  - Schnittpunkt mit $+x$-Achse ($phi = 0$): $1 / sqrt(2) (#ket($arrow.t$) + #ket($arrow.b$))$
  - Schnittpunkt mit $-x$-Achse ($phi = pi$): $1 / sqrt(2) (#ket($arrow.t$) - #ket($arrow.b$))$
  - Schnittpunkt mit $+y$-Achse ($phi = pi / 2$): $1 / sqrt(2) (#ket($arrow.t$) + i #ket($arrow.b$))$
  - Schnittpunkt mit $-y$-Achse ($phi = (3 pi) / 2$): $1 / sqrt(2) (#ket($arrow.t$) - i #ket($arrow.b$))$

#diagram(caption: "Die Blochkugel zur geometrischen Darstellung beliebiger reiner Zustände eines Zweizustandssystems.", {
  import draw: *
  // Kugelumriss und Äquator-Ellipse
  circle((0, 0), radius: 2.2, stroke: 1pt + black, fill: rgb("f8f9fa"))
  arc((0, 0), start: 0deg, stop: 360deg, radius: (2.2, 0.65), anchor: "origin", stroke: (thickness: 0.8pt, dash: "dashed", paint: luma(120)))
  
  // Koordinatenachsen
  // z-Achse
  line((0, -2.9), (0, 3.1), stroke: 1pt + black, mark: (end: ">"))
  content((0.2, 3.1), text(size: 8.5pt)[$+z$], anchor: "west", padding: 2pt, fill: white)
  content((-0.2, 2.35), text(size: 8.5pt)[Nordpol: #ket($arrow.t$)], anchor: "east", padding: 2pt, fill: white)
  content((0.2, -2.35), text(size: 8.5pt)[Südpol: #ket($arrow.b$)], anchor: "north-west", padding: 2pt, fill: white)
  
  // y-Achse
  line((-2.9, 0), (2.9, 0), stroke: 0.8pt + luma(100), mark: (end: ">"))
  content((2.9, -0.3), text(size: 8.5pt)[$+y$], anchor: "north-west", padding: 2pt, fill: white)
  
  // x-Achse (schräg nach vorne)
  line((1.5, 1.0), (-1.8, -1.2), stroke: 0.8pt + luma(100), mark: (end: ">"))
  content((-1.9, -1.5), text(size: 8.5pt)[$+x$], anchor: "north", padding: 2pt, fill: white)
  
  // Zustandspunkt P und Blochvektor
  line((0, 0), (1.3, 1.5), stroke: 1.6pt + rgb("c92a2a"), mark: (end: ">"))
  circle((1.3, 1.5), radius: 0.08, fill: rgb("c92a2a"))
  content((1.5, 1.8), text(size: 8.5pt)[#ket($psi$)], anchor: "south-west", padding: 2pt, fill: white)
  
  // Polarwinkel theta
  arc((0, 0), start: 90deg, stop: 49deg, radius: 0.9, anchor: "origin", stroke: 0.9pt + rgb("1c499c"))
  content((0.35, 1.0), text(size: 8.5pt)[$theta$], anchor: "south-west", padding: 2pt, fill: white)
  
  // Projektion auf xy-Ebene
  line((1.3, 1.5), (1.3, 0.2), stroke: (thickness: 0.7pt, dash: "dotted", paint: luma(80)))
  line((0, 0), (1.3, 0.2), stroke: (thickness: 0.7pt, dash: "dotted", paint: luma(80)))
  
  // Azimutwinkel phi
  arc((0, 0), start: -145deg, stop: 10deg, radius: 0.6, anchor: "origin", stroke: 0.9pt + rgb("2b8a3e"))
  content((0.5, -0.2), text(size: 8.5pt)[$phi$], anchor: "north-west", padding: 2pt, fill: white)
})

#line(length: 100%, stroke: 0.5pt + luma(180))

== Photon im Interferometer revisited

#intuition[
  Mit den Konzepten des Hilbertraums, der Dirac-Notation und der Transformationsmatrizen lässt sich das Mach-Zehnder-Interferometer nun quantenmechanisch exakt beschreiben.
  
  Jedes optische Bauteil wirkt als linearer, unitärer Operator auf den Zweizustandsvektor des Photons. Die Auswertung zeigt, dass der relative Phasenshift $phi$ im Interferometerarm den Quantenzustand auf der Blochkugel kontinuierlich rotiert, wodurch die Interferenz an den Detektoren quantitativ exakt reproduziert wird.
]

=== Matrixdarstellung im Zweizustandsraum
Wir identifizieren die orthonormalen Basiszustände mit den Standard-Spaltenvektoren des $CC^2$:
$ #ket($arrow.t$) <-> vec(1, 0), quad #ket($arrow.b$) <-> vec(0, 1) $
Ein allgemeiner Zustand #ket($psi$) besitzt damit die Vektordarstellung:
$ #ket($psi$) = a #ket($arrow.t$) + b #ket($arrow.b$) <-> a vec(1, 0) + b vec(0, 1) = vec(a, b) $
Das Skalarprodukt entspricht dem hermiteschen Standard-Vektorprodukt:
$ #braket($psi_1$, $psi_2$) <-> (a_1^*, b_1^*) vec(a_2, b_2) = a_1^* a_2 + b_1^* b_2 $

=== Transformationsmatrizen der optischen Bauteile
Jedes lineare optische Element wird durch eine $2 times 2$-Matrix repräsentiert:
+ *Strahlteiler:*
  Ein verlustfreier Strahlteiler mit Transmissionsgrad $T$ und Reflexionsgrad $R$ ($T + R = 1$) erzeugt bei Reflexion an der dielektrischen Schicht einen Phasensprung von $pi / 2$ (Faktor $e^(i pi / 2) = i$):
  $ #op($T$)_S = mat(sqrt(T), i sqrt(R); i sqrt(R), sqrt(T)) $
  Für den symmetrischen 50:50-Strahlteiler ($T = R = 1/2$) folgt:
  $ #op($T$)_S = 1 / sqrt(2) mat(1, i; i, 1) $
  *Nachweis der Unitarität (Wahrscheinlichkeitserhaltung):*
  $ #op($T$)_S^dagger #op($T$)_S = 1 / sqrt(2) mat(1, -i; -i, 1) dot 1 / sqrt(2) mat(1, i; i, 1) = 1/2 mat(1 + (-i)(i), i - i; -i + i, (-i)(i) + 1) = mat(1, 0; 0, 1) = #op($bb(1)$) $
+ *Phasenschieber:*
  Verzögert die Phase in einem Pfad um $phi$ gegenüber dem anderen:
  $ #op($T$)_"PHASE" = mat(e^(i phi), 0; 0, 1) $
+ *Spiegel (Pfadvertauschung / Flip):*
  Lenkt den oberen Pfad nach unten und den unteren nach oben:
  $ #op($T$)_M = mat(0, 1; 1, 0) $

#herleitung(title: "Schrittweise Zustandsentwicklung im Mach-Zehnder-Interferometer")[
  Wir verfolgen den Zustand des Photons vom Eingang bis zu den Detektoren (entsprechend der Vorlesungsrechnung auf den Folien 1.8):
  
  + *Schritt 1: Anfangszustand am Eingang:*
    Das Photon tritt von links im oberen Eingang ein:
    $ #ket($psi_0$) = #ket($arrow.t$) <-> vec(1, 0) $
  
  + *Schritt 2: Nach dem ersten Strahlteiler (ST1):*
    $ #ket($psi_1$) = #op($T$)_S #ket($psi_0$) <-> 1 / sqrt(2) mat(1, i; i, 1) vec(1, 0) = 1 / sqrt(2) vec(1, i) $
    In Bra-Ket-Schreibweise:
    $ #ket($psi_1$) = 1 / sqrt(2) (#ket($arrow.t$) + i #ket($arrow.b$)) = 1 / sqrt(2) (#ket($arrow.t$) + e^(i pi / 2) #ket($arrow.b$)) $
    Das Photon befindet sich nun in einer kohärenten 50:50-Superposition beider Pfade mit einer relativen Phase von $pi / 2$.
  
  + *Schritt 3: Nach Phasenschieber und Umlenkspiegeln:*
    Der obere Pfad erfährt die Phasenverschiebung $phi$, anschließend vertauschen die Spiegel die Pfade:
    $ vec(a_2, b_2) = mat(0, 1; 1, 0) mat(e^(i phi), 0; 0, 1) dot 1 / sqrt(2) vec(1, i) = 1 / sqrt(2) mat(0, 1; 1, 0) vec(e^(i phi), i) = 1 / sqrt(2) vec(i, e^(i phi)) $
    In Bra-Ket-Notation vor ST2:
    $ #ket($psi_2$) = 1 / sqrt(2) (i #ket($arrow.t$) + e^(i phi) #ket($arrow.b$)) $
  
  + *Schritt 4: Nach dem zweiten Strahlteiler (ST2):*
    $ vec(a_"out", b_"out") = 1 / sqrt(2) mat(1, i; i, 1) dot 1 / sqrt(2) vec(i, e^(i phi)) = 1/2 vec(i + i e^(i phi), i^2 + e^(i phi)) = 1/2 vec(i (1 + e^(i phi)), e^(i phi) - 1) $
    Der Endzustand vor den Detektoren lautet somit:
    $ #ket($psi_"out"$) = 1/2 i (1 + e^(i phi)) #ket($arrow.t$) + 1/2 (e^(i phi) - 1) #ket($arrow.b$) $
]

=== Berechnung der Nachweiswahrscheinlichkeiten
Nach der Bornschen Regel berechnen sich die Wahrscheinlichkeiten für einen Klick an den Detektoren $D_1$ (#bra($arrow.t$)) und $D_2$ (#bra($arrow.b$)):

$ P(D_1) = |#braket($arrow.t$, $psi_"out"$)|^2 = abs(1/2 i (1 + e^(i phi)))^2 = 1/4 |1 + e^(i phi)|^2 $
Mit der Eulerschen Formel $1 + e^(i phi) = 1 + cos phi + i sin phi$:
$ |1 + e^(i phi)|^2 = (1 + cos phi)^2 + sin^2 phi = 1 + 2 cos phi + cos^2 phi + sin^2 phi = 2 (1 + cos phi) $
Daraus folgt mit der Halbwinkelformel $cos^2(phi / 2) = 1/2 (1 + cos phi)$:
$ P(D_1) = 1/4 dot 2 (1 + cos phi) = 1/2 (1 + cos phi) = cos^2(phi / 2) $

Analog für Detektor $D_2$:
$ P(D_2) = |#braket($arrow.b$, $psi_"out"$)|^2 = abs(1/2 (e^(i phi) - 1))^2 = 1/4 |cos phi - 1 + i sin phi|^2 = 1/4 [ (cos phi - 1)^2 + sin^2 phi ] $
$ P(D_2) = 1/4 [ 2 - 2 cos phi ] = 1/2 (1 - cos phi) = sin^2(phi / 2) $

=== Physikalische Diskussion der Ergebnisse
- *Fall $phi = 0$ (gleiche optische Weglänge):*
  $ P(D_1) = cos^2(0) = 1, quad P(D_2) = sin^2(0) = 0 $
  Alle Photonen verlassen das Interferometer mit $100 thin %$ Sicherheit an Detektor $D_1$. Detektor $D_2$ registriert niemals ein Photon.
- *Fall $phi = pi$ (zusätzlicher Wegunterschied um $lambda / 2$):*
  $ P(D_1) = cos^2(pi / 2) = 0, quad P(D_2) = sin^2(pi / 2) = 1 $
  Der Zustand kippt vollständig: Alle Photonen landen an Detektor $D_2$.
- *Beliebiges $phi$:* Für alle anderen Phasen befindet sich das Photon vor der Messung in einer echten Superposition. Erst die Messung an den Detektoren lässt den Zustand kollabieren.

#definition(title: "Geometrische Deutung auf der Blochkugel")[
  Die Transformationen des MZI lassen sich elegant als Rotationen auf der Blochkugel beschreiben:
  + Der Strahlteiler $#op($T$)_S$ bewirkt eine $pi / 2$-Drehung um die $x$-Achse: Der Zustand wandert vom Nordpol ($#ket($arrow.t$)$) auf den Äquatorpunkt $(0, 1, 0)^T$.
  + Der Phasenschieber rotiert den Zustand um die $z$-Achse um den Winkel $phi$.
  + Der zweite Strahlteiler führt erneut eine $pi / 2$-Drehung um die $x$-Achse aus.
  
  Die Detektionswahrscheinlichkeit $P(D_1)$ entspricht direkt der Projektion des resultierenden Blochvektors auf die $z$-Achse:
  $ P(D_1) = 1/2 (1 + r_z) $
  Für $phi = 0$ zeigt der Blochvektor wieder exakt zum Nordpol ($r_z = +1 arrow.r P = 1$), für $phi = pi$ zum Südpol ($r_z = -1 arrow.r P = 0$).
]

#simulation("01_mzi_blochkugel.html", "Mach-Zehnder-Interferometer & 3D-Blochkugel")[
  Experimentiere interaktiv mit der Phasendifferenz $phi$, schalte zwischen kontinuierlicher Welle und Einzelphoton-Klicks um und verfolge die synchronisierte Bewegung des Zustandsvektors auf der drehbaren 3D-Blochkugel.
]

#line(length: 100%, stroke: 0.5pt + luma(180))

#uebung(title: "Bezug zu Blatt 02 und Blatt 03")[
  Die hier behandelten Konzepte bilden das exakte Fundament für die Aufgaben der Übungsblätter 02 und 03:

  *1. Blatt 02, Aufgabe 2.1 (3D-Hilbertraum und Basiszerlegung):*
  - Gegeben sind drei orthonormale Basiszustände ${#ket($b_1$), #ket($b_2$), #ket($b_3$)}$.
  - Es werden neue Zustände als Linearkombinationen definiert:
    $ #ket($a_1$) = 1 / sqrt(2) #ket($b_1$) + i / 2 (#ket($b_2$) + #ket($b_3$)) $
    $ #ket($a_2$) = 1 / sqrt(2) #ket($b_1$) - i / 2 (#ket($b_2$) + #ket($b_3$)) $
    $ #ket($a_3$) = i / sqrt(2) (#ket($b_2$) - #ket($b_3$)) $
  - Durch explizites Ausmultiplizieren unter Ausnutzung von $#braket($b_n$, $b_m$) = delta_(n m)$ wird gezeigt, dass ${#ket($a_k$)}$ wieder eine vollständige Orthonormalbasis bildet ($#braket($a_i$, $a_j$) = delta_(i j)$).
  - Die Koeffizienten der Rückentwicklung $#ket($b_j$) = sum_k c_(j k) #ket($a_k$)$ werden über das Skalarprodukt $c_(j k) = #braket($a_k$, $b_j$)$ bestimmt.
  - In der Vektordarstellung entsprechen die Basen den Einheits-Dreiervektoren, womit die Orthonormalität über das Standard-Skalarprodukt $(arrow(a)_i^*)^T arrow(a)_j$ verifiziert wird.

  *2. Blatt 02, Aufgabe 2.2 (Zweizustandssystem & Wahrscheinlichkeiten):*
  - Gegeben ist der Zustand:
    $ #ket($psi_c$) = sqrt(1/8) e^(i pi / 2) #ket($arrow.t$) + c #ket($arrow.b$) $
  - Aus der Normierung $#braket($psi_c$, $psi_c$) = 1/8 + |c|^2 = 1$ folgt zwingend $|c| = sqrt(7/8)$ und somit $c = sqrt(7/8) e^(i phi.alt)$.
  - Für $c = sqrt(7/8)$ werden die Nachweiswahrscheinlichkeiten $P(alpha_i) = |#braket($alpha_i$, $psi_c$)|^2$ berechnet:
    - Für #ket($alpha_1$) = #ket($arrow.t$): $P(alpha_1) = 1/8$
    - Für #ket($alpha_2$) = #ket($arrow.b$): $P(alpha_2) = 7/8$
    - Für die symmetrischen Superpositionen #ket($alpha_(3,4)$) = $1 / sqrt(2) (#ket($arrow.t$) plus.minus #ket($arrow.b$))$:
      $ P(alpha_(3,4)) = abs(1 / sqrt(2) (sqrt(1/8) e^(i pi / 2) plus.minus sqrt(7/8)))^2 = 1/2 abs(i / sqrt(8) plus.minus sqrt(7/8))^2 = 1/2 ( 1/8 + 7/8 ) = 1/2 $
  - Zudem wird die Orthonormalität von #ket($alpha_3$) und #ket($alpha_4$) bewiesen ($#braket($alpha_3$, $alpha_4$) = 0$, $#braket($alpha_3$, $alpha_3$) = 1$).

  *3. Blatt 02, Aufgabe 2.3 (Blochkugel-Parametrisierung):*
  - Der Zustand $#ket($psi_c$) = e^(i pi / 2) [ sqrt(1/8) #ket($arrow.t$) + sqrt(7/8) e^(i (3 pi / 2)) #ket($arrow.b$) ]$ wird in die Standardform gebracht.
  - Ablesen der Winkel:
    $ cos(theta_c / 2) = sqrt(1/8) arrow.r theta_c = 2 arccos(1 / sqrt(8)) approx 138.6 degree $
    $ phi_c = 3/2 pi = 270 degree $
  - Der dazu quantenmechanisch orthogonale Zustand ($#braket($beta$, $psi_c$) = 0$) lautet:
    $ #ket($beta$) = sqrt(7/8) #ket($arrow.t$) + sqrt(1/8) e^(i pi / 2) #ket($arrow.b$) $
    mit den Winkeln $theta_beta = 2 arccos(sqrt(7/8)) approx 41.4 degree$ und $phi_beta = pi / 2 = 90 degree$.
  - Die Blochvektoren sind exakt antiparallel ($arrow(r)_beta = -arrow(r)_c$), was zeigt, dass *quantenmechanisch orthogonale Zustände auf der Blochkugel antipodal ($180 degree$ gegenüberliegend)* liegen.

  *4. Blatt 03, Aufgabe 3.1 (Mach-Zehnder-Interferometer & Transfermatrizen):*
  - Verifiziert formal die Unitarität der Matrizen für Strahlteiler $#op($T$)_S$, Phasenschieber $#op($T$)_"PHASE"$ und Spiegel $#op($T$)_M$:
    $ #op($T$)_j^dagger #op($T$)_j = #op($bb(1)$) $
  - Berechnet schrittweise die Zustandsentwicklung in Zweiervektor- und Bra-Ket-Schreibweise.
  - Zeigt, dass der Endzustand durch $#ket($psi$) = e^(i (phi + pi / 2) / 2) [ cos(phi / 2) #ket($arrow.t$) + sin(phi / 2) #ket($arrow.b$) ]$ gegeben ist.
  - Reproduziert die Wahrscheinlichkeiten $P(D_1) = cos^2(phi / 2)$ und $P(D_2) = sin^2(phi / 2)$ sowie deren geometrische Interpretation als Projektion auf die $z$-Achse des Blochraums:
    $ P(D_1) = 1/2 (1 + r_z) $
]