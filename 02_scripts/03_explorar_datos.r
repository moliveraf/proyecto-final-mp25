

# 03. EXPLORACIÓN INICIAL DE LOS DATOS
# Proyecto final: Análisis de MP2.5 en Santiago de Chile


# 1. EXPLORAR LA ESTRUCTURA DE LOS DATOS

# Estaciones SINCA
glimpse(sinca_parque)
glimpse(sinca_cerro)
glimpse(sinca_puente)

# Sensores de bajo costo
glimpse(sensor_ch56)
glimpse(sensor_ch4)
glimpse(sensor_ch2)


# 2. REVISAR VALORES FALTANTES (NA)

# Estaciones SINCA
colSums(is.na(sinca_parque))
colSums(is.na(sinca_cerro))
colSums(is.na(sinca_puente))

# Sensores de bajo costo
colSums(is.na(sensor_ch56))
colSums(is.na(sensor_ch4))
colSums(is.na(sensor_ch2))


# 3. REVISAR LAS FECHAS DE LOS SENSORES

# Primeras fechas registradas
head(sensor_ch56$date)
head(sensor_ch4$date)
head(sensor_ch2$date)

# Últimas fechas registradas
tail(sensor_ch56$date)
tail(sensor_ch4$date)
tail(sensor_ch2$date)


# 4. REVISAR LAS FECHAS DE LAS ESTACIONES SINCA

# Primeras fechas registradas
head(sinca_parque$`FECHA (YYMMDD)`)
head(sinca_cerro$`FECHA (YYMMDD)`)
head(sinca_puente$`FECHA (YYMMDD)`)

# Últimas fechas registradas
tail(sinca_parque$`FECHA (YYMMDD)`)
tail(sinca_cerro$`FECHA (YYMMDD)`)
tail(sinca_puente$`FECHA (YYMMDD)`)


# 5. ESTADÍSTICAS DESCRIPTIVAS INICIALES

# Unificar las concentraciones originales sin modificar las bases.
datos_exploracion <- bind_rows(
  sinca_parque |>
    transmute(fuente = "SINCA", comuna = "Santiago",
              estacion_sensor = "Parque O'Higgins",
              mp25 = coalesce(`Registros validados`,
                              `Registros preliminares`,
                              `Registros no validados`)),
  sinca_cerro |>
    transmute(fuente = "SINCA", comuna = "Cerro Navia",
              estacion_sensor = "Cerro Navia",
              mp25 = coalesce(`Registros validados`,
                              `Registros preliminares`,
                              `Registros no validados`)),
  sinca_puente |>
    transmute(fuente = "SINCA", comuna = "Puente Alto",
              estacion_sensor = "Puente Alto",
              mp25 = coalesce(`Registros validados`,
                              `Registros preliminares`,
                              `Registros no validados`)),
  sensor_ch56 |>
    transmute(fuente = "Sensor calibrado", comuna = "Santiago",
              estacion_sensor = "CH56", mp25 = PM25_S2_calibrados),
  sensor_ch4 |>
    transmute(fuente = "Sensor calibrado", comuna = "Cerro Navia",
              estacion_sensor = "CH4", mp25 = PM25_P4_calibrados),
  sensor_ch2 |>
    transmute(fuente = "Sensor calibrado", comuna = "Puente Alto",
              estacion_sensor = "CH2", mp25 = PM25_P1_calibrados)
)

# Calcular estadísticas por fuente, comuna y estación o sensor.
# Los valores negativos y extremos se conservan en esta exploración.
estadisticas_iniciales <- datos_exploracion |>
  group_by(fuente, comuna, estacion_sensor) |>
  summarise(
    n_registros = n(),
    n_disponibles = sum(!is.na(mp25)),
    promedio = mean(mp25, na.rm = TRUE),
    mediana = median(mp25, na.rm = TRUE),
    desviacion = sd(mp25, na.rm = TRUE),
    minimo = min(mp25, na.rm = TRUE),
    maximo = max(mp25, na.rm = TRUE),
    .groups = "drop"
  )

print(estadisticas_iniciales, width = Inf)

# 6. GUARDAR LA TABLA DE ESTADÍSTICAS DESCRIPTIVAS

dir.create("04_tablas/01_exploracion", recursive = TRUE,
           showWarnings = FALSE)

write_csv(
  estadisticas_iniciales,
  "04_tablas/01_exploracion/01_estadisticas_iniciales_sinca_sensores.csv"
)


# ============================================================
# FIGURA DE COBERTURA TEMPORAL DE LOS DATOS ORIGINALES
# ============================================================

library(tidyverse)
library(lubridate)

archivos_cobertura <- tibble(
  archivo = c(
    "01_sinca_cerro_navia_mp25_2026.csv",
    "02_sinca_parque_ohiggins_mp25_2026.csv",
    "03_sinca_puente_alto_mp25_2026.csv",
    "01_sensor_cerro_navia_ch4_mp25_2026.csv",
    "02_sensor_parque_ohiggins_ch56_mp25_2026.csv",
    "03_sensor_puente_alto_ch2_mp25_2026.csv"
  ),
  comuna = rep(
    c("Cerro Navia", "Santiago", "Puente Alto"),
    2
  ),
  fuente = rep(
    c("SINCA", "Sensor calibrado"),
    each = 3
  )
)

cobertura_temporal <- archivos_cobertura |>
  mutate(
    fechas = map2(archivo, fuente, function(a, f) {

      if (f == "SINCA") {

        datos <- read_delim(
          file.path(
            "01_datos/01_datos_crudos/01_sinca", a
          ),
          delim = ";",
          show_col_types = FALSE
        )

        as.Date(ymd(datos[["FECHA (YYMMDD)"]]))

      } else {

        datos <- read_csv(
          file.path(
            "01_datos/01_datos_crudos/02_sensores_bajo_costo", a
          ),
          show_col_types = FALSE
        )

        as.Date(parse_date_time(
          as.character(datos$date),
          orders = c("dmy HM", "ymd HMS", "ymd HM"),
          quiet = TRUE
        ))
      }
    }),
    inicio = map_dbl(fechas, ~ min(.x, na.rm = TRUE)),
    fin = map_dbl(fechas, ~ max(.x, na.rm = TRUE)),
    inicio = as.Date(inicio, origin = "1970-01-01"),
    fin = as.Date(fin, origin = "1970-01-01"),
    centro = inicio + as.numeric(fin - inicio) / 2,
    comuna = factor(
      comuna,
      levels = c("Cerro Navia", "Santiago", "Puente Alto")
    ),
    fuente = factor(
      fuente,
      levels = c("Sensor calibrado", "SINCA")
    )
  )

figura_cobertura <- ggplot(cobertura_temporal) +
  geom_segment(
    aes(
      x = inicio, xend = fin,
      y = fuente, yend = fuente,
      color = fuente
    ),
    linewidth = 9
  ) +
  geom_text(
    aes(
      x = centro,
      y = fuente,
      label = paste(
        format(inicio, "%d/%m"),
        format(fin, "%d/%m"),
        sep = " - "
      )
    ),
    color = "black",
    size = 5,
    fontface = "bold"
  ) +
  facet_grid(comuna ~ ., switch = "y") +
  scale_color_manual(
    values = c(
      "SINCA" = "#4682B4",
      "Sensor calibrado" = "#EAB54A"
    ),
    breaks = c("SINCA", "Sensor calibrado")
  ) +
  scale_x_date(
    date_breaks = "1 month",
    date_labels = "%b",
    limits = as.Date(c("2026-03-01", "2026-09-30"))
  ) +
  labs(x = NULL, y = NULL, color = NULL) +
  theme_minimal(base_size = 14) +
  theme(
    axis.text.y = element_blank(),
    axis.text.x = element_text(size = 13),
    strip.text.y.left = element_text(
      angle = 0,
      face = "bold",
      size = 14
    ),
    legend.position = "bottom",
    legend.text = element_text(size = 13),
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank()
  )

dir.create(
  "03_figuras/01_cobertura_temporal",
  recursive = TRUE,
  showWarnings = FALSE
)

ggsave(
  "03_figuras/01_cobertura_temporal/01_cobertura_temporal_datos_originales.png",
  plot = figura_cobertura,
  width = 10,
  height = 5,
  dpi = 300,
  bg = "white"
)
