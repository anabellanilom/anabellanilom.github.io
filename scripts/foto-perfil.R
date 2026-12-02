# =========================================================
# foto-perfil.R — Genera la foto de perfil circular del sitio
#
# Toma la foto original (images/originales/foto-ela-2026.jpeg),
# recorta un cuadrado alrededor de la cara, lo lleva a 512x512
# y aplica una máscara circular con fondo transparente.
#
# Uso, desde RStudio con el proyecto abierto:
#   source("scripts/foto-perfil.R")
# Después renderizá el sitio con source("render.R").
#
# Para usar otra foto, cambiá `original` y ajustá `recorte`
# (ancho x alto + desplazamiento x + desplazamiento y, en píxeles).
# =========================================================

if (!requireNamespace("magick", quietly = TRUE)) install.packages("magick")
library(magick)

original <- "images/originales/foto-ela-2026.jpeg"
recorte  <- "400x400+170+560"   # cuadrado centrado en la cara
salida   <- "images/perfil-circulo-512.png"
lado     <- 512

foto <- image_read(original) |>
  image_crop(recorte) |>
  image_scale(paste0(lado, "x", lado, "!"))

# Máscara circular: blanco = se ve, negro = transparente
mascara <- image_blank(lado, lado, "black") |>
  image_draw()
symbols(lado / 2, lado / 2, circles = lado / 2 - 0.5,
        bg = "white", fg = "white", inches = FALSE, add = TRUE)
dev.off()

circulo <- image_composite(foto, mascara, operator = "copyopacity") |>
  image_background("none", flatten = FALSE)

image_write(circulo, salida, format = "png")

# Copia también en docs/ para que se vea apenas se publique
if (dir.exists("docs/images")) file.copy(salida, "docs/images/", overwrite = TRUE)

message("Foto generada en ", salida)
