#import "../template.typ": *

== Die Polarisation eines Photons – ein anderes Zwei-Zustandssystem

#intuition[
  Bisher haben wir das Photon im Mach-Zehnder-Interferometer über seinen räumlichen Pfad (oben/unten) als quantenmechanisches Zweizustandssystem beschrieben. Photonen besitzen jedoch noch einen weiteren fundamentalen Freiheitsgrad: ihre Polarisation.
  
  Klassisch schwingt das elektrische Feld einer transversalen Lichtwelle in der Ebene senkrecht zur Ausbreitungsrichtung. In der Quantenmechanik wird die Polarisation eines einzelnen Photons durch einen zweidimensionalen komplexen Zustandsvektor beschrieben. Da jede beliebige Polarisation (linear, zirkular oder elliptisch) durch kohärente Superposition zweier orthogonaler Referenzzustände darstellbar ist, liefert die Polarisation eine ideale physikalische Realisierung eines quantenmechanischen Qubits.
]

=== Klassische Beschreibung: Jones-Vektoren und Polarisationszustände
Betrachten wir eine ebene elektromagnetische Welle, die sich entlang der $+z$-Achse mit dem Wellenvektor $arrow(k) = k arrow(e)_z$ und der Frequenz $omega = c k$ ausbreitet. Das reelle elektrische Feld liegt vollständig in der $x$-$y$-Ebene:
$ arrow(E)(z,t) = E_0 "Re"{ arrow(e)_"pol" e^(i(k z - omega t)) } $
wobei $arrow(e)_"pol" in CC^2$ den komplexen Polarisationsvektor (Jones-Vektor) darstellt.

Je nach Phasenbeziehung und Amplitudenverhältnis der Feldkomponenten $E_x$ und $E_y$ unterscheidet man drei fundamentale Polarisationsformen (Folie 1.9):
+ *Lineare Polarisation:*
  Schwingen $E_x$ und $E_y$ in Phase, schwingt der resultierende Feldvektor auf einer festen Geraden unter dem Winkel $theta$ zur $x$-Achse:
  $ arrow(E)(z,t) = E_0 "Re"{ [ cos theta vec(1, 0) + sin theta vec(0, 1) ] e^(i(k z - omega t)) } $
  - Horizontal polarisiert ($theta = 0$): Schwingung rein entlang der $x$-Achse ($arrow(e)_x$).
  - Vertikal polarisiert ($theta = pi / 2$): Schwingung rein entlang der $y$-Achse ($arrow(e)_y$).
+ *Zirkulare Polarisation:*
  Die Amplituden in $x$ und $y$ sind betragsmäßig gleich groß ($1 / sqrt(2)$), besitzen jedoch eine Phasenverschiebung von exakt $pi / 2$ (Faktor $e^(plus.minus i pi / 2) = plus.minus i$):
  $ arrow(E)(z,t) = E_0 "Re"{ [ 1 / sqrt(2) vec(1, 0) + 1 / sqrt(2) vec(0, plus.minus i) ] e^(i(k z - omega t)) } $
  Zur zeitlichen Analyse werten wir das Feld am Ort $z = 0$ aus:
  - Für $t = 0$: $arrow(E)(0,0) prop vec(1, 0)$ (Feldvektor zeigt nach rechts).
  - Für eine kurze Zeitspanne $t = epsilon / omega$:
    $ arrow(E)(0, t) prop vec(cos(-epsilon), -sin(-epsilon)) approx vec(1 - epsilon^2 / 2, epsilon) $
    Der Feldvektor rotiert gegen den Uhrzeigersinn (Blick entgegen der Ausbreitungsrichtung $arrow(k)$). Dies entspricht der quantenoptischen Konvention für zirkulare Polarisation.
+ *Elliptische Polarisation:*
  Tritt bei beliebigem Amplitudenverhältnis und beliebiger Phasendifferenz $Delta phi != 0, pi$ auf; die Spitze des Feldvektors beschreibt eine Ellipse.

=== Quantenmechanische Basen des Polarisationsraums
Im quantenmechanischen Hilbertraum $cal(H)_2$ entspricht der Polarisationszustand einem normierten Ket-Vektor. Man definiert drei komplementäre Orthonormalbasen (Folie 1.9):

#definition(title: "Polarisationsbasen eines Photons")[
  + *Standardbasis (Horizontale/Vertikale Basis, $+$-Basis):*
    $ ket(H)_+ <-> vec(1, 0), quad ket(V)_+ <-> vec(0, 1) $
    mit der Orthonormalität $braket(H_+, H_+) = braket(V_+, V_+) = 1$ und $braket(H_+, V_+) = 0$.
  
  + *Diagonale Basis (Gedrehte Basis, $times$-Basis bei $45 degree$):*
    $ ket(V)_times = ket(+) = 1 / sqrt(2) (ket(H)_+ + ket(V)_+) <-> 1 / sqrt(2) vec(1, 1) $
    $ ket(H)_times = ket(-) = 1 / sqrt(2) (ket(H)_+ - ket(V)_+) <-> 1 / sqrt(2) vec(1, -1) $
    Orthogonalität: $braket(H_times, V_times) = 1/2 (braket(H_+, H_+) - braket(V_+, V_+)) = 1/2 (1 - 1) = 0$.
  
  + *Zirkulare Basis (Rechts- und Linkszirkular):*
    $ ket(R) = 1 / sqrt(2) (ket(H)_+ - i ket(V)_+) <-> 1 / sqrt(2) vec(1, -i) $
    $ ket(L) = 1 / sqrt(2) (ket(H)_+ + i ket(V)_+) <-> 1 / sqrt(2) vec(1, i) $
    Orthogonalität: $braket(R, L) = 1/2 (bra(H)_+ + i bra(V)_+) (ket(H)_+ + i ket(V)_+) = 1/2 (1 + i^2) = 0$.
]

#diagram(caption: [Polarisationsbasen im transversalen Koordinatensystem: Lineare $+$-Basis ($H$/$V$) und um $45 degree$ gedrehte $times$-Basis.], {
  import draw: *
  // Koordinatenachsen x und y
  line((-0.8, 0), (3.6, 0), stroke: 0.8pt + luma(120), mark: (end: ">"))
  content((3.6, -0.4), text(size: 8.5pt)[$x$ (horizontal)], anchor: "north-east", padding: 2pt, fill: white)
  line((0, -0.8), (0, 3.6), stroke: 0.8pt + luma(120), mark: (end: ">"))
  content((-0.4, 3.6), text(size: 8.5pt)[$y$ (vertikal)], anchor: "south-east", padding: 2pt, fill: white)
  
  // +-Basisvektoren
  line((0, 0), (2.4, 0), stroke: 1.8pt + rgb("c92a2a"), mark: (end: ">"))
  content((2.5, 0.4), text(size: 8.5pt)[$ket(H)_+$ (Bit 0)], anchor: "south-west", padding: 2pt, fill: white)
  
  line((0, 0), (0, 2.4), stroke: 1.8pt + rgb("c92a2a"), mark: (end: ">"))
  content((0.4, 2.5), text(size: 8.5pt)[$ket(V)_+$ (Bit 1)], anchor: "south-west", padding: 2pt, fill: white)
  
  // x-Basisvektoren (um 45 Grad rotiert)
  line((0, 0), (1.9, 1.9), stroke: 1.8pt + rgb("2b8a3e"), mark: (end: ">"))
  content((2.1, 2.1), text(size: 8.5pt)[$ket(V)_times$ (Bit 1, $+45 degree$)], anchor: "south-west", padding: 2pt, fill: white)
  
  line((0, 0), (1.9, -1.9), stroke: 1.8pt + rgb("2b8a3e"), mark: (end: ">"))
  content((2.1, -1.9), text(size: 8.5pt)[$ket(H)_times$ (Bit 0, $-45 degree$)], anchor: "north-west", padding: 2pt, fill: white)
  
  // Winkelbogen 45 Grad
  arc((0, 0), start: 0deg, stop: 45deg, radius: 1.1, anchor: "origin", stroke: 0.8pt + rgb("1c499c"))
  content((1.25, 0.45), text(size: 8.5pt)[$45 degree$], anchor: "west", padding: 2pt, fill: white)
})

#herleitung(title: "Übergangswahrscheinlichkeiten zwischen nicht-orthogonalen Basen")[
  Wird ein Photon im Zustand $ket(V)_times$ präpariert und mit einem linearen Polarisator gemessen, der auf die $+$-Basis eingestellt ist, berechnen sich die Wahrscheinlichkeiten über die Bornsche Regel:
  $ P(H_+) = |braket(H_+, V_times)|^2 = abs(bra(H)_+ dot 1 / sqrt(2) (ket(H)_+ + ket(V)_+))^2 = abs(1 / sqrt(2) dot 1)^2 = 1/2 $
  $ P(V_+) = |braket(V_+, V_times)|^2 = abs(bra(V)_+ dot 1 / sqrt(2) (ket(H)_+ + ket(V)_+))^2 = abs(1 / sqrt(2) dot 1)^2 = 1/2 $
  
  Ebenso liefert ein in $ket(R)$ präpariertes Photon bei einer Messung in der $+$- oder $times$-Basis vollkommen indeterministische Ergebnisse mit je $50 thin %$ Wahrscheinlichkeit:
  $ |braket(H_+, R)|^2 = 1/2, quad |braket(V_+, R)|^2 = 1/2, quad |braket(V_times, R)|^2 = 1/2, quad |braket(H_times, R)|^2 = 1/2 $
  Zwei Basen mit dieser Eigenschaft ($|braket(a_i, b_j)|^2 = 1/2$) heißen *mutuell unvoreingenommen (komplementär)*.
]

=== Geometrische Darstellung: Die Poincaré-Kugel
Auf den Folien (Folie 1.9) wird hervorgehoben: Die Blochkugel für den Polarisationszustand eines Photons wird in der Optik historisch als *Poincaré-Kugel* bezeichnet:
- *Nordpol ($+z$):* Zustand $ket(R)$ (rechtshändig zirkular).
- *Südpol ($-z$):* Zustand $ket(L)$ (linkshändig zirkular).
- *Äquatorebene ($z = 0$):* Alle linearen Polarisationszustände:
  - $+x$-Achse: $ket(H)_+$ (horizontal)
  - $-x$-Achse: $ket(V)_+$ (vertikal)
  - $+y$-Achse: $ket(V)_times = ket(+)$ (diagonal $+45 degree$)
  - $-y$-Achse: $ket(H)_times = ket(-)$ (antidiagonal $-45 degree$)
- *Kartesische Koordinaten:* Entsprechen den normierten Stokes-Parametern $(S_1, S_2, S_3)$.

=== Optische Verzögerungsplatten (Wellenplatten)
Verzögerungsplatten manipulieren den Polarisationszustand über Doppelbrechung (Anisotropie des Dielektrizitätstensors $chi^((1))$ bzw. $epsilon_r$):
- Typische Materialien: Kalkspat (Calcit, $"CaCO"_3$) mit $n_"ao" = n_o - 0.172$ oder Quarz.
- Die Platte der Dicke $d$ ist so geschnitten, dass die optische Achse parallel zur Oberfläche liegt.
- Das Licht spaltet sich in zwei Eigenwellen auf:
  - Schnelle Achse (horizontal): Brechungsindex $n_s$.
  - Langsame Achse (vertikal): Brechungsindex $n_l$ mit $n_l > n_s$.
- Nach Durchlaufen der Dicke $d$ resultiert eine optische Phasendifferenz:
  $ phi = Delta k dot d = (2 pi) / lambda (n_l - n_s) d $
- *Transfermatrix in der $+$-Basis:*
  $ op(M)(phi) = mat(1, 0; 0, e^(i phi)) $

*Wichtige Typen:*
+ *$lambda/4$-Plättchen (Viertelwellenlängenplatte):*
  $(n_l - n_s) d = lambda / 4 arrow.r phi = pi / 2$.
  $ op(M)_(lambda/4) = mat(1, 0; 0, i) $
  Wandelt linear diagonales Licht in zirkulares Licht um:
  $ op(M)_(lambda/4) ket(V)_times <-> mat(1, 0; 0, i) dot 1 / sqrt(2) vec(1, 1) = 1 / sqrt(2) vec(1, i) <-> ket(L) $
+ *$lambda/2$-Plättchen (Halbwellenlängenplatte):*
  $(n_l - n_s) d = lambda / 2 arrow.r phi = pi$.
  $ op(M)_(lambda/2) = mat(1, 0; 0, -1) $
  Spiegelt die lineare Polarisation an der schnellen optischen Achse:
  $ op(M)_(lambda/2) ket(V)_times <-> mat(1, 0; 0, -1) dot 1 / sqrt(2) vec(1, 1) = 1 / sqrt(2) vec(1, -1) <-> ket(H)_times $

#line(length: 100%, stroke: 0.5pt + luma(180))

== Das BB84-Protokoll – Quantenkryptographie

#intuition[
  In der klassischen Informationsübertragung kann ein verschlüsselter Text nur dann mathematisch absolut unknackbar sein, wenn der Schlüssel echt zufällig generiert wird, mindestens so lang wie die Nachricht selbst ist und exakt einmal verwendet wird (*One-Time-Pad* / Vernam-Chiffre). Das fundamentale Dilemma: Wie können zwei Parteien (Alice und Bob) einen solchen geheimen Schlüssel über große Distanzen austauschen, ohne dass ein Spion (Eve) ihn unbemerkt kopiert?
  
  Das BB84-Protokoll (Bennett & Brassard, 1984) löst dieses Schlüsselaustauschproblem durch Ausnutzung quantenmechanischer Grundgesetze: Da jede quantenmechanische Messung an nicht-orthogonalen Zuständen das System irreversibel stört und unbekannte Quantenzustände nicht geklont werden können, hinterlässt *jeder Abhörversuch unweigerlich messbare Fehler* in der Datenübertragung.
]

=== Grundidee und Kodierung
Quantenkryptographie überträgt *keine geheimen Botschaften*, sondern erzeugt einen *zufälligen, abhörsicheren Schlüssel* zwischen Sender Alice und Empfänger Bob. Der Schlüssel existiert vor der Übertragung an keinem Ort und kann daher vorher weder gestohlen noch manipuliert werden.

Alice und Bob nutzen zwei zueinander komplementäre (nicht-orthogonale) Polarisationsbasen:
$ "+-Basis:" quad {ket(H)_+, ket(V)_+}, wide times"-Basis:" quad {ket(H)_times, ket(V)_times} $
Die Bitwerte $0$ und $1$ werden in beiden Basen identisch kodiert:
- Bit $0$ $arrow.l.r$ Zustand $ket(H)_+$ (in der $+$-Basis) oder $ket(H)_times$ (in der $times$-Basis)
- Bit $1$ $arrow.l.r$ Zustand $ket(V)_+$ (in der $+$-Basis) oder $ket(V)_times$ (in der $times$-Basis)

#diagram(caption: "Ablauf des BB84-Quantenschlüsselaustauschs zwischen Alice und Bob mit Abhörversuch durch Eve.", {
  import draw: *
  // Alice Kasten
  rect((-6.0, 0.3), (-2.8, 2.7), stroke: 1.2pt + rgb("1c499c"), fill: rgb("e7f5ff"))
  content((-4.4, 2.2), text(size: 8.5pt)[*Alice*], anchor: "center")
  content((-4.4, 1.45), align(center, text(size: 8.5pt)[Zufallsbit & Basis \ ($+$, $times$)]), anchor: "center")
  content((-4.4, 0.75), text(size: 8.5pt)[Sendet Einzelphoton], anchor: "center")
  
  // Bob Kasten
  rect((2.8, 0.3), (6.0, 2.7), stroke: 1.2pt + rgb("1c499c"), fill: rgb("e7f5ff"))
  content((4.4, 2.2), text(size: 8.5pt)[*Bob*], anchor: "center")
  content((4.4, 1.45), align(center, text(size: 8.5pt)[Zufallsbasis ($+$, $times$) \ Misst Photon]), anchor: "center")
  content((4.4, 0.75), text(size: 8.5pt)[Rohschlüssel], anchor: "center")
  
  // Quantenkanal (horizontal oben)
  line((-2.8, 1.5), (-1.35, 1.5), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  line((1.35, 1.5), (2.8, 1.5), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  content((0, 2.9), text(size: 8.5pt)[Quantenkanal (Einzelphotonen)], anchor: "south", padding: 2pt, fill: white)
  
  // Eve in der Mitte
  rect((-1.35, 0.8), (1.35, 2.2), stroke: (thickness: 1.2pt, dash: "dashed", paint: rgb("e03131")), fill: rgb("fff5f5"))
  content((0, 1.75), text(size: 8.5pt)[*Eve (Spy)*], anchor: "center")
  content((0, 1.15), text(size: 8.5pt)[Messung stört!], anchor: "center")
  
  // Klassischer Kanal (unten)
  rect((-6.0, -1.9), (6.0, -0.6), stroke: 1pt + luma(140), fill: luma(250))
  content((0, -0.95), text(size: 8.5pt)[*Klassischer öffentlicher Kanal (Authentifiziert)*], anchor: "center")
  content((0, -1.48), text(size: 8.5pt)[1\. Basenabgleich (Sifting) #h(0.8em)|#h(0.8em) 2. Stichprobenvergleich (QBER-Test)], anchor: "center")
  
  // Verbindungspfeile
  line((-4.4, 0.3), (-4.4, -0.6), stroke: 1pt + luma(100), mark: (start: ">", end: ">"))
  line((4.4, 0.3), (4.4, -0.6), stroke: 1pt + luma(100), mark: (start: ">", end: ">"))
})

=== Das fünfstufige Protokoll im Detail
+ *Schritt 1: Quantenpräparation und Sendung (Alice)*
  Alice wählt für jeden Taktimpuls unabhängig und rein zufällig:
  - Ein Bit: $b in {0, 1}$
  - Eine Basis: $B_A in {+, times}$
  Sie präpariert genau ein einzelnes Photon im entsprechenden Polarisationszustand und sendet es über die Glasfaser oder Freistrahlstrecke an Bob.
+ *Schritt 2: Quantenmessung (Bob)*
  Bob wählt für jedes eintreffende Photon unabhängig von Alice zufällig eine Messbasis $B_B in {+, times}$ (z. B. durch einen polarisierenden Strahlteiler, der mit einem schnellen elektrooptischen Modulator zwischen $0 degree$ und $45 degree$ umgeschaltet wird) und registriert das Messergebnis.
+ *Schritt 3: Öffentlicher Basenabgleich (Sifting)*
  Nach der Übertragung aller Photonen kommunizieren Alice und Bob über einen klassischen, öffentlichen Kanal (z. B. Telefon oder Internet):
  - Sie nennen sich ausschließlich die *verwendeten Basen* ($B_A$ und $B_B$), *niemals jedoch die Bitwerte*!
  - Fälle, in denen $B_A = B_B$: Bob hat in derselben Basis gemessen wie Alice gesendet hat. Da die Basiszustände orthonormal sind, misst Bob ohne Störung mit $100 thin %$ Sicherheit exakt das von Alice gesendete Bit. Diese Bits werden behalten (*gesifteter Schlüssel*).
  - Fälle, in denen $B_A != B_B$: Bobs Messung lieferte rein zufällige Ergebnisse ($P = 1/2$). Diese Bits werden von beiden verworfen (im Mittel $50 thin %$ Verlust).
+ *Schritt 4: Abhörversuch durch Eve (Intercept-Resend-Attacke)*
  Kann ein Angreifer Eve die Photonen unbemerkt abhören?
  - *No-Cloning-Theorem:* Ein unbekannter Quantenzustand kann nicht geklont (perfekt kopiert) werden. Eve kann das Photon also nicht duplizieren, um eine Kopie zu behalten und das Original unverändert an Bob weiterzuleiten.
  - *Intercept-Resend:* Eve muss das Photon vor Bob abfangen, in einer geratenen Basis $B_E in {+, times}$ messen und ein neues Photon entsprechend ihrem Messergebnis an Bob weitersenden.
+ *Schritt 5: Stichprobenvergleich und Fehlerüberprüfung (QBER)*
  Alice und Bob wählen öffentlich eine repräsentative Stichprobe der gesifteten Bits aus und vergleichen die Bitwerte.
  - Wenn niemand abgehört hat, stimmen alle Bits dieser Stichprobe zu $100 thin %$ überein (Fehlerrate $"QBER" = 0$). Die verbleibenden Bits bilden den sicheren Schlüssel.
  - Hat Eve abgehört, generiert ihr Eingriff eine quantenmechanisch unvermeidbare Fehlerrate.

#herleitung(title: "Fehlerrate bei vollständigem Abhören durch Eve")[
  Betrachten wir den Fall, dass Alice und Bob dieselbe Basis gewählt haben ($B_A = B_B$, z. B. beide die $+$-Basis).
  
  + Da Eve Alices Basis nicht kennt, muss sie die Messbasis raten:
    - Mit Wahrscheinlichkeit $P = 1/2$ wählt Eve die richtige Basis ($B_E = +$). Sie misst das korrekte Bit, sendet den korrekten Zustand weiter, und Bob misst fehlerfrei ($0 thin %$ Fehler).
    - Mit Wahrscheinlichkeit $P = 1/2$ wählt Eve die falsche Basis ($B_E = times$).
  + Wählt Eve die falsche Basis, projiziert ihre Messung das Photon in einen der Zustände $ket(H)_times$ oder $ket(V)_times$.
  + Bob misst dieses veränderte Photon anschließend in der $+$-Basis:
    $ |braket(H_+, H_times)|^2 = 1/2, quad |braket(V_+, H_times)|^2 = 1/2 $
    Bob erhält also mit einer Wahrscheinlichkeit von $1/2$ das falsche Bit!
  
  Die gesamte Fehlerwahrscheinlichkeit (Quantum Bit Error Rate, QBER) im gesifteten Schlüssel beträgt daher:
  $ "QBER" = P(B_E != B_A) dot P("Fehler bei falscher Basis") = 1/2 dot 1/2 = 1/4 = 25 thin % $
  
  Bereits bei einer Abhörquote weniger Photonen steigt die Fehlerrate messbar über das unvermeidliche Detektorrauschen an. Alice und Bob bemerken den Spion sofort, verwerfen den Schlüssel und wissen, dass die Leitung kompromittiert wurde (Folie 1.10).
]

#simulation("02_polarisation_bb84.html", "Polarisation, Wellenplatten & BB84-Simulator")[
  Visualisiere in Tab A laufende Lichtwellen durch $lambda/4$- und $lambda/2$-Verzögerungsplatten im 3D-Querschnitt und führe in Tab B einen vollständigen BB84-Schlüsselaustausch mit zuschaltbarer Abhörerin Eve (QBER $approx 25 thin %$) durch.
]

#line(length: 100%, stroke: 0.5pt + luma(180))

== Retour zum Anfang der QM – Planck und die Schwarzkörperstrahlung

#intuition[
  Ende des 19. Jahrhunderts galt die Physik als nahezu vollendet: Mit Newtons Mechanik, Boltzmanns Thermodynamik und Maxwells Elektrodynamik schienen alle fundamentalen Naturgesetze verstanden.
  
  Doch bei der Untersuchung der thermischen Strahlung im Hohlraum stieß die klassische Theorie auf einen unüberwindbaren Widerspruch: Da das elektromagnetische Feld unendlich viele kurzwellige Moden besitzt und die klassische statistische Mechanik jeder Mode die thermische Energie $k_B T$ zuweist, müsste jeder erwärmte Hohlraum unendlich viel Energie im ultravioletten Bereich abstrahlen – die sogenannte *Ultraviolettkatastrophe*.
  
  Max Planck löste dieses fundamentale Rätsel im Dezember 1900 durch eine radikale Hypothese: Elektromagnetische Strahlung kann Energie nicht kontinuierlich, sondern nur in diskreten Portionen – den *Energiequanten* $E = h nu$ – aufnehmen und abgeben. Dies markiert die Geburtsstunde der gesamten Quantenphysik.
]

=== Der Schwarze Körper und das Hohlraummodell
Ein *Schwarzer Körper* ist ein idealisierter Körper, der alle auf ihn treffende elektromagnetische Strahlung jeder Frequenz vollständig absorbiert (spektrales Absorptionsvermögen $A(nu) = 1$).

#definition(title: "Kirchhoffsches Strahlungsgesetz (1859)")[
  Befindet sich ein Körper bei der Temperatur $T$ im thermodynamischen Strahlungsgleichgewicht, so ist das Verhältnis aus spektralem Emissionsvermögen $E(nu)$ und spektralem Absorptionsvermögen $A(nu)$ für alle Körper universell und identisch mit der spektralen Strahlungsdichte $S(nu, T)$ der Hohlraumstrahlung:
  $ frac(E(nu), A(nu)) = S(nu, T) $
  Da für den Schwarzen Körper per Definition $A(nu) = 1$ gilt, ist seine thermische Emission identisch mit der Strahlung eines Hohlraums:
  $ E_("schwarz")(nu, T) = S(nu, T) $
]

*Experimentelle Realisierung:* Ein großer, geschlossener Hohlraum des Volumens $V$, dessen Wände auf konstanter Temperatur $T$ gehalten werden, mit einer winzigen Austrittsöffnung $d A$ ($d A << A_("gesamt")$). Jeder Strahl, der von außen in die Öffnung eintritt, erfährt zahllos viele Reflexionen an den Wänden und wird praktisch zu $100 thin %$ verschluckt ($A approx 1$, Demtröder Abb. 3.1). Die aus der Öffnung austretende Strahlung ist daher idealer Natur.

=== Zusammenhang zwischen Energiedichte und austretender Intensität
Auf den Vorlesungsfolien (Folie 1.11, S. 2) leitet der Dozent den geometrischen Zusammenhang zwischen der räumlichen Energiedichte $rho_T (nu)$ im Hohlraum und der austretenden spektralen Bestrahlungsstärke $I(nu)$ her:
- Ein Volumenelement $d V$ im Abstand $r$ emittiert Kugelwellen mit Lichtgeschwindigkeit $c$.
- Nur der Bruchteil, der in den Raumwinkel der Öffnung $d A$ unter dem Polarwinkel $theta$ zur Flächennormale $arrow(e)_z$ fällt, tritt aus:
  $ d E_("out")(nu) d nu = frac(d A, 4 pi) rho_T (nu) d nu integral_0^(pi / 2) sin theta cos theta d theta integral_0^(2 pi) d phi.alt integral_0^(c d t) d r $
- Ausführung der Integrale:
  $ integral_0^(2 pi) d phi.alt = 2 pi, quad integral_0^(c d t) d r = c d t $
  $ integral_0^(pi / 2) sin theta cos theta d theta = [ 1/2 sin^2 theta ]_0^(pi / 2) = 1/2 $
- Zusammengesetzt:
  $ d E_("out")(nu) d nu = frac(d A, 4 pi) rho_T (nu) d nu dot 1/2 dot 2 pi dot c d t = 1/4 c rho_T (nu) d nu d A d t $
- Für die austretende Intensität (Leistung pro Flächeneinheit) folgt:
  $ I(nu) d nu = frac(d E_("out")(nu) d nu, d A d t) = c / 4 rho_T (nu) d nu $

#herleitung(title: "Herleitung der spektralen Modendichte im 3D-Hohlraum")[
  Betrachten wir nach Folie 1.11 (S. 4–6) stehende elektromagnetische Wellen in einem kubischen Hohlraum mit metallisch reflektierenden Wänden der Kantenlänge $L$ ($V = L^3$).
  
  + *Randbedingungen:* An den Metallwänden muss die tangentiale Komponente des elektrischen Feldes verschwinden ($arrow(E)_parallel = 0$). Dies erzwingt stehende Wellen mit Knoten an den Rändern:
    $ arrow(k) = (k_x, k_y, k_z) = vec(n_x, n_y, n_z) pi / L quad "mit" quad n_x, n_y, n_z in {1, 2, 3, dots} $
  
  + *Gitter im $k$-Raum:*
    Jeder Tripel $(n_x, n_y, n_z)$ entspricht einem Gitterpunkt im reziproken Raum. Das elementare Volumen pro Schwingungsmode beträgt:
    $ d V_k = (pi / L)^3 $
  
  + *Anzahl der Moden in einer Kugelschale:*
    Da alle $n_i > 0$ positiv sind, betrachten wir den ersten Oktanten (Faktor $1/8$) einer Kugel mit Radius $k = |arrow(k)| = (2 pi nu) / c$:
    $ V_k (k) = 1/8 dot 4/3 pi k^3 = pi / 6 k^3 = pi / 6 ((2 pi nu) / c)^3 = frac(4 pi^4, 3 c^3) nu^3 $
    Die Zahl aller Moden mit einer Frequenz kleiner als $nu$ ist:
    $ N(nu) = frac(V_k (k), d V_k) = frac(frac(4 pi^4, 3 c^3) nu^3, (pi / L)^3) = frac(4 pi, 3 c^3) nu^3 L^3 = frac(4 pi, 3 c^3) nu^3 V $
  
  + *Differentielle Modendichte inklusive Polarisation:*
    Da jede elektromagnetische Mode zwei voneinander linear unabhängige transversale Polarisationsrichtungen besitzt (Folie 1.11, S. 6: *"Jede Mode hat 2 Polarisationen"*), verdoppelt sich die Modenzahl:
    $ d N_nu = 2 dot frac(d N(nu), d nu) d nu = 2 dot [ frac(4 pi, c^3) nu^2 V ] d nu = frac(8 pi nu^2, c^3) V d nu $
    Die spektrale Modendichte pro Einheitsvolumen lautet somit exakt:
    $ frac(cal(N)_nu, V) d nu = frac(8 pi nu^2, c^3) d nu $
]

=== Klassische Physik: Das Rayleigh-Jeans-Gesetz und die UV-Katastrophe
In der klassischen statistischen Physik ordnet der Gleichverteilungssatz (Äquipartitionstheorem) jedem quadratischen Freiheitsgrad eines harmonischen Oszillators im thermischen Gleichgewicht die mittlere Energie $1/2 k_B T$ für die kinetische und $1/2 k_B T$ für die potentielle Energie zu:
$ expval(E_nu)_T^"klass" = k_B T $

Multipliziert man die Modendichte mit dieser kontinuierlichen mittleren Energie, erhält man das klassische *Rayleigh-Jeans-Gesetz* (1900/1905):
$ rho_T^"klass" (nu) d nu = frac(8 pi nu^2, c^3) k_B T d nu $
Drückt man die Dichte über $nu = c / lambda$ und $abs(frac(d nu, d lambda)) = c / lambda^2$ als Funktion der Wellenlänge aus:
$ rho_T^"klass" (lambda) d lambda = rho_T^"klass" (c / lambda) abs(frac(d nu, d lambda)) d lambda = frac(8 pi (c / lambda)^2, c^3) k_B T dot frac(c, lambda^2) d lambda = frac(8 pi k_B T, lambda^4) d lambda $

#definition(title: "Die Ultraviolettkatastrophe")[
  Für hohe Frequenzen ($nu arrow.r infinity$) bzw. kurze Wellenlängen ($lambda arrow.r 0$, Ultraviolettbereich) wächst die klassische Energiedichte quadratisch mit $nu^2$ bzw. mit $1 / lambda^4$ unbegrenzt an.
  
  Integriert man die Energiedichte über das gesamte Frequenzspektrum, divergiert das Integral:
  $ rho_("total")^"klass" = integral_0^infinity rho_T^"klass" (nu) d nu = frac(8 pi k_B T, c^3) integral_0^infinity nu^2 d nu arrow.r infinity $
  Dies würde bedeuten, dass jeder noch so schwach erwärmte Körper augenblicklich eine unendliche Leistung im UV- und Röntgenbereich abstrahlen müsste – ein eklatanter Widerspruch zur experimentellen Realität.
]

#diagram(caption: [Spektrale Energiedichte $rho(lambda)$: Plancksche Kurven im Vergleich zur klassischen Rayleigh-Jeans-Divergenz.], {
  import draw: *
  // Koordinatenachsen
  line((-0.2, 0), (6.0, 0), stroke: 1pt + black, mark: (end: ">"))
  content((6.0, -0.4), text(size: 8.5pt)[Wellenlänge $lambda$], anchor: "north-east", padding: 2pt, fill: white)
  line((0, -0.2), (0, 4.6), stroke: 1pt + black, mark: (end: ">"))
  content((-0.3, 4.6), text(size: 8.5pt)[Energiedichte $rho(lambda)$], anchor: "south-east", padding: 2pt, fill: white)
  
  // Glatte Kurven berechnen
  let pts-p1 = ((0.0, 0.0),) + range(1, 113).map(i => {
    let x = i * 0.05
    let y = 319.3 / (calc.pow(x, 5) * (calc.exp(4.4686 / x) - 1))
    (x, y)
  })
  let pts-p2 = ((0.0, 0.0),) + range(1, 113).map(i => {
    let x = i * 0.05
    let y = 15568.0 / (calc.pow(x, 5) * (calc.exp(11.42 / x) - 1))
    (x, y)
  })
  let pts-rj = range(0, 73).map(i => {
    let x = 2.01 + i * 0.05
    let y = 71.45 / calc.pow(x, 4)
    (x, y)
  })
  
  // Klassische Rayleigh-Jeans-Kurve (proportional zu 1/lambda^4, divergiert bei lambda -> 0)
  line(..pts-rj, stroke: (thickness: 1.5pt, dash: "dashed", paint: rgb("e03131")))
  content((2.15, 4.35), text(size: 8.5pt, fill: rgb("e03131"))[*Ultraviolettkatastrophe!*], anchor: "west", padding: 2pt, fill: white)
  content((2.45, 3.45), text(size: 8.5pt, fill: rgb("e03131"))[Klassisch: Rayleigh-Jeans ($prop 1/lambda^4$)], anchor: "west", padding: 2pt, fill: white)
  
  // Planck-Kurve T1 = 5800 K (hohe Temperatur)
  line(..pts-p1, stroke: 1.8pt + rgb("1c499c"))
  content((0.95, 3.88), align(center, text(size: 8.5pt, fill: rgb("1c499c"))[Planck \ ($T_1 = 5800 thin "K"$)]), anchor: "south", padding: 2pt, fill: white)
  
  // Planck-Kurve T2 = 3000 K (tiefere Temperatur)
  line(..pts-p2, stroke: 1.8pt + rgb("e67700"))
  content((2.65, 1.95), text(size: 8.5pt, fill: rgb("e67700"))[Planck ($T_2 = 3000 thin "K"$)], anchor: "west", padding: 2pt, fill: white)
  
  // Wiensches Verschiebungsgesetz Markierungen
  line((0.9, 0), (0.9, 3.8), stroke: (thickness: 0.6pt, dash: "dotted", paint: luma(100)))
  content((0.9, -0.35), text(size: 8.5pt)[$lambda_max (T_1)$], anchor: "north", padding: 2pt, fill: white)
  line((2.3, 0), (2.3, 1.7), stroke: (thickness: 0.6pt, dash: "dotted", paint: luma(100)))
  content((2.3, -0.35), text(size: 8.5pt)[$lambda_max (T_2)$], anchor: "north", padding: 2pt, fill: white)
})

=== Plancks Quantenhypothese und das Strahlungsgesetz
Planck erkannte: Die Modendichte $frac(8 pi nu^2, c^3)$ aus der Elektrodynamik ist exakt richtig. Der Fehler liegt in der klassischen Thermodynamik der mittleren Modenenergie $expval(E_nu)_T$!

#definition(title: "Plancks Quantenhypothese (1900)")[
  Die Schwingungsmoden des Hohlraums können Energie nicht kontinuierlich austauschen, sondern nur in ganzzahligen Vielfachen eines kleinsten elementaren *Wirkungsquantums* $h$:
  $ E_n = n dot h nu quad (n in {0, 1, 2, dots}) $
  wobei $h = 6.626 dot 10^(-34) thin "J s"$ das *Plancksche Wirkungsquantum* bezeichnet.
]

#herleitung(title: "Quantenstatistische Herleitung der mittleren Modenenergie")[
  Im thermischen Gleichgewicht bei Temperatur $T$ ist die Besetzungswahrscheinlichkeit für ein Energieniveau $E_n = n h nu$ durch den Boltzmann-Faktor $p(E_n) prop e^(-E_n / (k_B T))$ gegeben:
  $ p(n) = frac(e^(-(n h nu) / (k_B T)), Z) $
  mit der kanonischen Zustandssumme $Z$. Mit der Abkürzung $q = e^(-(h nu) / (k_B T)) < 1$ summiert sich $Z$ über eine geometrische Reihe:
  $ Z = sum_(n=0)^infinity q^n = frac(1, 1 - q) $
  
  Der Erwartungswert der Modenenergie berechnet sich über (Folie 1.11, S. 8):
  $ expval(E_nu)_T = sum_(n=0)^infinity (n h nu) p(n) = frac(h nu sum_(n=0)^infinity n q^n, sum_(n=0)^infinity q^n) $
  Unter Verwendung der Identität für abgeleitete geometrische Reihen $sum_(n=0)^infinity n q^n = frac(q, (1 - q)^2)$:
  $ expval(E_nu)_T = h nu dot frac(frac(q, (1 - q)^2), frac(1, 1 - q)) = h nu frac(q, 1 - q) = frac(h nu, q^(-1) - 1) $
  Setzt man $q^(-1) = e^((h nu) / (k_B T))$ wieder ein, folgt das fundamentale Ergebnis:
  $ expval(E_nu)_T = frac(h nu, e^((h nu) / (k_B T)) - 1) $
  Der Faktor $frac(1, e^((h nu) / (k_B T)) - 1) = expval(n)$ ist die *Bose-Einstein-Besetzungszahl* für Photonen (Folie 1.11, S. 8).
]

#definition(title: "Plancksches Strahlungsgesetz")[
  Durch Multiplikation der klassischen Modendichte mit der quantenmechanischen mittleren Energie pro Mode ergibt sich die exakte spektrale Energiedichte:
  $ rho_T^"QM" (nu) d nu = [ frac(8 pi nu^2, c^3) ] dot [ h nu ] dot [ frac(1, e^((h nu) / (k_B T)) - 1) ] d nu = frac(8 pi h nu^3, c^3) frac(1, e^((h nu) / (k_B T)) - 1) d nu $
  bzw. in der Wellenlängendarstellung ($nu = c / lambda$):
  $ rho_T^"QM" (lambda) d lambda = frac(8 pi h c, lambda^5) frac(1, e^((h c) / (lambda k_B T)) - 1) d lambda $
]

=== Grenzfälle des Planckschen Strahlungsgesetzes
+ *Klassischer Grenzfall (Rayleigh-Jeans für niedrige Frequenzen / hohe Temperaturen):*
  Für $h nu << k_B T$ entwickeln wir die Exponentialfunktion in eine Taylorreihe: $e^x - 1 approx x$:
  $ e^((h nu) / (k_B T)) - 1 approx frac(h nu, k_B T) quad arrow.r quad expval(E_nu)_T approx frac(h nu, frac(h nu, k_B T)) = k_B T $
  Damit geht das Plancksche Gesetz im Grenzfall kleiner Frequenzen exakt in das klassische Rayleigh-Jeans-Gesetz über ($rho_T^"QM" (nu) arrow.r rho_T^"klass" (nu)$), in strikter Übereinstimmung mit Bohrs Korrespondenzprinzip.
+ *Wienscher Grenzfall (Hohe Frequenzen / niedrige Temperaturen):*
  Für $h nu >> k_B T$ dominiert der Exponentialterm im Nenner: $e^((h nu) / (k_B T)) - 1 approx e^((h nu) / (k_B T))$:
  $ rho_T^"QM" (nu) approx frac(8 pi h nu^3, c^3) e^(-(h nu) / (k_B T)) $
  Die Energiedichte fällt für $nu arrow.r infinity$ exponentiell gegen null ab. Die Ultraviolettkatastrophe ist vollständig eliminiert!

=== Folgesätze: Stefan-Boltzmann und Wien
Aus der Integration bzw. Extremwertbildung des Planckschen Gesetzes folgen zwei fundamentale historische Strahlungsgesetze (Folie 1.11, S. 9):

#definition(title: "Stefan-Boltzmann-Gesetz")[
  Die gesamte Energiedichte im Hohlraum über alle Frequenzen skaliert mit der vierten Potenz der absoluten Temperatur:
  $ rho_("total") = integral_0^infinity rho_T (nu) d nu = a T^4 quad "mit" quad a = frac(8 pi^5 k_B^4, 15 c^3 h^3) $
  Die von der Oberfläche eines Schwarzen Körpers abgestrahlte Gesamtintensität beträgt:
  $ I = c / 4 rho_("total") = sigma T^4 $
  mit der universellen *Stefan-Boltzmann-Konstante*:
  $ sigma = frac(2 pi^5 k_B^4, 15 c^2 h^3) approx 5.67 dot 10^(-8) thin "W/(m"^2 "K"^4")" $
]

#definition(title: "Wiensches Verschiebungsgesetz")[
  Die Lage des Maximums der spektralen Strahlungsverteilung verschiebt sich linear mit der Temperatur:
  - Im Frequenzspektrum ($frac(d rho(nu), d nu) = 0$):
    $ nu_max = frac(2.82, h) k_B T approx 5.88 dot 10^(10) thin "Hz/K" dot T $
  - Im Wellenlängenspektrum ($frac(d rho(lambda), d lambda) = 0$):
    $ lambda_max dot T = b approx 2.898 dot 10^(-3) thin "m K" $
  mit der Wienschen Verschiebungskonstante $b$. Je heißer ein Körper ist, desto weiter wandert sein Emissionspeak in den kurzwelligen Bereich (blau).
]

#line(length: 100%, stroke: 0.5pt + luma(180))

#uebung(title: "Bezug zu Blatt 03 und Blatt 04")[
  Die behandelten Konzepte spiegeln sich direkt in den Aufgaben der Übungsblätter 03 und 04 wider:

  *1. Blatt 03, Aufgabe 3.2 (Zweiniveausystem: Polarisation eines Photons):*
  - Definiert die horizontale/vertikale Basis $ket(H)_+ = ket(arrow.t)$, $ket(V)_+ = ket(arrow.b)$.
  - Berechnet für den diagonalen Zustand $ket(V)_times = 1 / sqrt(2) (ket(H)_+ + ket(V)_+)$ die Wahrscheinlichkeiten:
    $ |braket(H_+, V_times)|^2 = 1/2, quad |braket(V_+, V_times)|^2 = 1/2 $
  - Bestimmt den orthonormalen Partnerzustand $ket(H)_times = 1 / sqrt(2) (ket(H)_+ - ket(V)_+)$.
  - Verifiziert für den zirkularen Zustand $ket(R) = 1 / sqrt(2) (ket(H)_+ - i ket(V)_+)$ die Orthonormalität zu $ket(L) = 1 / sqrt(2) (ket(H)_+ + i ket(V)_+)$ ($braket(R, L) = 0$) sowie die $50 thin %$-Wahrscheinlichkeiten für Messungen in der $+$- und $times$-Basis.
  - Ermittelt die Rückentwicklung über das Skalarprodukt:
    $ ket(H)_+ = 1 / sqrt(2) (ket(R) + ket(L)), quad ket(V)_+ = i / sqrt(2) (ket(R) - ket(L)) $

  *2. Blatt 03, Aufgabe 3.3 (Modifikation des Polarisationszustandes: Verzögerungsplatte):*
  - Bestimmt die Phasenverschiebung $phi = Delta k dot d = frac(2 pi, lambda) (n_l - n_s) d$.
  - Stellt die $2 times 2$-Transfermatrix in der ${ket(H)_+, ket(V)_+}$-Basis auf:
    $ op(M) = mat(1, 0; 0, e^(i phi)) $
  - Wendet $op(M)$ auf den Zustand $ket(V)_times = 1 / sqrt(2) vec(1, 1)$ an:
    $ op(M) ket(V)_times <-> 1 / sqrt(2) vec(1, e^(i phi)) <-> 1 / sqrt(2) (ket(H)_+ + e^(i phi) ket(V)_+) $
  - Analysiert die Wirkung von $lambda/2$- und $lambda/4$-Platten:
    - $op(M)_(lambda/2)$ spiegelt $ket(V)_times$ in $ket(H)_times$ und vertauscht $ket(R) <-> ket(L)$.
    - $op(M)_(lambda/4)$ transformiert $ket(V)_times$ in $ket(L)$ und $ket(H)_times$ in $ket(R)$.

  *3. Blatt 04, Aufgabe 4.1 (Schwarzer Strahler und Photonenstatistik):*
  - *Thermische Besetzung:* Zeigt aus der Boltzmann-Verteilung $P(n) = frac(1, Z) e^(-(n h nu) / (k_B T))$, dass die Zustandssumme $Z = frac(1, 1 - e^(-(h nu) / (k_B T)))$ lautet und die mittlere Besetzungszahl durch $expval(n) = frac(1, e^((h nu) / (k_B T)) - 1)$ gegeben ist.
  - *Quantenfluktuationen:* Für einen Zustand mit $expval(n) = 0.5$ ($lambda = 500 thin "nm"$) fluktuiert die Photonenzahl diskret: $P(0) = 2/3$, $P(1) = 2/9$, $P(2) = 2/27, dots$; der Erwartungswert $0.5$ entsteht als statistischer Ensemble-Mittelwert über viele Messungen.
  - *Spektraler Vergleich:* Bei $T = 300 thin "K"$ (Zimmertemperatur) ist eine optische Mode ($500 thin "nm"$) praktisch unbesetzt ($expval(n) approx 2 dot 10^(-42)$), während eine Mikrowellenmode ($22 thin "GHz"$) thermisch stark besetzt ist ($expval(n) approx 3 dot 10^2$). Bei der Sonnentemperatur $T = 5800 thin "K"$ steigt die optische Besetzung auf $expval(n) approx 7 dot 10^(-3)$.
  - *Stefan-Boltzmann an der Sonne:* Aus der gemessenen Solarkonstante $I = 1361 thin "W/m"^2$ im Abstand $d = 1.5 dot 10^(11) thin "m"$ und dem Raumwinkel der Sonne wird die Oberflächentemperatur zu $T_sun approx 5771 thin "K"$ bestimmt.
  - *Wiensches Gesetz:* Aus der Planck-Wellenlängenverteilung berechnet sich der Emissionspeak der Sonne zu $lambda_max approx 503 thin "nm"$ (grünes sichtbares Licht), während die Erde ($T = 288 thin "K"$) ihr Maximum im fernen Infrarot bei $lambda_max approx 10 thin mu"m"$ besitzt.
]