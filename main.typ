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
#include "kap_1a.typ"
#include "kap_1b.typ"
#include "kap_1c.typ"

= Materiewellen
#include "kap_2a.typ"
#include "kap_2b.typ"
#include "kap_2c.typ"

= Operatoren, Observablen und Zeitentwicklung
#include "kap_3.typ"

= Gebundene Zustände und Potentiale
#include "kap_4a.typ"
#include "kap_4b.typ"
#include "kap_4c.typ"