# =========================================================
# render.R — Renderiza el sitio completo (español + inglés)
#
# Usá SIEMPRE este script para publicar, en lugar de
# `quarto render` o del botón "Render" de RStudio.
# Esos generan solo la versión en español y dejan la versión
# en inglés sin el menú de idioma (las páginas /en/ desaparecen).
#
# Cómo usarlo, desde RStudio con el proyecto abierto:
#   source("render.R")
# Después:
#   git add docs && git commit -m "Renderizar sitio" && git push
# =========================================================

if (!requireNamespace("babelquarto", quietly = TRUE)) {
  install.packages(
    "babelquarto",
    repos = c("https://ropensci.r-universe.dev", "https://cloud.r-project.org")
  )
}

babelquarto::render_website()

# GitHub Pages: servir los archivos tal cual, sin procesarlos con Jekyll
file.create("docs/.nojekyll")

message("Listo. Revisá que existan docs/index.html y docs/en/index.html antes de hacer push.")
