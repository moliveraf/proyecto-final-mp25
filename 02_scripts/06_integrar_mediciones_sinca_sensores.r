
# 06. INTEGRAR MEDICIONES SINCA Y SENSORES
# Proyecto final: Análisis de MP2.5 en Santiago de Chile
# Ejecutar previamente los scripts 01 al 05.
# Integrar por comuna, fecha y hora e identificar estación y sensor.
# Se presupone una referencia horaria común entre ambas fuentes.

# 1. DEFINIR LA FUNCIÓN DE INTEGRACIÓN
integrar_mediciones <- function(sinca, sensor, comuna, estacion, codigo_sensor) {
  # Evitar multiplicar registros por fechas y horas duplicadas
  stopifnot(!anyNA(sinca$fecha_hora), !anyNA(sensor$fecha_hora),
            !anyDuplicated(sinca$fecha_hora),
            !anyDuplicated(sensor$fecha_hora))
  sinca |>
    select(fecha_hora, mp25_sinca = mp25) |>
    inner_join(
      sensor |> select(fecha_hora, mp25_sensor = mp25),
      by = "fecha_hora"
    ) |>
    mutate(comuna = comuna, estacion_sinca = estacion,
           sensor = codigo_sensor) |>
    arrange(fecha_hora)
}

# 2. INTEGRAR LAS MEDICIONES POR COMUNA
comparacion_parque <- integrar_mediciones(
  sinca_parque_procesado, sensor_ch56_procesado,
  "Santiago", "Parque O'Higgins", "CH56"
)
comparacion_cerro <- integrar_mediciones(
  sinca_cerro_procesado, sensor_ch4_procesado,
  "Cerro Navia", "Cerro Navia", "CH4"
)
comparacion_puente <- integrar_mediciones(
  sinca_puente_procesado, sensor_ch2_procesado,
  "Puente Alto", "Puente Alto", "CH2"
)

# 3. REUNIR LAS TRES COMUNAS
comparacion_mp25 <- bind_rows(
  comparacion_parque, comparacion_cerro, comparacion_puente
) |> arrange(comuna, fecha_hora)

stopifnot(!anyNA(comparacion_mp25),
          all(comparacion_mp25$mp25_sinca >= 0),
          all(comparacion_mp25$mp25_sensor >= 0),
          !anyDuplicated(comparacion_mp25[c("comuna", "fecha_hora")]))
print(head(comparacion_mp25))

# 4. RESUMIR LA DISPONIBILIDAD DE MEDICIONES COINCIDENTES
# Cada fila integrada representa un par de mediciones.
resumen_mediciones_coincidentes <- comparacion_mp25 |>
  group_by(comuna, estacion_sinca, sensor) |>
  summarise(n_pares_coincidentes = n(),
            primera_fecha_hora = min(fecha_hora),
            ultima_fecha_hora = max(fecha_hora), .groups = "drop")
print(resumen_mediciones_coincidentes, width = Inf)

# 5. GUARDAR LAS BASES INTEGRADAS Y LA TABLA RESUMEN
# Mantener las rutas anteriores para facilitar los análisis posteriores.
carpeta_comparacion <- "01_datos/02_datos_procesados/03_comparacion_sinca_sensores"
dir.create(carpeta_comparacion, recursive = TRUE, showWarnings = FALSE)
write_csv(comparacion_parque, file.path(carpeta_comparacion, "02_comparacion_parque_ohiggins.csv"))
write_csv(comparacion_cerro, file.path(carpeta_comparacion, "01_comparacion_cerro_navia.csv"))
write_csv(comparacion_puente, file.path(carpeta_comparacion, "03_comparacion_puente_alto.csv"))
write_csv(comparacion_mp25, file.path(carpeta_comparacion, "04_mediciones_horarias_coincidentes_sinca_sensores_tres_comunas.csv"))

carpeta_tablas <- "04_tablas/04_integracion"
dir.create(carpeta_tablas, recursive = TRUE, showWarnings = FALSE)
write_csv(resumen_mediciones_coincidentes,
          file.path(carpeta_tablas, "01_mediciones_coincidentes_sinca_sensores.csv"))

# Comprobar los archivos guardados
print(list.files(carpeta_comparacion))
print(list.files(carpeta_tablas))


# ============================================================
# FIGURA DE INTEGRACION DE MEDICIONES HORARIAS
# ============================================================

figura_integracion <- ggplot() +
  geom_segment(
    data = structure(list(y = c(7, 6, 5), sinca = c("Cerro Navia", "Parque O'Higgins", 
"Puente Alto"), sensor = c("CH4", "CH56", "CH2")), class = "data.frame", row.names = c(NA, 
-3L)),
    mapping = aes(x = 3.8, y = y, xend = 6.2, yend = y),
    colour = "#64748B",
    linewidth = 0.7
  ) +
  geom_segment(
    data = structure(list(x = 5, xend = 5, y = 7, yend = 3.9), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, xend = xend, y = y, yend = yend),
    arrow = grid::arrow(length = grid::unit(0.2, "cm"), type = "closed"),
    colour = "#64748B",
    linewidth = 0.7
  ) +
  geom_rect(
    data = structure(list(xmin = 0.3, xmax = 3.8, ymin = 7.7, ymax = 8.8), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(xmin = xmin, xmax = xmax, ymin = ymin, ymax = ymax),
    fill = "#4682B4"
  ) +
  geom_text(
    data = structure(list(x = 2.05, y = 8.4), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "Estaciones SINCA",
    colour = "white",
    fontface = "bold",
    size = 6.75
  ) +
  geom_text(
    data = structure(list(x = 2.05, y = 8), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "Datos depurados",
    colour = "white",
    size = 5.4
  ) +
  geom_rect(
    data = structure(list(xmin = 6.2, xmax = 9.7, ymin = 7.7, ymax = 8.8), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(xmin = xmin, xmax = xmax, ymin = ymin, ymax = ymax),
    fill = "#EAB54A"
  ) +
  geom_text(
    data = structure(list(x = 7.95, y = 8.4), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "Sensores calibrados",
    fontface = "bold",
    size = 6.75
  ) +
  geom_text(
    data = structure(list(x = 7.95, y = 8), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "Datos depurados",
    size = 5.4
  ) +
  geom_tile(
    data = structure(list(y = c(7, 6, 5), sinca = c("Cerro Navia", "Parque O'Higgins", 
"Puente Alto"), sensor = c("CH4", "CH56", "CH2")), class = "data.frame", row.names = c(NA, 
-3L)),
    mapping = aes(x = 2.05, y = y),
    width = 3.5,
    height = 0.75,
    fill = "#E5EFF7",
    colour = "#4682B4"
  ) +
  geom_text(
    data = structure(list(y = c(7, 6, 5), sinca = c("Cerro Navia", "Parque O'Higgins", 
"Puente Alto"), sensor = c("CH4", "CH56", "CH2")), class = "data.frame", row.names = c(NA, 
-3L)),
    mapping = aes(x = 2.05, y = y, label = sinca),
    size = 6.075
  ) +
  geom_tile(
    data = structure(list(y = c(7, 6, 5), sinca = c("Cerro Navia", "Parque O'Higgins", 
"Puente Alto"), sensor = c("CH4", "CH56", "CH2")), class = "data.frame", row.names = c(NA, 
-3L)),
    mapping = aes(x = 7.95, y = y),
    width = 3.5,
    height = 0.75,
    fill = "#FFF1D2",
    colour = "#EAB54A"
  ) +
  geom_text(
    data = structure(list(y = c(7, 6, 5), sinca = c("Cerro Navia", "Parque O'Higgins", 
"Puente Alto"), sensor = c("CH4", "CH56", "CH2")), class = "data.frame", row.names = c(NA, 
-3L)),
    mapping = aes(x = 7.95, y = y, label = sensor),
    fontface = "bold",
    size = 6.075
  ) +
  geom_rect(
    data = structure(list(xmin = 1.7, xmax = 8.3, ymin = 2.3, ymax = 3.8), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(xmin = xmin, xmax = xmax, ymin = ymin, ymax = ymax),
    fill = "#245478"
  ) +
  geom_text(
    data = structure(list(x = 5, y = 3.45), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "INTEGRACIÓN POR COMUNA",
    colour = "white",
    fontface = "bold",
    size = 6.75
  ) +
  geom_text(
    data = structure(list(x = 5, y = 3), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "inner_join()",
    colour = "white",
    size = 6.075
  ) +
  geom_text(
    data = structure(list(x = 5, y = 2.6), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "Coincidencia de fecha y hora",
    colour = "white",
    size = 5.4
  ) +
  geom_segment(
    data = structure(list(x = 5, xend = 5, y = 2.3, yend = 1.65), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, xend = xend, y = y, yend = yend),
    arrow = grid::arrow(length = grid::unit(0.2, "cm"), type = "closed"),
    colour = "#64748B",
    linewidth = 0.7
  ) +
  geom_rect(
    data = structure(list(xmin = 0.8, xmax = 9.2, ymin = 0.3, ymax = 1.55), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(xmin = xmin, xmax = xmax, ymin = ymin, ymax = ymax),
    fill = "#397B80"
  ) +
  geom_text(
    data = structure(list(x = 5, y = 1.15), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "BASE DE DATOS INTEGRADA",
    colour = "white",
    fontface = "bold",
    size = 6.75
  ) +
  geom_text(
    data = structure(list(x = 5, y = 0.65), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "Pares de mediciones horarias de las tres comunas",
    colour = "white",
    size = 5.67
  ) +
  coord_cartesian(xlim = c(0, 10), ylim = c(0, 9), expand = FALSE) +
  theme_void() +
  theme(plot.margin = margin(10, 10, 10, 10))

dir.create(
    "03_figuras/03_integracion",
    recursive = TRUE,
    showWarnings = FALSE
  )

  ggsave(
    "03_figuras/03_integracion/01_integracion_mediciones_horarias.png",
    plot = figura_integracion,
    width = 10,
    height = 7,
    dpi = 300,
    bg = "white"
  )
  

# ============================================================
# FIGURA DE METODOS DE ANALISIS
# ============================================================
figura_metodos <- ggplot() +
  geom_rect(
    data = structure(list(xmin = 2.2, xmax = 9.8, ymin = 7.4, ymax = 8.8), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(xmin = xmin, xmax = xmax, ymin = ymin, ymax = ymax),
    fill = "#397B80"
  ) +
  geom_text(
    data = structure(list(x = 6, y = 8.35), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "BASE DE DATOS INTEGRADA",
    colour = "white",
    fontface = "bold",
    size = 6.875
  ) +
  geom_text(
    data = structure(list(x = 6, y = 7.85), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = paste(format(nrow(comparacion_mp25), big.mark = ".", decimal.mark = ",", scientific = FALSE, trim = TRUE), "pares de mediciones horarias"),
    colour = "white",
    size = 6
  ) +
  geom_segment(
    data = structure(list(x = 6, xend = 6, y = 7.4, yend = 6.9), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, xend = xend, y = y, yend = yend),
    colour = "#64748B",
    linewidth = 0.6
  ) +
  geom_segment(
    data = structure(list(x = 2, xend = 10, y = 6.9, yend = 6.9), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, xend = xend, y = y, yend = yend),
    colour = "#64748B",
    linewidth = 0.6
  ) +
  geom_segment(
    data = structure(list(x = c(2, 6, 10), objetivo = c("Objetivo 1", "Objetivo 2", 
"Objetivo 3"), titulo = c("Análisis\ndescriptivo", "Regresión lineal\ny sensibilidad", 
"Análisis de\nepisodios extremos")), class = "data.frame", row.names = c(NA, 
-3L)),
    mapping = aes(x = x, y = 6.9, xend = x, yend = 6.3),
    arrow = grid::arrow(length = grid::unit(0.18, "cm"), type = "closed"),
    colour = "#64748B",
    linewidth = 0.6
  ) +
  geom_tile(
    data = structure(list(x = c(2, 6, 10), objetivo = c("Objetivo 1", "Objetivo 2", 
"Objetivo 3"), titulo = c("Análisis\ndescriptivo", "Regresión lineal\ny sensibilidad", 
"Análisis de\nepisodios extremos")), class = "data.frame", row.names = c(NA, 
-3L)),
    mapping = aes(x = x, y = 5.25),
    width = 3.7,
    height = 2.1,
    fill = "#245478"
  ) +
  geom_text(
    data = structure(list(x = c(2, 6, 10), objetivo = c("Objetivo 1", "Objetivo 2", 
"Objetivo 3"), titulo = c("Análisis\ndescriptivo", "Regresión lineal\ny sensibilidad", 
"Análisis de\nepisodios extremos")), class = "data.frame", row.names = c(NA, 
-3L)),
    mapping = aes(x = x, y = 5.9, label = objetivo),
    colour = "white",
    size = 5.625
  ) +
  geom_text(
    data = structure(list(x = c(2, 6, 10), objetivo = c("Objetivo 1", "Objetivo 2", 
"Objetivo 3"), titulo = c("Análisis\ndescriptivo", "Regresión lineal\ny sensibilidad", 
"Análisis de\nepisodios\nextremos")), row.names = c(NA, -3L), class = "data.frame"),
    mapping = aes(x = x, y = 5.05, label = titulo),
    colour = "white",
    fontface = "bold",
    size = 6,
    lineheight = 1.05
  ) +
  geom_tile(
    data = structure(list(x = c(2, 6, 10), objetivo = c("Objetivo 1", "Objetivo 2", 
"Objetivo 3"), titulo = c("Análisis\ndescriptivo", "Regresión lineal\ny sensibilidad", 
"Análisis de\nepisodios extremos")), class = "data.frame", row.names = c(NA, 
-3L)),
    mapping = aes(x = x, y = 2.2),
    width = 3.7,
    height = 3.5,
    fill = "#E5EFF7",
    colour = "#4682B4",
    linewidth = 0.5
  ) +
  geom_text(
    data = structure(list(x = 2, y = 2.85), row.names = c(NA, -1L), class = "data.frame"),
    mapping = aes(x = x, y = y),
    label = "Estadísticas\ndescriptivas",
    colour = "#243746",
    size = 6,
    lineheight = 1.1
  ) +
  geom_text(
    data = structure(list(x = 2, y = 1.75), row.names = c(NA, -1L), class = "data.frame"),
    mapping = aes(x = x, y = y),
    label = "Boxplots",
    colour = "#243746",
    size = 6
  ) +
  geom_text(
    data = structure(list(x = 6, y = 3.35), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "Modelos lineales",
    colour = "#243746",
    size = 6
  ) +
  geom_text(
    data = structure(list(x = 6, y = 2.55), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = list("Coeficiente R²"),
    colour = "#243746",
    size = 6
  ) +
  geom_text(
    data = structure(list(x = 6, y = 1.35), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "Influencia de\nvalores extremos",
    colour = "#243746",
    size = 6,
    lineheight = 1.1
  ) +
  geom_text(
    data = structure(list(x = 10, y = 3.35), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "Series temporales",
    colour = "#243746",
    size = 6
  ) +
  geom_text(
    data = structure(list(x = 10, y = 2.55), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = list("MP[2.5] > 200 ~ mu * g/m^3", parse = TRUE),
    colour = "#243746",
    size = 6
  ) +
  geom_text(
    data = structure(list(x = 10, y = 1.35), class = "data.frame", row.names = c(NA, 
-1L)),
    mapping = aes(x = x, y = y),
    label = "24 h antes y\n24 h después",
    colour = "#243746",
    size = 6,
    lineheight = 1.1
  ) +
  coord_cartesian(xlim = c(-0.2, 12.2), ylim = c(0, 9.2), expand = FALSE) +
  theme_void() +
  theme(plot.margin = margin(5, 5, 5, 5))


# Correccion de la notacion matematica
figura_metodos$layers[[17]] <- geom_text(
  data = data.frame(x = 10, y = 2.55),
  mapping = aes(x = x, y = y),
  label = "MP[2.5] > 200 ~ mu * g/m^3",
  parse = TRUE,
  colour = "#243746",
  size = 5.2,
  inherit.aes = FALSE
)

# Ajustes definitivos de tipografia y espaciado
figura_metodos$layers[[2]]$aes_params$size <- 6.2
figura_metodos$layers[[9]]$aes_params$size <- 5.2
figura_metodos$layers[[9]]$mapping$y <- 4.95

for (i in 11:18) {
  figura_metodos$layers[[i]]$aes_params$size <- 5.2
}

dir.create(
  "03_figuras/04_metodos_analisis",
  recursive = TRUE,
  showWarnings = FALSE
)

ggsave(
  "03_figuras/04_metodos_analisis/01_metodos_analisis.png",
  plot = figura_metodos,
  width = 12,
  height = 7,
  dpi = 300,
  bg = "white"
)

