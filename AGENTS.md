---
description: Automatisches Pflegeprotokoll für CHANGELOG.md bei inhaltlichen Änderungen
---

# Workspace-Regeln (PEP3-Skript & Simulationen)

## Automatische Pflege von `CHANGELOG.md`
Bei **jeder** inhaltlichen oder gestalterischen Änderung an `kapitel/*.typ`, `main.typ`, `template.typ`, `cheat_sheet_qm.typ` oder `simulations/*` muss am Ende derselben Aufgabe `CHANGELOG.md` automatisch mitaktualisiert werden (ohne dass der Nutzer extra daran erinnert):

1. Prüfe zuerst den Git-Status von `CHANGELOG.md` (`git status --short CHANGELOG.md`).
2. **Falls `CHANGELOG.md` noch unmodifiziert ist** (erster Edit nach einem Commit):
   - Lies das Datum des letzten Commits (`git log -1 --format=%ad --date=format:"%d.%m.%Y"`).
   - Verschiebe den bisherigen Punkt aus `## Aktuelle Änderungen` ganz nach oben unter `## Verlauf` im Format `- **DD.MM.YYYY:** <bisheriger Text>`.
   - Schreibe unter `## Aktuelle Änderungen` genau **eine** kurze, verständliche deutsche Stichpunktzeile (max. ca. 140 Zeichen, ohne technische Dateinamen oder Fachjargon), die die neuen Änderungen zusammenfasst.
3. **Falls `CHANGELOG.md` bereits uncommittete Änderungen hat** (weitere Edits vor dem nächsten Commit):
   - Aktualisiere bzw. fasse die Zeile unter `## Aktuelle Änderungen` so zusammen, dass alle Änderungen seit dem letzten Commit kurz abgedeckt sind.
4. Erfinde niemals nicht durchgeführte Änderungen und halte `## Aktuelle Änderungen` immer kompakt (genau ein kurzer 1-Zeiler), weil das Deployment-Skript `scripts/update_site_changelog.py` diesen Text automatisch direkt unter dem Änderungsdatum auf der Website einblendet.
