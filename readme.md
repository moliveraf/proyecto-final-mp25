
<!-- PORTADA -->

<h2 align="center">
Análisis exploratorio del MP<sub>2.5</sub> en Santiago de Chile
</h2>

<hr>

<p align="center">
  <img src="05_imagenes/01_santiago_contaminacion.jpg" width="32%" height="160">
  <img src="05_imagenes/02_complejo_industrial_ventanas.jpg" width="32%" height="160">
  <img src="05_imagenes/03_trafico_santiago.jpg" width="32%" height="160">
</p>

<h4 align="center">
Comparación de mediciones de las estaciones SINCA de Cerro Navia, Parque O’Higgins y Puente Alto con sensores de bajo costo calibrados
</h4>

<hr>

<p align="center">
  <strong>Proyecto Final: Postgrado Visualización y Análisis de Datos Medioambientales</strong>
</p>

<p align="center">
  Pontificia Universidad Católica de Chile
</p>

<p align="center">
  Doctorado en Ciencias de la Ingeniería
</p>

<p align="center">
  <strong>Autora:</strong> María Cristina Olivera Ferrer
</p>

<p align="center">
  <strong>Fecha de elaboración:</strong> 3 de diciembre de 2026
</p>

<hr>

<!-- FIN DE LA PORTADA -->

<p align="center">
  <a href="https://moliveraf.github.io/proyecto-final-mp25/">
    Consultar informe en formato HTML
  </a>
</p>

<hr>
---

<!-- ÍNDICE DEL PROYECTO -->

<h3 align="center">Índice del proyecto</h3>

<p align="center">
  <a href="#descripción-del-proyecto"><img src="https://img.shields.io/badge/01-Descripción_del_proyecto-245478?style=for-the-badge&logo=readme&logoColor=white"></a>
  <a href="#datos"><img src="https://img.shields.io/badge/02-Datos-245478?style=for-the-badge&logo=databricks&logoColor=white"></a>
  <a href="#diccionario-de-datos"><img src="https://img.shields.io/badge/03-Diccionario-245478?style=for-the-badge&logo=gitbook&logoColor=white"></a>
</p>

<p align="center">
  <a href="#validación-de-datos"><img src="https://img.shields.io/badge/04-Validación-245478?style=for-the-badge&logo=checkmarx&logoColor=white"></a>
  <a href="#metodología"><img src="https://img.shields.io/badge/05-Metodología-245478?style=for-the-badge&logo=r&logoColor=white"></a>
  <a href="#resultados"><img src="https://img.shields.io/badge/06-Resultados-245478?style=for-the-badge&logo=plotly&logoColor=white"></a>
</p>

<p align="center">
  <a href="#conclusiones"><img src="https://img.shields.io/badge/07-Conclusiones-245478?style=for-the-badge"></a>
  <a href="#organización-del-repositorio"><img src="https://img.shields.io/badge/08-Repositorio-245478?style=for-the-badge&logo=github&logoColor=white"></a>
  <a href="#reproducibilidad"><img src="https://img.shields.io/badge/09-Reproducibilidad-245478?style=for-the-badge&logo=rstudioide&logoColor=white"></a>
</p>

<p align="center">
  <a href="#declaración-de-uso-de-ia"><img src="https://img.shields.io/badge/10-Uso_de_IA-245478?style=for-the-badge"></a>
  <a href="#referencias-bibliográficas"><img src="https://img.shields.io/badge/11-Referencias-245478?style=for-the-badge&logo=zotero&logoColor=white"></a>
</p>

<hr>

<!-- FIN DEL ÍNDICE -->






## Video de apoyo

El siguiente recurso audiovisual complementa la presentación del contexto del estudio.

[![Ver video de apoyo en YouTube](https://img.youtube.com/vi/8heIXi31cdU/hqdefault.jpg)](https://www.youtube.com/watch?v=8heIXi31cdU)

[Ver el video en YouTube](https://www.youtube.com/watch?v=8heIXi31cdU)

---

## Proyecto

El material particulado fino (MP2.5) constituye un problema relevante de calidad del aire en Santiago de Chile. Este proyecto explora su variabilidad espacial y temporal mediante registros horarios de estaciones oficiales SINCA y sensores de bajo costo previamente calibrados, comparados en períodos coincidentes.

Objetivo: analizar las concentraciones de MP2.5 en Cerro Navia, Santiago y Puente Alto, caracterizar sus distribuciones, explorar la asociación lineal entre fuentes y examinar el efecto de observaciones extremas. La calibración instrumental de los sensores no forma parte del estudio.

## Datos y área de estudio

| Comuna | Sector | Estación SINCA | Sensor calibrado |
|:--|:--|:--|:--|
| Cerro Navia | Poniente | Cerro Navia | CH4 |
| Santiago | Centro | Parque O'Higgins | CH56 |
| Puente Alto | Suroriente | Puente Alto | CH2 |

### Justificación de la selección de las comunas

Se seleccionaron las comunas de Cerro Navia, Santiago y Puente Alto debido a su ubicación geográfica en distintos sectores de la ciudad: poniente, centro y suroriente, respectivamente. Esta distribución permite explorar la variabilidad espacial de las concentraciones de MP2.5 en Santiago de Chile. Asimismo, la disponibilidad de mediciones de estaciones SINCA y sensores de bajo costo calibrados en las tres comunas permite comparar las concentraciones horarias coincidentes entre ambas fuentes de información.

| Fuente | Período disponible |
|:--|:--|
| SINCA (tres estaciones) | 01/03/2026–30/09/2026 |
| Sensor CH4 | 19/03/2026–12/09/2026 |
| Sensor CH56 | 16/04/2026–27/08/2026 |
| Sensor CH2 | 05/05/2026–31/08/2026 |

### Redes de monitoreo

| Estaciones SINCA | Sensores de bajo costo |
|:--:|:--:|
| ![Red SINCA](05_imagenes/04_sinca.jpg) | ![Red de sensores](05_imagenes/05_sensores.jpg) |

### Contexto urbano y fuentes de MP2.5

| Contexto urbano de Santiago | Fuentes y monitoreo de MP2.5 |
|:--:|:--:|
| ![Santiago de Chile](05_imagenes/02_santiago2.jpg) | ![Fuentes de MP2.5](05_imagenes/03_fsensor.jpg) |

Procedencia: [SINCA, Ministerio del Medio Ambiente](https://sinca.mma.gob.cl/) y registros calibrados facilitados para el proyecto ([Aire Ciudadano](https://sensor.aireciudadano.com/d/xTdfdbchs/sensores-chs?orgId=1)). Los datos originales se conservan sin modificaciones. Las comparaciones utilizan únicamente fechas y horas coincidentes.

## Diccionario de datos

Se construyó un único diccionario manual mediante `tribble()` en `02_scripts/04_validar_datos.r`, con variables comunes a ambas fuentes:

| Variable | Descripción | Tipo | Unidad | Valores esperados / tratamiento de faltantes |
|:--|:--|:--|:--|:--|
| `fuente` | Origen de la medición | Categórica | — | SINCA o sensor de bajo costo; sin NA |
| `comuna` | Sector de monitoreo | Categórica | — | Santiago, Cerro Navia o Puente Alto; sin NA |
| `mp25` | Concentración horaria de MP2.5 | Numérica | µg/m³ | No negativa; 2–200 como intervalo exploratorio de revisión; NA identificados en validación y excluidos en depuración |
| `fecha_hora` | Fecha y hora de medición | Fecha-hora | — | Períodos de 2026 estudiados; sin NA en datos depurados |

Para SINCA, `mp25` se obtiene mediante `coalesce()` con prioridad para registros validados, luego preliminares y finalmente no validados. Las concentraciones inferiores a 2 o superiores a 200 µg/m³ se revisan, pero no se eliminan automáticamente. El intervalo es un criterio exploratorio, no un límite normativo.

## Metodología

| Etapa | Procedimiento |
|:--|:--|
| 1. Importación y exploración | Cargar seis archivos originales y revisar estructura, períodos y valores faltantes |
| 2. Validación | Homogeneizar variables; documentar datos; identificar duplicados, NA y alertas |
| 3. Depuración | Excluir concentraciones faltantes o negativas y registros sin fecha-hora válida |
| 4. Integración | Emparejar mediciones horarias coincidentes por comuna |
| 5. Distribución | Calcular estadísticas descriptivas y visualizar boxplots |
| 6. Relación lineal | Ajustar regresiones por comuna y examinar R² |
| 7. Sensibilidad | Comparar modelos con todos los pares y sin pares con alguna concentración superior a 200 µg/m³ |
| 8. Episodios extremos | Examinar ventanas de 24 h antes y después de los episodios |

El procesamiento y análisis de los datos se realizó en R, utilizando principalmente los paquetes `tidyverse` y `ggplot2`. Mediante modelos de regresión lineal se evaluó la relación entre las concentraciones horarias de MP2.5 registradas por las estaciones SINCA y los sensores de bajo costo calibrados. Los valores del coeficiente de determinación (R²) muestran distintos grados de asociación lineal entre ambas fuentes según la comuna, al indicar la proporción de variabilidad explicada por cada modelo. Este resultado describe la relación estadística entre las mediciones, sin demostrar por sí solo concordancia instrumental.

## Resultados principales

### 1. Mediciones coincidentes

Se integraron 9.287 pares horarios:

| Comuna | Pares coincidentes |
|:--|--:|
| Cerro Navia | 3.807 |
| Puente Alto | 2.524 |
| Santiago | 2.956 |
| Total | 9.287 |

### 2. Distribución de MP2.5

| Comuna | Promedio SINCA (µg/m³) | Promedio sensor (µg/m³) |
|:--|--:|--:|
| Cerro Navia | 34,1 | 31,7 |
| Puente Alto | 30,0 | 31,6 |
| Santiago | 31,8 | 30,8 |

![Boxplots de MP2.5 por comuna y fuente](03_figuras/01_comparacion_sinca_sensores/01_boxplots/02_boxplot_sinca_sensores_por_comuna_ampliado.png)

*Figura 1. Distribución de las concentraciones horarias coincidentes, con escala ampliada.*

Cerro Navia presenta el promedio SINCA más alto de las tres comunas en los períodos coincidentes. Las diferencias de cobertura temporal impiden interpretar estos promedios como comparaciones estacionales equivalentes.

### 3. Regresión y sensibilidad a valores extremos

| Comuna | R² con todos los pares | R² sin extremos | Pares excluidos |
|:--|--:|--:|--:|
| Cerro Navia | 0,839 | 0,839 | 1 |
| Puente Alto | 0,721 | 0,721 | 0 |
| Santiago | 0,577 | 0,731 | 4 |

![Comparación de regresiones con y sin extremos](03_figuras/01_comparacion_sinca_sensores/03_analisis_sensibilidad/02_comparacion_regresiones_r2_sinca_sensores.png)

*Figura 2. Sensibilidad del ajuste lineal a las observaciones superiores a 200 µg/m³.*

En Santiago, retirar cuatro pares extremos eleva R² de 0,577 a 0,731. La exclusión se utiliza solo en el análisis de sensibilidad, sin modificar la base general.

### 4. Episodios extremos

Se identificaron cinco pares extremos, agrupados en cuatro episodios:

| Comuna | Fecha | Pares extremos | Fuente que supera 200 µg/m³ |
|:--|:--|--:|:--|
| Cerro Navia | 13/06/2026 | 1 | SINCA |
| Santiago | 14/06/2026 | 1 | CH56 |
| Santiago | 22/06/2026 | 2 | CH56 |
| Santiago | 17/08/2026 | 1 | CH56 |

![Series temporales de episodios extremos](03_figuras/01_comparacion_sinca_sensores/04_episodios_extremos/02_series_temporales_episodios_extremos_ampliado.png)

*Figura 3. Episodios extremos con escala ampliada de 0 a 150 µg/m³.*

Los episodios del 22 de junio y 17 de agosto en Santiago presentan picos abruptos en CH56 sin incrementos equivalentes en Parque O'Higgins. Los registros disponibles no permiten determinar de forma concluyente el origen de esos picos.

## Conclusiones

Las mediciones de SINCA y sensores calibrados muestran asociaciones lineales positivas, con diferencias entre comunas. Un número reducido de pares extremos modifica apreciablemente el ajuste en Santiago. Estos valores podrían relacionarse con un evento atípico, como un incendio, aunque no se ha determinado su origen. Por ello, conviene examinar su contexto temporal antes de decidir si excluirlos de un análisis.

## Organización del repositorio

La siguiente estructura muestra las carpetas, subcarpetas y archivos del proyecto.

```text
proyecto-final-mp25/
|
|-- 01_datos/
|   |-- 01_datos_crudos/
|   |   |-- 01_sinca/
|   |   |   |-- 01_sinca_cerro_navia_mp25_2026.csv
|   |   |   |-- 02_sinca_parque_ohiggins_mp25_2026.csv
|   |   |   |-- 03_sinca_puente_alto_mp25_2026.csv
|   |   |-- 02_sensores_bajo_costo/
|   |   |   |-- 01_sensor_cerro_navia_ch4_mp25_2026.csv
|   |   |   |-- 02_sensor_parque_ohiggins_ch56_mp25_2026.csv
|   |   |   |-- 03_sensor_puente_alto_ch2_mp25_2026.csv
|   |-- 02_datos_procesados/
|   |   |-- 01_sinca/
|   |   |   |-- 01_sinca_cerro_navia_mp25_2026.csv
|   |   |   |-- 02_sinca_parque_ohiggins_mp25_2026.csv
|   |   |   |-- 03_sinca_puente_alto_mp25_2026.csv
|   |   |-- 02_sensores_bajo_costo/
|   |   |   |-- 01_sensor_cerro_navia_ch4_mp25_2026.csv
|   |   |   |-- 02_sensor_parque_ohiggins_ch56_mp25_2026.csv
|   |   |   |-- 03_sensor_puente_alto_ch2_mp25_2026.csv
|   |   |-- 03_comparacion_sinca_sensores/
|   |   |   |-- 01_comparacion_cerro_navia.csv
|   |   |   |-- 02_comparacion_parque_ohiggins.csv
|   |   |   |-- 03_comparacion_puente_alto.csv
|   |   |   |-- 04_mediciones_horarias_coincidentes_sinca_sensores_tres_comunas.csv
|
|-- 02_scripts/
|   |-- 01_cargar_librerias.r
|   |-- 02_cargar_datos.r
|   |-- 03_explorar_datos.r
|   |-- 04_validar_datos.r
|   |-- 05_depurar_datos.r
|   |-- 06_integrar_mediciones_sinca_sensores.r
|   |-- 07_boxplots_sinca_sensores.r
|   |-- 08_regresion_lineal_r2_sinca_sensores.r
|   |-- 09_analizar_episodios_extremos.r
|
|-- 03_figuras/
|   |-- 01_comparacion_sinca_sensores/
|   |   |-- 01_boxplots/
|   |   |   |-- 01_boxplot_sinca_sensores_por_comuna.png
|   |   |   |-- 02_boxplot_sinca_sensores_por_comuna_ampliado.png
|   |   |-- 02_modelos_lineales/
|   |   |   |-- 01_regresion_lineal_r2_sinca_sensores_por_comuna.png
|   |   |-- 03_analisis_sensibilidad/
|   |   |   |-- 02_comparacion_regresiones_r2_sinca_sensores.png
|   |   |-- 04_episodios_extremos/
|   |   |   |-- 01_series_temporales_episodios_extremos.png
|   |   |   |-- 02_series_temporales_episodios_extremos_ampliado.png
|
|-- 04_tablas/
|   |-- 01_exploracion/
|   |   |-- 01_estadisticas_iniciales_sinca_sensores.csv
|   |-- 02_validacion/
|   |   |-- 01_diccionario_datos_sinca_sensores.csv
|   |   |-- 02_revision_duplicados_sinca_sensores.csv
|   |   |-- 03_resumen_alertas_sinca_sensores.csv
|   |   |-- 04_concentraciones_superiores_200_sinca_sensores.csv
|   |   |-- 05_registros_con_alertas_sinca_sensores.csv
|   |-- 03_depuracion/
|   |   |-- 01_resumen_datos_procesados_sinca_sensores.csv
|   |-- 04_integracion/
|   |   |-- 01_mediciones_coincidentes_sinca_sensores.csv
|   |-- 05_boxplots/
|   |   |-- 01_estadisticas_descriptivas_sinca_sensores_por_comuna.csv
|   |-- 06_regresion_lineal/
|   |   |-- 01_modelos_lineales_r2_sinca_sensores.csv
|   |   |-- 02_pares_extremos_sinca_sensores.csv
|   |   |-- 03_sensibilidad_r2_sinca_sensores.csv
|
|-- 05_imagenes/
|   |-- 01_santiago1.jpg
|   |-- 02_santiago2.jpg
|   |-- 03_fsensor.jpg
|   |-- 04_sinca.jpg
|   |-- 05_sensores.jpg
|
|-- 06_informe/
|   |-- informe_final_mp25_santiago.qmd
|
|-- docs/
|   |-- index.html
|
|-- renv/
|-- renv.lock
|-- .gitignore
|-- .Rprofile
|-- readme.md
|-- readme.html
|-- proyecto-final-mp25.Rproj
```

## Reproducibilidad

El repositorio conserva los datos originales y usa rutas relativas. El ambiente de paquetes se registra en `renv.lock`. Para reproducir el procesamiento:

```r
renv::restore()
renv::status()
```

## Referencias

- [Sistema de Información Nacional de Calidad del Aire (SINCA)](https://sinca.mma.gob.cl/). Ministerio del Medio Ambiente de Chile.
- [Aire Ciudadano: sensores CHS](https://sensor.aireciudadano.com/d/xTdfdbchs/sensores-chs?orgId=1).
- Jorquera, H., & Barraza, F. (2012). Source apportionment of ambient PM2.5 in Santiago, Chile: 1999 and 2004 results. *Science of the Total Environment, 435–436*, 418–429. https://doi.org/10.1016/j.scitotenv.2012.07.049
- Romero, H., et al. (2010). Climas urbanos y contaminación atmosférica en Santiago de Chile. *EURE, 36*(109). [Artículo](https://www.scielo.cl/scielo.php?pid=S0250-71612010000300002&script=sci_arttext).
- Wilke, C. O. (2019). *Fundamentals of Data Visualization*. O'Reilly Media. https://clauswilke.com/dataviz/
