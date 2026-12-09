#import "template.typ": *

#show: body => script_style(
  title: "Experimentalphysik III",
  subtitle: "Quantenmechanik",
  lecturer: "Prof. Dr. M. Oberthaler",
  semester: "Wintersemester 2026/27",
  author: "", // optional deinen Namen eintragen
  body
)

= Von Hertz bis BB84
#include "kapitel/kap_1a.typ"
#include "kapitel/kap_1b.typ"
#include "kapitel/kap_1c.typ"

= Materiewellen
#include "kapitel/kap_2a.typ"
#include "kapitel/kap_2b.typ"
#include "kapitel/kap_2c.typ"

= Operatoren, Observablen und Zeitentwicklung
#include "kapitel/kap_3.typ"

= Gebundene Zustände und Potentiale
#include "kapitel/kap_4a.typ"
#include "kapitel/kap_4b.typ"
#include "kapitel/kap_4c.typ"

= Das Wasserstoffatom
#include "kapitel/kap_5a.typ"
#include "kapitel/kap_5b.typ"
#include "kapitel/kap_5c.typ"