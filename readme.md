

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
  <strong>Proyecto Final: Postgrado Visualización y Análisis de Datos Medioambientales</strong><br>
  Pontificia Universidad Católica de Chile<br>
  Doctorado en Ciencias de la Ingeniería<br>
  Autora: María Cristina Olivera Ferrer<br>
  Fecha de elaboración: 3 de diciembre de 2026
</p>

<hr>

<p align="center">
  <a href="https://moliveraf.github.io/proyecto-final-mp25/">
    Consultar informe en formato HTML
  </a>
</p>

<hr>

<!-- ÍNDICE DEL PROYECTO -->

<a id="indice-del-proyecto"></a>

<h3 align="center">Índice del proyecto</h3>

<p align="center">
  <a href="#descripcion-del-proyecto">
    <img src="https://img.shields.io/badge/01_Descripción_del_proyecto-245478?style=for-the-badge&logo=readme&logoColor=white">
  </a>
  <a href="#datos">
    <img src="https://img.shields.io/badge/02_Datos-245478?style=for-the-badge&logo=databricks&logoColor=white">
  </a>
  <a href="#diccionario-de-datos">
    <img src="https://img.shields.io/badge/03_Diccionario-245478?style=for-the-badge&logo=gitbook&logoColor=white">
  </a>
</p>

<p align="center">
  <a href="#validacion-de-datos">
    <img src="https://img.shields.io/badge/04_Validación-245478?style=for-the-badge&logo=checkmarx&logoColor=white">
  </a>
  <a href="#metodologia">
    <img src="https://img.shields.io/badge/05_Metodología-245478?style=for-the-badge&logo=r&logoColor=white">
  </a>
  <a href="#resultados">
    <img src="https://img.shields.io/badge/06_Resultados-245478?style=for-the-badge&logo=plotly&logoColor=white">
  </a>
</p>

<p align="center">
  <a href="#conclusiones">
    <img src="https://img.shields.io/badge/07_Conclusiones-245478?style=for-the-badge">
  </a>
  <a href="#organizacion-del-repositorio">
    <img src="https://img.shields.io/badge/08_Repositorio-245478?style=for-the-badge&logo=github&logoColor=white">
  </a>
  <a href="#reproducibilidad">
    <img src="https://img.shields.io/badge/09_Reproducibilidad-245478?style=for-the-badge&logo=rstudioide&logoColor=white">
  </a>
</p>

<p align="center">
  <a href="#declaracion-de-uso-de-ia">
    <img src="https://img.shields.io/badge/10_Uso_de_IA-245478?style=for-the-badge">
  </a>
  <a href="#referencias-bibliograficas">
    <img src="https://img.shields.io/badge/11_Referencias-245478?style=for-the-badge&logo=zotero&logoColor=white">
  </a>
</p>

<hr>

<!-- DESCRIPCIÓN DEL PROYECTO -->

<a id="descripcion-del-proyecto"></a>

## 1. Descripción del proyecto

<!-- CONTEXTO -->

### 1.1. Contexto

<p align="justify">
La contaminación atmosférica por material particulado fino (MP<sub>2.5</sub>) constituye un problema ambiental y de salud pública en Santiago de Chile. Este contaminante se encuentra asociado a diversas fuentes de emisión, entre las que se destacan el transporte en ruta, la combustión de leña, las actividades industriales y la generación de energía.
</p>

<p align="center">
  <img src="05_imagenes/06_fsensor.jpg" width="55%">
</p>

<p align="center">
  <em>Figura 1. Principales fuentes de emisión asociadas al MP<sub>2.5</sub>.</em>
</p>

<p align="justify">
La configuración geográfica de la cuenca de Santiago y las condiciones meteorológicas favorecen la acumulación del MP<sub>2.5</sub> y condicionan la distribución espacial y temporal de sus concentraciones (Muñoz et al., 2023; Puentes et al., 2021).
</p>

<p align="center">
  <img src="05_imagenes/04_santiago1.jpg" width="45%" height="180">
  <img src="05_imagenes/05_santiago2.jpg" width="45%" height="180">
</p>

<p align="center">
  <em>Figura 2. Condiciones de contaminación atmosférica en Santiago de Chile.</em>
</p>

<p align="justify">
Debido a su reducido tamaño, las partículas finas pueden penetrar profundamente en las vías respiratorias, alcanzar el torrente sanguíneo y afectar diferentes órganos, representando un riesgo para la salud de la población (OMS, 2021; IARC, 2016).
</p>

<p align="justify">
En este contexto, la disponibilidad de registros de MP<sub>2.5</sub> provenientes de estaciones oficiales y sensores de bajo costo calibrados ofrece la posibilidad de ampliar el conocimiento sobre el comportamiento de este contaminante en Santiago de Chile. En el presente estudio, se consideran mediciones coincidentes aquellas registradas en la misma fecha y hora por una estación SINCA y su sensor de bajo costo asociado.
</p>

<p align="center">
  <a href="https://www.youtube.com/watch?v=8heIXi31cdU">
    <img src="https://img.shields.io/badge/Ver_recurso_audiovisual_sobre_contexto_del_estudio-245478?style=for-the-badge&logo=youtube&logoColor=white">
  </a>
</p>

<!-- FIN DEL CONTEXTO -->

<!-- ÁREA DE ESTUDIO -->

### 1.2. Área de estudio

<p align="justify">
El área de estudio comprende tres comunas de Santiago de Chile: Cerro Navia, Santiago y Puente Alto, seleccionadas considerando su ubicación geográfica, sus diferentes características urbanas y la disponibilidad de registros de MP<sub>2.5</sub> provenientes de estaciones oficiales SINCA y sensores de bajo costo calibrados.
</p>

| Comuna | Ubicación | Características generales | Estación SINCA | Sensor calibrado |
|:---:|:---:|:---|:---:|:---:|
| Cerro Navia | Poniente | Zona residencial con presencia de actividades industriales en su entorno. | Cerro Navia | CH4 |
| Santiago | Centro | Intensa actividad urbana, comercial y elevado flujo vehicular. | Parque O’Higgins | CH56 |
| Puente Alto | Suroriente | Zona residencial cercana a la cordillera de los Andes. | Puente Alto | CH2 |

<p align="justify">
La selección de estas comunas permite explorar el comportamiento de las concentraciones de MP<sub>2.5</sub> en entornos urbanos con diferentes características geográficas y actividades antropogénicas.
</p>

<table align="center">
  <tr>
    <th width="50%">Red oficial SINCA</th>
    <th width="50%">Red de sensores de bajo costo</th>
  </tr>
  <tr>
    <td align="center">
      <img src="05_imagenes/07_sinca.jpg" width="100%">
    </td>
    <td align="center">
      <img src="05_imagenes/08_sensores.jpg" width="100%">
    </td>
  </tr>
</table>

<p align="center">
  <em>Figura 3. Distribución espacial de las estaciones SINCA y los sensores de bajo costo calibrados.</em>
</p>

<!-- FIN DEL ÁREA DE ESTUDIO -->

<!-- OBJETIVOS -->

### 1.3. Objetivos

**Objetivo general**

<p align="justify">
Analizar la distribución espacial y el comportamiento temporal de las concentraciones de MP<sub>2.5</sub> en las comunas de Cerro Navia, Santiago y Puente Alto, mediante técnicas de análisis exploratorio y visualización de datos, evaluando la relación entre las mediciones de las estaciones oficiales SINCA y los sensores de bajo costo calibrados.
</p>

**Objetivos específicos**

<ol>
  <li>
    <p align="justify">
    Caracterizar y comparar la distribución de las concentraciones de MP<sub>2.5</sub> por comuna y fuente de medición.
    </p>
  </li>
  <li>
    <p align="justify">
    Evaluar la relación entre las mediciones horarias coincidentes mediante modelos de regresión lineal y determinar la influencia de las concentraciones extremas en dicha relación.
    </p>
  </li>
  <li>
    <p align="justify">
    Analizar el comportamiento temporal de las concentraciones de MP<sub>2.5</sub> durante los episodios extremos identificados, considerando las 24 horas anteriores al inicio y las 24 horas posteriores al término de cada episodio.
    </p>
  </li>
</ol>

<!-- FIN DE LOS OBJETIVOS -->

<p align="center">
  <a href="#indice-del-proyecto">
    <img src="https://img.shields.io/badge/↑_Volver_al_índice-245478?style=for-the-badge">
  </a>
</p>

<hr>

<!-- FIN DE LA DESCRIPCIÓN DEL PROYECTO -->

<!-- DATOS -->

<a id="datos"></a>

## 2. Datos


## 2. Datos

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
