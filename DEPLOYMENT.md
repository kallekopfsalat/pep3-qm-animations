# GitHub Pages Deployment – Kurzanleitung

Folge einmalig diesen **4 Schritten**, um die Simulationen unter `simulations/` live zu schalten und im Skript-PDF direkt anklickbar zu machen:

1. **GitHub-Repository anlegen:**
   Erstelle auf GitHub ein neues Repository (z. B. `pep3-quantenmechanik`) und verbinde dieses lokale Verzeichnis damit:
   ```powershell
   git init
   git branch -M main
   git remote add origin https://github.com/DEIN-GITHUB-USER/DEIN-REPO-NAME.git
   ```

2. **`sim-base-url` in `template.typ` anpassen & Skript neu kompilieren:**
   Öffne `template.typ`, ersetze oben die Platzhalter in
   ```typst
   #let sim-base-url = "https://DEIN-GITHUB-USER.github.io/DEIN-REPO-NAME"
   ```
   durch deinen GitHub-Benutzernamen und Repo-Namen (ohne abschließenden `/`) und kompiliere das Skript neu:
   ```powershell
   typst compile main.typ main.pdf
   ```

3. **Dateien auf GitHub pushen:**
   ```powershell
   git add .
   git commit -m "Skript und interaktive PEP3-Simulationen"
   git push -u origin main
   ```

4. **GitHub Pages aktivieren:**
   Öffne auf GitHub dein Repository unter **Settings → Pages** und stelle bei **Build and deployment → Source** auf **GitHub Actions**. Nach ca. 30–60 Sekunden ist der Hub unter `https://DEIN-GITHUB-USER.github.io/DEIN-REPO-NAME/` erreichbar.
