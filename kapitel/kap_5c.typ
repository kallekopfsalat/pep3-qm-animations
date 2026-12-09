#import "../template.typ": *

== Optische Übergänge im Wasserstoffatom

#intuition[
  In den vorherigen Abschnitten haben wir die stationären Energieeigenzustände $ket(n\, l\, m)$ des Wasserstoffatoms bestimmt. Ein zentrales Paradoxon der Quantenmechanik besteht jedoch darin, dass ein einzelner stationärer Eigenzustand eine zeitunabhängige Aufenthaltswahrscheinlichkeitsdichte besitzt und daher *keine* elektromagnetische Strahlung aussendet.

  Wie kommt es dann zur beobachteten Lichtemission in den Spektrallinien?
  1. *Superpositionsdynamik:* Befindet sich das Elektron für eine gewisse Zeit in einer kohärenten Superposition zweier Eigenzustände (z. B. $1s$ und $2p$), interferieren deren Wellenfunktionen miteinander. Da ihre Energieeigenwerte verschieden sind, schwingt die relative Phase mit der Übergangsfrequenz $omega_(12) = (E_2 - E_1) / planck$.
  2. *Oszillierender Quantendipol:* Durch diese Phasenmodulation schwingt der Schwerpunkt der Elektronenwolke periodisch hin und her. Das Atom wirkt wie ein klassischer Hertzscher Dipol und strahlt Licht genau bei der Frequenz $omega_(12)$ mit charakteristischer Polarisation ab.
  3. *Auswahlregeln und Linienbreite:* Symmetrie (Parität) und Drehimpulserhaltung erlauben nur bestimmte Übergänge ($Delta l = plus.minus 1$, $Delta m = 0, plus.minus 1$). Durch den exponentiellen Zerfall der Superposition entsteht eine endliche natürliche Lebensdauer $tau$ und damit ein Lorentz-förmiges Frequenzprofil der Spektrallinie.
]

=== Klassischer Dipol und Übergang zur Quantenmechanik
In der klassischen Elektrodynamik erzeugt eine periodisch oszillierende Ladung $q$ mit Ortsauslenkung $arrow(x)(t) = vec(0, 0, z_0 cos(omega t))$ ein schwingendes elektrisches Dipolmoment (Folie 5.6 Seite 1):
$ arrow(d)(t) = q dot arrow(x)(t) $
Ein solcher Hertzscher Dipol entlang der $z$-Achse strahlt elektromagnetische Wellen mit einer zur $z$-Achse rotationssymmetrischen Intensitätsverteilung $|arrow(E)|^2 prop sin^2 theta$ ab: Die Abstrahlung ist in der $x$-$y$-Ebene ($theta = 90 degree$) maximal und verschwindet entlang der Schwingungsachse ($theta = 0 degree, 180 degree$).

Übertragen wir dies nach dem Korrespondenzprinzip in die Quantenmechanik, ersetzen wir das klassische Dipolmoment durch den Dipoloperator $op(arrow(d)) = -e op(arrow(r))$ (bzw. $q op(arrow(x))$) und betrachten seinen Erwartungswert:
$ expval(op(arrow(d))) = bra(psi) op(arrow(d)) ket(psi) $

=== Warum stationäre Eigenzustände nicht strahlen
Betrachten wir einen reinen Energieeigenzustand $ket(n\, l\, m)$ (z. B. den Grundzustand $ket(1\, 0\, 0)$ auf Folie 5.6 Seite 1):
$ bra(100) e op(z) ket(100) = integral psi_(100)^*(r, theta, phi.alt) thin (e z) thin psi_(100)(r, theta, phi.alt) thin d V = 0 $
*Begründung über die Parität:*
Unter Raumspiegelung ($arrow(r) arrow.r -arrow(r)$) besitzt jede Kugelflächenfunktion die feste Parität $(-1)^l$. Damit ist $|psi_(n l m)(arrow(r))|^2 = psi_(n l m)^*(arrow(r)) psi_(n l m)(arrow(r))$ stets eine *gerade* Funktion des Ortes. Der Ortsoperator $arrow(r)$ (und speziell $z$) wechselt hingegen das Vorzeichen und ist eine *ungerade* Funktion. Das Produkt im Integranden ist folglich ungerade, sodass das Integral über den gesamten Raum für jeden einzelnen Eigenzustand exakt verschwindet (Folie 5.6 Seite 1):
$ bra(psi_(n l m)) e op(arrow(x)) ket(psi_(n l m)) = 0 $

=== Zeitentwicklung einer Superposition zweier Eigenzustände
Erst eine Überlagerung zweier Zustände unterschiedlicher Energie liefert ein nichtverschwindendes, zeitlich oszillierendes Dipolmoment. Auf Folie 5.6 (Seite 2) betrachtet der Dozent eine gleichgewichtete Superposition aus dem Grundzustand $ket(phi.alt_s) = ket(1\, 0\, 0)$ (Energie $E_1$) und dem angeregten $2p$-Zustand mit $m = 0$, $ket(phi.alt_p) = ket(2\, 1\, 0)$ (Energie $E_2$, Energiedifferenz $Delta E = E_2 - E_1 = planck omega_(12)$):
$ ket(psi)_(t=0) = frac(1, sqrt(2)) (ket(phi.alt_s) + ket(phi.alt_p)) $

#herleitung(title: "Schwingendes Dipolmoment aus der Superpositionsdynamik")[
  + *Zeitentwicklung des Zustands (Folie 5.6 Seite 2):*
    Mit den stationären Zeitentwicklungsfaktoren $e^(-i E_k t / planck)$ und nach Ausklammern der globalen Phase $e^(-i E_1 t / planck)$ erhalten wir:
    $ ket(psi(t)) = e^(-i frac(E_1, planck) t) frac(1, sqrt(2)) { ket(phi.alt_s) + e^(-i omega_(12) t) ket(phi.alt_p) } quad "mit" quad omega_(12) = frac(E_2 - E_1, planck) $

  + *Erwartungswert des Dipoloperators:*
    $ expval(op(arrow(d)))(t) = frac(e, 2) { bra(phi.alt_s) op(arrow(x)) ket(phi.alt_s) + bra(phi.alt_p) op(arrow(x)) ket(phi.alt_p) + e^(-i omega_(12) t) bra(phi.alt_s) op(arrow(x)) ket(phi.alt_p) + e^(+i omega_(12) t) bra(phi.alt_p) op(arrow(x)) ket(phi.alt_s) } $
    Die beiden Diagonalterme verschwinden aus Paritätsgründen. Die beiden Mischterme sind zueinander komplex konjugiert, sodass ihre Summe dem doppelten Realteil entspricht.

  + *Auswertung der $z$-Komponente (Folie 5.6 Seite 2):*
    Mit dem reellen Übergangsmatrixelement $D_z = bra(phi.alt_s) op(z) ket(phi.alt_p)$ folgt:
    $ expval(op(d)_z)(t) = e dot Re{ e^(-i omega_(12) t) bra(phi.alt_s) op(z) ket(phi.alt_p) } = e D_z cos(omega_(12) t) $
]

*Physikalische Konsequenz (Folie 5.6 Seite 2):*
- Der Erwartungswert schwingt exakt mit der Bohrschen Übergangsfrequenz $omega_(12) = (E_2 - E_1) / planck$.
- Da $phi.alt_s$ und $phi.alt_p$ ($m = 0$) beide rotationssymmetrisch um $z$ sind, liegt der Dipol in $z$-Richtung: Das Atom emittiert eine *in $z$-Richtung linear polarisierte* Lichtwelle bevorzugt in die $x$-$y$-Ebene.

*Räumliche Veranschaulichung durch Interferenz (Folie 5.6 Seite 4/5):*
Der Dozent skizziert die kohärente Summe $phi.alt_s + e^(-i omega_(12) t) phi.alt_p$:
- Zum Zeitpunkt $t = 0$ gilt $e^0 = +1$. Da $phi.alt_p$ für $z > 0$ positiv und für $z < 0$ negativ ist, interferiert $phi.alt_s + phi.alt_p$ bei $z > 0$ *konstruktiv* (Aufenthaltswahrscheinlichkeit oben maximal) und bei $z < 0$ *destruktiv*.
- Nach einer halben Schwingungsperiode $t_(1/2) = frac(pi planck, planck omega_(12)) = frac(pi, omega_(12))$ (mit $2 t_(1/2) = frac(2 pi, omega_(12))$) wechselt der Phasenfaktor das Vorzeichen ($e^(-i pi) = -1$). Nun liegt oben ein Knoten (Null) und unten konstruktive Interferenz (Maximum). Die Elektronenwolke schwingt tatsächlich räumlich zwischen oben und unten!

=== Übergangsmatrixelement und Dipol-Auswahlregeln
Allgemein wird die Stärke eines optischen Übergangs zwischen Anfangszustand $ket(i) = ket(n_i\, l_i\, m_i)$ und Endzustand $ket(f) = ket(n_f\, l_f\, m_f)$ durch das *Übergangsmatrixelement* $arrow(D)_(f i)$ bestimmt (Folie 5.6 Seite 3/4):
$ arrow(D)_(f i) &= bra(f) op(arrow(r)) ket(i) = integral psi_f^*(r, theta, phi.alt) thin arrow(r) thin psi_i (r, theta, phi.alt) thin d V \
  &= (integral_0^oo R_(n_f l_f)(r) thin r^3 R_(n_i l_i)(r) thin d r) dot (integral (Y_(l_f)^(m_f))^* hat(e)_r Y_(l_i)^(m_i) thin d Omega) $
Aus dem Winkelintegral über die Kugelflächenfunktionen folgen strenge *Dipol-Auswahlregeln*:

#definition(title: "Elektrische Dipol-Auswahlregeln und Polarisation")[
  Ein elektrischer Dipolübergang $ket(i) arrow.l.r ket(f)$ ist nur dann erlaubt ($arrow(D)_(f i) != 0$), wenn gilt:
  + *Bahndrehimpuls-Auswahlregel:*
    $ Delta l = l_f - l_i = plus.minus 1 $
    (Verboten sind z. B. $2s arrow.r 1s$ mit $Delta l = 0$ oder $3d arrow.r 1s$ mit $Delta l = -2$.)
  + *Magnetische Auswahlregel:*
    $ Delta m = m_f - m_i in {0, +1, -1} $

  *Polarisation des emittierten Lichts (Folie 5.6 Seite 9 & Demtröder Abb. 5.11):*
  - *$Delta m = 0$ ($pi$-Übergang):* Nur die $z$-Komponente des Dipoloperators ($z = r cos theta$) trägt bei. Das emittierte Licht ist *linear polarisiert* (mit elektrischem Feldvektor $arrow(E) parallel z$-Achse).
  - *$Delta m = plus.minus 1$ ($sigma^(plus.minus)$-Übergänge):* Die Kombinationen $x plus.minus i y = r sin theta thin e^(plus.minus i phi.alt)$ verknüpfen Zustände mit $Delta m = plus.minus 1$. Der Dipol rotiert in der $x$-$y$-Ebene; in Richtung der $z$-Achse wird *zirkular polarisiertes Licht* ($sigma^+$ bzw. $sigma^-$) abgestrahlt.
]

*Begründung der Auswahlregeln aus Parität und Drehimpulserhaltung:*
- *Parität:* Unter $arrow(r) arrow.r -arrow(r)$ transformieren sich die Zustände mit $(-1)^(l_i)$ bzw. $(-1)^(l_f)$, während der Dipoloperator $arrow(r)$ ungerade Parität ($-1$) besitzt. Damit das Volumenintegral nicht verschwindet, muss die Gesamtparität des Integranden gerade sein: $(-1)^(l_f) dot (-1) dot (-1)^(l_i) = +1$, also muss sich $l$ um eine ungerade Zahl ändern (*Laporte-Regel*).
- *Drehimpulserhaltung:* Ein einzelnes Photon trägt unabhängig von seiner Wellenlänge den intrinsischen *Photonenspin* $|arrow(s)_"Ph"| = planck$ (Quantenzahl $s_"Ph" = 1$, Projektion $m_"Ph" = plus.minus 1$ bei zirkularer Polarisation, Demtröder Gl. 3.43). Bei der Emission oder Absorption muss der Gesamtdrehimpuls von Atom und Photon erhalten bleiben: $arrow(L)_i = arrow(L)_f + arrow(s)_"Ph"$, was $Delta l = plus.minus 1$ (da $Delta l = 0$ durch die Parität ausgeschlossen ist) und $Delta m = 0, plus.minus 1$ erzwingt.

=== Spontane Emission, natürliche Lebensdauer und Linienbreite
Auf Folie 5.6 (Seite 6–8) stellt der Dozent die entscheidende Frage der Quantenelektrodynamik (QED):
#quote(attribution: [Vorlesungsnotiz Folie 5.6 Seite 6])[
  _ABER: Wie lange gibt es die Superposition? In der QED-Beschreibung findet man, dass $c_g^* c_e != 0$, d.h. es gibt für eine gewisse Zeit eine Superposition ... Man findet, dass die Superposition exponentiell zerfällt $arrow.r$ natürliche Lebensdauer._
]

Durch die Kopplung des angeregten Atoms an die Vakuumfluktuationen des elektromagnetischen Feldes klingt die Amplitude $c_e(t)$ des angeregten Zustands $ket(e)$ exponentiell ab (*spontane Emission*):
$ ket(psi(t)) = c_g(t) ket(g) + c_e(t) ket(e) quad "mit" quad c_e(t) prop e^(- frac(Gamma, 2) t) $
Damit zerfällt die Besetzungswahrscheinlichkeit des angeregten Niveaus gemäß:
$ P(ket(e)) = |c_e(t)|^2 prop e^(-Gamma t) = e^(- t / tau) $
wobei $tau = 1 / Gamma$ die *natürliche Lebensdauer* bezeichnet (typisch $tau ~ 10 thin "ns"$ für erlaubte optische Übergänge, während eine Lichtschwingung bei $lambda = 600 thin "nm"$ eine Periode von $T = h / (Delta E) = (2 pi) / omega_0 ~ 2 thin "fs"$ besitzt, sodass das Atom rund $10^6$ bis $10^7$ Zyklen lang abstrahlt, Folie 5.6 Seite 7).

#herleitung(title: "Natürliche Linienbreite und Lorentz-Profil")[
  Das abgestrahlte elektrische Feld entspricht einem exponentiell gedämpften Wellenzug (Folie 5.6 Seite 7/8):
  $ E(t) = cases(E_0 e^(- t / tau) e^(i omega_0 t) & quad "für" t >= 0, 0 & quad "für" t < 0) $

  + *Fourier-Transformation in den Frequenzraum (Folie 5.6 Seite 8):*
    $ E(omega) &= frac(E_0, sqrt(2 pi)) integral_0^oo e^(- t / tau) e^(i omega_0 t) e^(-i omega t) thin d t \
      &= frac(E_0, sqrt(2 pi)) lr([ frac(e^((i(omega_0 - omega) - 1/tau) t), i(omega_0 - omega) - 1/tau) ])_0^oo = frac(E_0, sqrt(2 pi)) (frac(1, 1/tau - i(omega_0 - omega))) $

  + *Spektrale Intensitätsverteilung $I(omega) prop |E(omega)|^2$:*
    Mit der Verstimmung $Delta = omega_0 - omega$ und $Gamma / 2 = 1 / tau$ erhalten wir eine *Lorentz-Funktion* (Folie 5.6 Seite 8):
    $ I(omega) prop frac(1, (1/tau)^2 + (omega_0 - omega)^2) = frac(1, (Gamma/2)^2 + Delta^2) prop frac(1, 1 + (frac(2 Delta, Gamma))^2) $
]

*Eigenschaften des Lorentz-Profils (Folie 5.6 Seite 8):*
- In den fernen Flügeln ($|Delta| >> Gamma$) fällt die Intensität langsam mit $I(omega) prop 1 / Delta^2$ ab.
- Die volle Halbwertsbreite (*Full Width at Half Maximum*, FWHM) entspricht exakt der Zerfallsrate:
  $ "FWHM" = Gamma = frac(1, tau) $
  Über die Energie-Zeit-Unschärferelation $Delta E dot tau approx planck$ verknüpft sich die *natürliche Linienbreite* $Delta E = planck Gamma$ direkt mit der inversen Lebensdauer des angeregten Zustands.

#simulation("10_dipol_uebergang.html", "Optische Übergänge & Dipol-Superpositionsdynamik")[
  Beobachte in Echtzeit, warum ein reiner Eigenzustand ($ket(2p_0)$) ruht, während Superpositionen wie $ket(1s) + ket(2p_0)$ ($Delta m = 0$, $pi$-Übergang), $ket(1s) + ket(2p_(plus.minus 1))$ ($Delta m = plus.minus 1$, $sigma^(plus.minus)$-Übergang) eine schwingende bzw. rotierende Dipol-Ladungswolke $expval(arrow(r))(t)$ erzeugen – und warum $ket(1s) + ket(2s)$ ($Delta l = 0$) dipolverboten bleibt.
]

#line(length: 100%, stroke: 0.5pt + luma(180))

== Externe Felder – Der Zeeman-Effekt (1896)

#intuition[
  Im reinen Coulomb-Potential besitzt das Wasserstoffatom eine hohe Symmetrie, sodass Zustände mit unterschiedlicher räumlicher Orientierung (magnetische Quantenzahl $m$) exakt dieselbe Energie aufweisen ($m$-Entartung).

  Legt man ein äußeres homogenes Magnetfeld $arrow(B) = B_z hat(e)_z$ an, wird die Kugelsymmetrie gebrochen und eine Vorzugsrichtung im Raum ausgezeichnet. Da das umlaufende Elektron einen elektrischen Kreisstrom bildet, besitzt es ein magnetisches Dipolmoment $arrow(mu)_L$, das mit dem externen Magnetfeld wechselwirkt.

  Die $2l + 1$ zuvor entarteten Unterzustände erfahren dadurch unterschiedliche Energieverschiebungen $Delta E = m mu_B B_z$. Im Emissionsspektrum spaltet jede Spektrallinie in charakteristische Komponenten auf (*Zeeman-Effekt*, entdeckt 1896 von Pieter Zeeman) – und die Polarisation dieser Linien liefert den direkten experimentellen Beweis für die quantenmechanische Richtungsquantelung!
]

=== Quantenmechanische Herleitung über das Vektorpotential
Auf Folie 5.7 (Seite 1) leitet der Dozent den Hamilton-Operator im homogenen Magnetfeld $arrow(B) = vec(0, 0, B_z)$ exakt aus der minimalen Kopplung her. Zu $arrow(B) = nabla times arrow(A)$ wählen wir die symmetrische Eichung des Vektorpotentials:
$ arrow(A) = frac(B_z, 2) vec(-y, x, 0) $

#herleitung(title: "Zeeman-Hamilton-Operator aus der minimalen Kopplung")[
  Ersetzen wir den kanonischen Impuls durch $op(arrow(p)) arrow.r op(arrow(p)) + e op(arrow(A))$ (mit Elektronenladung $q = -e$), lautet der kinetische Term:
  $ frac(1, 2 m_e) (op(arrow(p)) + e op(arrow(A)))^2 = frac(op(arrow(p))^2, 2 m_e) + frac(e, 2 m_e) (op(arrow(p)) dot op(arrow(A)) + op(arrow(A)) dot op(arrow(p))) + frac(e^2, 2 m_e) op(arrow(A))^2 $

  + *Auswertung des gemischten (paramagnetischen) Terms (Folie 5.7 Seite 1):*
    Mit $op(arrow(p)) = -i planck nabla$ gilt:
    $ op(arrow(p)) dot op(arrow(A)) + op(arrow(A)) dot op(arrow(p)) = -i planck frac(B_z, 2) { vec(partial_x, partial_y, partial_z) dot vec(-y, x, 0) + vec(-y, x, 0) dot vec(partial_x, partial_y, partial_z) } $
    Da $partial_x (-y) + partial_y (x) = 0$ (Coulomb-Eichung $nabla dot arrow(A) = 0$), kommutieren die Ableitungen mit den Faktoren:
    $ = -i planck B_z (x partial_y - y partial_x) = B_z (x op(p)_y - y op(p)_x) = B_z op(L)_z $

  + *Vollständiger Hamilton-Operator (Folie 5.7 Seite 1):*
    $ op(H) = underbrace(- frac(planck^2, 2 m_e) Delta + V(arrow(r)), op(H)_0) + frac(e, 2 m_e) B_z op(L)_z + frac(e^2, 2 m_e) frac(B_z^2, 4) (x^2 + y^2) $
]

*Größenabschätzung des diamagnetischen Terms (Folie 5.7 Seite 1):*
Der in $B_z^2$ quadratische (diamagnetische) Term $frac(e^2 B_z^2, 8 m_e) (x^2 + y^2)$ ist für typische atomare Radien ($r ~ a_0$) um den Faktor $~ 10^(-6) B / (1 thin "T")$ kleiner als der lineare Zeeman-Term $expval(B_z op(L)_z)$. Bei üblichen Laborfeldern ($B ~ 1 thin "T"$ bis $10 thin "T"$) ist er völlig vernachlässigbar!

=== Magnetisches Moment, Bohrsches Magneton und Energieaufspaltung
Dasselbe Resultat liefert das *halbklassische Kreisbahnmodell* (Folie 5.7 Seite 4 & Demtröder Kap. 5.2): Ein Elektron auf einer Kreisbahn (Radius $r$, Geschwindigkeit $v$) entspricht einem Kreisstrom $I = -e frac(v, 2 pi r)$, der die Fläche $A = pi r^2$ umschließt.

#definition(title: "Magnetisches Bahnmoment und Bohrsches Magneton")[
  Das magnetische Dipolmoment des Bahndrehimpulses ist diesem entgegengerichtet (wegen der negativen Elektronenladung):
  $ arrow(mu)_L = I A hat(e)_perp = - e frac(v, 2 pi r) dot pi r^2 hat(e)_perp = - frac(e, 2 m_e) (r m_e v hat(e)_perp) = - frac(e, 2 m_e) arrow(L) = - frac(mu_B, planck) arrow(L) $
  Dabei definiert der Proportionalitätsfaktor das *Bohrsche Magneton* $mu_B$:
  $ mu_B = frac(e planck, 2 m_e) approx 9.274 dot 10^(-24) thin "J/T" approx 5.788 dot 10^(-5) thin "eV/T" $
]

Im homogenen Magnetfeld $arrow(B) = B_z hat(e)_z$ lautet der Zeeman-Zusatzterm im Hamilton-Operator (Folie 5.7 Seite 2):
$ op(H) = op(H)_0 + op(H)_Z = op(H)_0 - op(arrow(mu))_L dot arrow(B) = op(H)_0 + frac(e, 2 m_e) B_z op(L)_z $
Da die Energieeigenzustände $ket(n\, l\, m)$ des ungestörten Wasserstoffatoms gleichzeitig Eigenzustände zu $op(L)^2$ und $op(L)_z$ sind ($op(L)_z ket(n\, l\, m) = m planck ket(n\, l\, m)$), bleiben sie auch im Magnetfeld exakte Eigenzustände und die $m$-Entartung wird aufgehoben:
$ op(H) ket(n\, l\, m) = (E_n + frac(e planck, 2 m_e) m B_z) ket(n\, l\, m) = (E_n + m mu_B B_z) ket(n\, l\, m) $

#definition(title: "Normaler Zeeman-Effekt")[
  Beim *normalen Zeeman-Effekt* (reiner Bahndrehimpuls bzw. Gesamtspin $S = 0$) spaltet jedes Niveau mit Drehimpuls $l$ in $2l + 1$ äquidistante Zeeman-Komponenten mit der Energieverschiebung
  $ Delta E = E_(n, l, m) - E_n = m mu_B B_z quad (m = -l, dots, +l) $
  auf (Folie 5.7 Seite 2). Der Abstand benachbarter $m$-Niveaus beträgt $mu_B B_z$ und ist unabhängig von $n$ und $l$.
]

=== Das Zeeman-Triplett ($pi$- und $sigma^(plus.minus)$-Linien)
Betrachten wir als Beispiel den Übergang $2p arrow.r 1s$ ($l = 1 arrow.r l = 0$, Folie 5.7 Seite 2/3):
- Der Grundzustand $1s$ ($l = 0, m = 0$) spaltet nicht auf.
- Der angeregte Zustand $2p$ ($l = 1$) spaltet in drei Niveaus ($m = +1, 0, -1$) mit Abstand $mu_B B_z$ auf.
- Gemäß den Dipol-Auswahlregeln ($Delta m = 0, plus.minus 1$) entstehen genau *drei* Spektrallinien (*Zeeman-Triplett*):
  1. *$pi$-Linie ($Delta m = 0$, $0 arrow.r 0$):* Unverschobene Zentralfrequenz $nu_0$; *linear polarisiert* ($arrow(E) parallel arrow(B)$).
  2. *$sigma^+$-Linie ($Delta m = +1$ bzw. $m = +1 arrow.r 0$):* Zu höherer Frequenz verschoben ($nu_0 + Delta nu$); *zirkular polarisiert*.
  3. *$sigma^-$-Linie ($Delta m = -1$ bzw. $m = -1 arrow.r 0$):* Zu tieferer Frequenz verschoben ($nu_0 - Delta nu$); *zirkular polarisiert*.
Die Frequenzaufspaltung beträgt jeweils:
$ Delta nu = frac(mu_B B_z, h) = frac(e, 4 pi m_e) B_z approx 14.0 thin "GHz/T" $

#diagram(caption: [Normaler Zeeman-Effekt am Beispiel des $l = 1 arrow.r l = 0$ Übergangs: ungestörte Niveaus links, Aufspaltung für $B > 0$ rechts mit $sigma^-$-, $pi$- und $sigma^+$-Übergängen.], {
  import draw: *
  // Ungestörte Niveaus (links, B = 0)
  line((-3.8, 0.0), (-2.0, 0.0), stroke: 1.5pt + black)
  content((-2.9, -0.35), text(size: 8.5pt)[$1s$ ($l=0$)], anchor: "north", padding: 2pt, fill: white)
  line((-3.8, 3.0), (-2.0, 3.0), stroke: 1.5pt + black)
  content((-2.9, 3.35), text(size: 8.5pt)[$2p$ ($l=1$)], anchor: "south", padding: 2pt, fill: white)
  content((-2.9, -1.1), text(size: 8.5pt)[$B = 0$], anchor: "north", padding: 2pt, fill: white)

  // Übergang bei B = 0
  line((-2.9, 3.0), (-2.9, 0.05), stroke: 1.3pt + luma(80), mark: (end: ">"))
  content((-3.1, 1.5), text(size: 8.5pt)[$nu_0$], anchor: "east", padding: 2pt, fill: white)

  // Gestrichelte Verbindungslinien zur Aufspaltung
  line((-2.0, 3.0), (0.0, 3.8), stroke: (thickness: 0.6pt, dash: "dotted", paint: luma(150)))
  line((-2.0, 3.0), (0.0, 3.0), stroke: (thickness: 0.6pt, dash: "dotted", paint: luma(150)))
  line((-2.0, 3.0), (0.0, 2.2), stroke: (thickness: 0.6pt, dash: "dotted", paint: luma(150)))
  line((-2.0, 0.0), (0.0, 0.0), stroke: (thickness: 0.6pt, dash: "dotted", paint: luma(150)))

  // Aufgespaltene Niveaus (rechts, B > 0)
  line((0.0, 0.0), (3.6, 0.0), stroke: 1.5pt + black)
  content((3.75, 0.0), text(size: 8pt)[$m = 0$], anchor: "west", padding: 2pt, fill: white)

  line((0.0, 3.8), (3.6, 3.8), stroke: 1.5pt + rgb("1c499c"))
  content((3.75, 3.8), text(size: 8pt)[$m = +1$], anchor: "west", padding: 2pt, fill: white)

  line((0.0, 3.0), (3.6, 3.0), stroke: 1.5pt + rgb("2b8a3e"))
  content((3.75, 3.0), text(size: 8pt)[$m = 0$], anchor: "west", padding: 2pt, fill: white)

  line((0.0, 2.2), (3.6, 2.2), stroke: 1.5pt + rgb("c92a2a"))
  content((3.75, 2.2), text(size: 8pt)[$m = -1$], anchor: "west", padding: 2pt, fill: white)

  content((1.8, -1.1), text(size: 8.5pt)[$B_z > 0$], anchor: "north", padding: 2pt, fill: white)

  // Übergänge sigma^-, pi, sigma^+
  line((0.7, 2.2), (0.7, 0.05), stroke: 1.5pt + rgb("c92a2a"), mark: (end: ">"))
  content((0.7, 1.1), text(size: 8.5pt, fill: rgb("c92a2a"))[$sigma^-$], anchor: "east", padding: 2pt, fill: white)

  line((1.8, 3.0), (1.8, 0.05), stroke: 1.5pt + rgb("2b8a3e"), mark: (end: ">"))
  content((1.8, 1.5), text(size: 8.5pt, fill: rgb("2b8a3e"))[$pi$], anchor: "east", padding: 2pt, fill: white)

  line((2.9, 3.8), (2.9, 0.05), stroke: 1.5pt + rgb("1c499c"), mark: (end: ">"))
  content((2.9, 1.9), text(size: 8.5pt, fill: rgb("1c499c"))[$sigma^+$], anchor: "west", padding: 2pt, fill: white)

  // Aufspaltungsabstand mu_B B_z
  line((5.3, 3.0), (5.3, 3.8), stroke: 0.8pt + black, mark: (start: ">", end: ">"))
  content((5.5, 3.4), text(size: 8pt)[$mu_B B_z$], anchor: "west", padding: 2pt, fill: white)
})

=== Transversale vs. longitudinale Beobachtungsgeometrie
Je nachdem, ob wir das emittierte Licht senkrecht oder parallel zur Magnetfeldrichtung $arrow(B)$ beobachten, unterscheidet sich das beobachtete Spektrum charakteristisch (Demtröder Abb. 5.12):

+ *Transversale Beobachtung (senkrecht zu $arrow(B)$):*
  Man beobachtet alle *drei* Spektrallinien ($nu_0 - Delta nu$, $nu_0$, $nu_0 + Delta nu$). Alle drei sind *linear polarisiert*:
  - Die unverschobene $pi$-Linie schwingt parallel zum Magnetfeld ($arrow(E) parallel arrow(B)$).
  - Die beiden verschobenen $sigma^(plus.minus)$-Komponenten entsprechen Kreisströmen in der $x$-$y$-Ebene; von der Seite gesehen projiziert sich die Kreisbewegung auf eine lineare Schwingung senkrecht zum Feld ($arrow(E) perp arrow(B)$).

+ *Longitudinale Beobachtung (parallel zu $arrow(B)$):*
  Man beobachtet nur die *zwei* verschobenen Komponenten ($nu_0 - Delta nu$ und $nu_0 + Delta nu$), die entgegengesetzt *zirkular polarisiert* ($sigma^-$ und $sigma^+$) sind. Die zentrale $pi$-Linie ($Delta m = 0$) ist *nicht sichtbar*, da ein entlang der $z$-Achse schwingender Dipol in Richtung seiner eigenen Achse keine Energie abstrahlt ($sin^2 theta = 0$ für $theta = 0 degree$).

#diagram(caption: [Transversale (senkrecht zu $arrow(B)$) vs. longitudinale (parallel zu $arrow(B)$) Beobachtungsgeometrie im Zeeman-Effekt mit den jeweils sichtbaren Linien und Polarisationen.], {
  import draw: *
  // Magnetfeldpfeile B nach oben (links als Quelle)
  line((-3.5, -1.2), (-3.5, 1.4), stroke: 1.4pt + rgb("1c499c"), mark: (end: ">"))
  content((-3.7, 0.2), text(size: 8.5pt, fill: rgb("1c499c"))[$arrow(B)$], anchor: "east", padding: 2pt, fill: white)
  circle((-2.2, 0.0), radius: 0.18, fill: rgb("ffe3e3"), stroke: 1.2pt + rgb("c92a2a"))
  content((-2.2, -0.55), text(size: 8pt)[Atom], anchor: "north", padding: 2pt, fill: white)

  // Longitudinale Beobachtung (parallel zu B, nach oben)
  line((-2.2, 0.25), (-2.2, 1.8), stroke: 1.1pt + black, mark: (end: ">"))
  content((-2.0, 1.8), text(size: 8.5pt)[Longitudinal ($parallel arrow(B)$): \ 2 Linien ($sigma^-, sigma^+$ zirkular)], anchor: "west", padding: 2pt, fill: white)

  // Transversale Beobachtung (senkrecht zu B, nach rechts)
  line((-1.95, 0.0), (0.5, 0.0), stroke: 1.1pt + black, mark: (end: ">"))
  content((0.6, 0.0), text(size: 8.5pt)[Transversal ($perp arrow(B)$): \ 3 Linien ($sigma^-, pi, sigma^+$ linear)], anchor: "west", padding: 2pt, fill: white)

  // Spektrum Transversal (oben rechts)
  line((0.8, -1.7), (6.2, -1.7), stroke: 0.9pt + black, mark: (end: ">"))
  content((6.2, -1.95), text(size: 8pt)[$nu$], anchor: "north", padding: 2pt, fill: white)
  line((1.8, -1.7), (1.8, -1.0), stroke: 1.5pt + rgb("c92a2a"))
  line((3.5, -1.7), (3.5, -0.8), stroke: 1.5pt + rgb("2b8a3e"))
  line((5.2, -1.7), (5.2, -1.0), stroke: 1.5pt + rgb("1c499c"))
  content((1.8, -2.1), text(size: 7.5pt)[$sigma^-$ ($perp$)], anchor: "north", padding: 2pt, fill: white)
  content((3.5, -2.1), text(size: 7.5pt)[$pi$ ($parallel$)], anchor: "north", padding: 2pt, fill: white)
  content((5.2, -2.1), text(size: 7.5pt)[$sigma^+$ ($perp$)], anchor: "north", padding: 2pt, fill: white)
  content((0.5, -1.3), text(size: 8pt)[Transversal:], anchor: "east", padding: 2pt, fill: white)

  // Spektrum Longitudinal (unten rechts)
  line((0.8, -3.2), (6.2, -3.2), stroke: 0.9pt + black, mark: (end: ">"))
  content((6.2, -3.45), text(size: 8pt)[$nu$], anchor: "north", padding: 2pt, fill: white)
  line((1.8, -3.2), (1.8, -2.5), stroke: 1.5pt + rgb("c92a2a"))
  line((5.2, -3.2), (5.2, -2.5), stroke: 1.5pt + rgb("1c499c"))
  content((1.8, -3.6), text(size: 7.5pt)[$sigma^-$ (zirk.)], anchor: "north", padding: 2pt, fill: white)
  content((3.5, -3.6), text(size: 7.5pt)[($pi$ fehlt)], anchor: "north", padding: 2pt, fill: white)
  content((5.2, -3.6), text(size: 7.5pt)[$sigma^+$ (zirk.)], anchor: "north", padding: 2pt, fill: white)
  content((0.5, -2.8), text(size: 8pt)[Longitudinal:], anchor: "east", padding: 2pt, fill: white)
})

=== Das Vorlesungsexperiment an Cadmium (Cd)
In der Experimentalphysik-Vorlesung wird der normale Zeeman-Effekt klassisch an der roten Spektrallinie von *Cadmium* ($lambda = 643.8 thin "nm"$, Übergang $""^1 D_2 arrow.r ""^1 P_1$) demonstriert:
- *Warum Cadmium statt Wasserstoff?* Im Wasserstoffatom trägt das einzelne Elektron stets einen Spin $s = 1/2$, was zum *anomalen Zeeman-Effekt* mit mehr als drei Komponenten führt (Demtröder Kap. 5.5.4). Im Cadmiumatom stehen die Spins der beiden Valenzelektronen im Singulett-Zustand antiparallel ($S = 0$), sodass kein Gesamtspin vorliegt und der reine *normale Zeeman-Effekt* sichtbar wird!
- *Experimenteller Aufbau und Beobachtung:*
  1. Eine Cadmium-Spektrallampe befindet sich zwischen den Polschuhen eines starken Elektromagneten ($B approx 0.5$ bis $1 thin "T"$). Durch eine axiale Bohrung in einem Polschuh lässt sich wahlweise transversal oder longitudinal beobachten.
  2. Da die relative Wellenlängenaufspaltung $(Delta lambda) / lambda = (Delta nu) / nu approx 10^(-5)$ winzig ist, wird ein *Fabry-Pérot-Interferometer* (Etalon) mit höchstem spektralem Auflösungsvermögen eingesetzt (Demtröder Aufgabe 5.8).
  3. Ohne Magnetfeld ($B = 0$) sieht man konzentrische Interferenzringe. Beim Einschalten des Magnetfelds spaltet jeder Ring transversal in ein *Triplett* (3 Ringe) und longitudinal in ein *Dublett* (2 Ringe) auf.
  4. Mit einem Linearpolarisator lassen sich transversal die $pi$-Komponente ($arrow(E) parallel arrow(B)$) und die $sigma^(plus.minus)$-Komponenten ($arrow(E) perp arrow(B)$) getrennt ausblenden; longitudinal trennt eine Kombination aus $lambda\/4$-Plättchen und Analysator das links- und rechtszirkular polarisierte Licht ($sigma^+$ und $sigma^-$) sauber voneinander.

#diagram(caption: [Schematischer Aufbau des Cadmium-Zeeman-Experiments zur Überprüfung von Energieaufspaltung und Polarisation (transversale Geometrie).], {
  import draw: *
  // Magnetpole (oben/unten) und Cd-Lampe in der Mitte
  rect((-4.6, 0.8), (-3.4, 1.5), fill: luma(220), stroke: 1pt + black)
  content((-4.0, 1.15), text(size: 8.5pt)[N], anchor: "center")
  rect((-4.6, -1.5), (-3.4, -0.8), fill: luma(220), stroke: 1pt + black)
  content((-4.0, -1.15), text(size: 8.5pt)[S], anchor: "center")

  circle((-4.0, 0.0), radius: 0.35, fill: rgb("ffe3e3"), stroke: 1.2pt + rgb("c92a2a"))
  content((-4.0, 0.0), text(size: 7.5pt)[Cd], anchor: "center")
  content((-4.0, -2.0), text(size: 8pt)[Cd-Lampe \ im Magnetfeld], anchor: "north", padding: 2pt, fill: white)

  // Optische Achse / Lichtstrahl
  line((-3.6, 0.0), (4.2, 0.0), stroke: 1pt + rgb("c92a2a"), mark: (end: ">"))

  // Rotfilter (643.8 nm)
  rect((-2.4, -0.7), (-2.1, 0.7), fill: rgb("ffc9c9"), stroke: 1pt + rgb("c92a2a"))
  content((-2.25, 0.95), text(size: 8pt)[Rotfilter], anchor: "south", padding: 2pt, fill: white)

  // Polarisator / lambda/4-Platte
  rect((-0.9, -0.7), (-0.6, 0.7), fill: rgb("d0ebff"), stroke: 1pt + rgb("1c499c"))
  content((-0.75, -0.95), text(size: 8pt)[$lambda\/4$-Platte / \ Polarisator], anchor: "north", padding: 2pt, fill: white)

  // Fabry-Perot-Interferometer (zwei parallele Platten)
  rect((0.8, -0.8), (1.0, 0.8), fill: luma(230), stroke: 1pt + black)
  rect((1.3, -0.8), (1.5, 0.8), fill: luma(230), stroke: 1pt + black)
  content((1.15, 1.05), text(size: 8pt)[Fabry-Pérot- \ Etalon], anchor: "south", padding: 2pt, fill: white)

  // Abbildungslinse
  line((2.7, -0.8), (2.7, 0.8), stroke: 1.2pt + rgb("2b8a3e"), mark: (start: ">", end: ">"))
  content((2.7, -1.05), text(size: 8pt)[Linse], anchor: "north", padding: 2pt, fill: white)

  // Detektor / Kamera / Schirm
  rect((4.2, -1.0), (4.5, 1.0), fill: luma(200), stroke: 1.2pt + black)
  content((4.35, 1.25), text(size: 8pt)[Schirm / \ Kamera], anchor: "south", padding: 2pt, fill: white)
})
