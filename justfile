# Build pdf
build:
  typst compile ./main.typ SRDP_Befehlsreferenz.pdf

# Build pdf
watch:
  typst watch ./main.typ SRDP_Befehlsreferenz.pdf

# Format all typst sourcefiles
format:
  typstyle format-all
