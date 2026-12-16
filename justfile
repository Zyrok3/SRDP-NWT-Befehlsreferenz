# Build pdf
build:
  typst compile ./main.typ SRDP_Befehlsreferenz.pdf

# Build pdf
watch:
  typst watch ./main.typ SRDP_Befehlsreferenz.pdf

# Format all typst sourcefiles
format:
  typstyle format-all

# Build pdf inkl. Basics-Seite
build-basics:
  typst compile --input basics=true ./main.typ SRDP_Befehlsreferenz_Basics.pdf

# Build Befehlstabelle (hochkant)
build-tabelle:
  typst compile ./befehlstabelle.typ Befehlstabelle.pdf

# Build Befehlstabelle mit nur einer Spalte (Befehle)
build-tabelle-befehle:
  typst compile --input nur-befehle=true ./befehlstabelle.typ Befehlstabelle_nur_Befehle.pdf

# Build Befehlsreferenz minimal
build-minimal:
  typst compile --input minimal=true ./befehlstabelle.typ Befehlsreferenz_minimal.pdf
