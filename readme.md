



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

### 2.1. Fuentes de datos

<p align="justify">
Para el desarrollo del proyecto se utilizaron seis bases de datos en formato CSV, correspondientes a registros horarios de concentraciones de MP<sub>2.5</sub>, expresadas en µg/m³, provenientes de dos sistemas de monitoreo de calidad del aire.
</p>

<p align="justify">
<strong>Red oficial SINCA:</strong> registros obtenidos del Sistema de Información Nacional de Calidad del Aire del Ministerio del Medio Ambiente de Chile, correspondientes a las estaciones Cerro Navia, Parque O’Higgins y Puente Alto.
</p>

<p align="center">
  <a href="https://sinca.mma.gob.cl/">
    <img src="https://img.shields.io/badge/Acceder_a_SINCA-245478?style=for-the-badge&logo=databricks&logoColor=white">
  </a>
</p>

<p align="justify">
<strong>Red de sensores de bajo costo:</strong> registros de concentraciones de MP<sub>2.5</sub> previamente calibradas, correspondientes a los sensores CH4, CH56 y CH2. La calibración de estos sensores no constituye una etapa del presente proyecto.
</p>

<p align="center">
  <a href="https://sensor.aireciudadano.com/d/xTdfdbchs/sensores-chs?orgId=1">
    <img src="https://img.shields.io/badge/Acceder_a_Aire_Ciudadano-245478?style=for-the-badge&logo=databricks&logoColor=white">
  </a>
</p>

### 2.2. Cobertura temporal y disponibilidad de registros

<p align="justify">
Las bases de datos originales abarcan el período comprendido entre marzo y septiembre de 2026, presentando diferencias en la cobertura temporal según la fuente de medición y la comuna.
</p>

| Comuna | Estación o sensor | Fecha inicial | Fecha final | Registros originales |
|:---:|:---:|:---:|:---:|---:|
| Cerro Navia | SINCA Cerro Navia | 01/03/2026 | 30/09/2026 | 5.135 |
| Cerro Navia | CH4 | 19/03/2026 | 12/09/2026 | 4.253 |
| Santiago | SINCA Parque O’Higgins | 01/03/2026 | 30/09/2026 | 5.135 |
| Santiago | CH56 | 16/04/2026 | 27/08/2026 | 3.182 |
| Puente Alto | SINCA Puente Alto | 01/03/2026 | 30/09/2026 | 5.135 |
| Puente Alto | CH2 | 05/05/2026 | 31/08/2026 | 2.840 |
| **Total** | | | | **25.680** |

<p align="justify">
En total, las bases de datos originales contienen 25.680 registros, de los cuales 15.405 corresponden a las estaciones SINCA y 10.275 a los sensores de bajo costo calibrados.
</p>

<p align="center">
  <img src="03_figuras/01_cobertura_temporal/01_cobertura_temporal_datos_originales.png" width="90%">
</p>

<p align="center">
  <em>Figura 4. Cobertura temporal de las bases de datos originales por comuna y fuente de medición.</em>
</p>

<p align="justify">
Las diferencias en la cobertura temporal de las bases de datos condicionan la disponibilidad de mediciones horarias coincidentes entre ambos sistemas de monitoreo.
</p>

<p align="center">
  <a href="#indice-del-proyecto">
    <img src="https://img.shields.io/badge/↑_Volver_al_índice-245478?style=for-the-badge">
  </a>
</p>

<hr>

<!-- FIN DE DATOS -->

<!-- DICCIONARIO DE DATOS -->

<a id="diccionario-de-datos"></a>

## 3. Diccionario de datos

<p align="justify">
Se elaboró un diccionario de datos común para las seis bases de datos, en el cual se documentaron las variables utilizadas, sus etiquetas, tipos de datos, unidades de medida, valores válidos y criterios relacionados con los valores faltantes.
</p>

| Nombre de la variable | Etiqueta | Tipo de dato | Unidad | Valores válidos | Valores faltantes |
|:---|:---|:---:|:---:|:---|:---|
| `fuente` | Fuente de medición | Categórico | No aplica | SINCA; Sensor de bajo costo | No admite |
| `comuna` | Comuna de medición | Categórico | No aplica | Santiago; Cerro Navia; Puente Alto | No admite |
| `mp25` | Concentración horaria de MP<sub>2.5</sub> | Numérico | µg/m³ | ≥ 0. Intervalo de revisión: 2–200 µg/m³ | Admite NA en los datos originales |
| `fecha_hora` | Fecha y hora de medición | Fecha-hora | No aplica | 01/03/2026–30/09/2026 | No admite |

<p align="center">
  <a href="#indice-del-proyecto">
    <img src="https://img.shields.io/badge/↑_Volver_al_índice-245478?style=for-the-badge">
  </a>
</p>

<hr>

<!-- FIN DEL DICCIONARIO DE DATOS -->

<!-- VALIDACIÓN DE DATOS -->

<a id="validacion-de-datos"></a>

## 4. Validación de datos

<p align="justify">
Se realizó la validación de las seis bases de datos originales, considerando las categorías de las variables, la presencia de valores faltantes, la validez de las concentraciones, la cobertura temporal y la existencia de registros duplicados.
</p>

### 4.1. Validación de las estaciones SINCA

| Variable | Control | Criterio | Cerro Navia | Parque O’Higgins | Puente Alto |
|:---|:---|:---|---:|---:|---:|
| `fuente` | Categorías válidas | SINCA | 0 | 0 | 0 |
| `comuna` | Categorías válidas | Comunas seleccionadas | 0 | 0 | 0 |
| `mp25` | Valores faltantes | Identificar NA | 126 | 104 | 89 |
| `mp25` | Valores negativos | ≥ 0 µg/m³ | 0 | 0 | 0 |
| `mp25` | Concentraciones bajas | 0 ≤ MP<sub>2.5</sub> &lt; 2 µg/m³ | 84 | 73 | 66 |
| `mp25` | Concentraciones extremas | > 200 µg/m³ | 1 | 0 | 0 |
| `fecha_hora` | Valores faltantes | No admite NA | 0 | 0 | 0 |
| `fecha_hora` | Período válido | Marzo–septiembre de 2026 | 0 | 0 | 0 |
| `fecha_hora` | Duplicados | Fecha y hora únicas por estación | 0 | 0 | 0 |
| | **Registros con alertas** | | **211** | **177** | **155** |

<p align="justify">
En las tres estaciones SINCA se identificaron 319 concentraciones faltantes, 223 concentraciones inferiores a 2 µg/m³ y una concentración superior a 200 µg/m³. No se detectaron concentraciones negativas, fechas faltantes, categorías inválidas, fechas fuera del período de estudio ni registros duplicados.
</p>

### 4.2. Validación de los sensores de bajo costo

| Variable | Control | Criterio | CH4 | CH56 | CH2 |
|:---|:---|:---|---:|---:|---:|
| `fuente` | Categorías válidas | Sensor de bajo costo | 0 | 0 | 0 |
| `comuna` | Categorías válidas | Comunas seleccionadas | 0 | 0 | 0 |
| `mp25` | Valores faltantes | Identificar NA | 114 | 93 | 298 |
| `mp25` | Valores negativos | ≥ 0 µg/m³ | 62 | 0 | 10 |
| `mp25` | Concentraciones bajas | 0 ≤ MP<sub>2.5</sub> &lt; 2 µg/m³ | 22 | 0 | 27 |
| `mp25` | Concentraciones extremas | > 200 µg/m³ | 0 | 4 | 0 |
| `fecha_hora` | Valores faltantes | No admite NA | 177 | 133 | 0 |
| `fecha_hora` | Período válido | Marzo–septiembre de 2026 | 0 | 0 | 0 |
| `fecha_hora` | Duplicados | Fecha y hora únicas por sensor | 0 | 0 | 0 |
| | **Registros con alertas** | | **367** | **228** | **335** |

<p align="justify">
En los sensores de bajo costo se identificaron 505 concentraciones faltantes, 72 concentraciones negativas, 310 registros con fechas faltantes, 49 concentraciones no negativas inferiores a 2 µg/m³ y cuatro superiores a 200 µg/m³. El sensor CH2 presentó la mayor cantidad de concentraciones faltantes, mientras que el CH4 presentó la mayor cantidad de concentraciones negativas y fechas faltantes.
</p>

### 4.3. Resumen de la validación

<p align="justify">
De los nueve controles realizados, cuatro se cumplen en ambas fuentes de medición, tres requieren depuración en al menos una de las bases de datos y dos son de carácter informativo. En total, se identificaron 1.473 registros con al menos una alerta, de los cuales 543 corresponden a las estaciones SINCA y 930 a los sensores de bajo costo.
</p>

<p align="center">
  <img src="03_figuras/02_validacion/01_registros_con_alertas_por_comuna.png" width="90%">
</p>

<p align="center">
  <em>Figura 5. Distribución de los registros con alertas por comuna y fuente de medición.</em>
</p>

<p align="center">
  <a href="#indice-del-proyecto">
    <img src="https://img.shields.io/badge/↑_Volver_al_índice-245478?style=for-the-badge">
  </a>
</p>

<hr>

<!-- FIN DE LA VALIDACIÓN DE DATOS -->


<!-- METODOLOGÍA -->

<a id="metodologia"></a>

## 5. Metodología

<p align="justify">
El procesamiento, análisis y visualización de los datos se realizó en R mediante RStudio. El flujo de trabajo se organizó en nueve scripts numerados, utilizando rutas relativas a la raíz del proyecto y el paquete renv para la gestión de dependencias y la reproducibilidad del análisis.
</p>

<!-- ORGANIZACIÓN DEL REPOSITORIO -->

### 5.1. Organización del repositorio

<p align="justify">
El repositorio se estructuró en carpetas destinadas al almacenamiento de los datos originales y procesados, los scripts de análisis, las figuras, las tablas de resultados, las imágenes de apoyo y el informe final.
</p>

#### 📂 proyecto-final-mp25

**📁 01_datos**

Almacenamiento de las bases de datos originales, depuradas e integradas.

- 📁 `01_datos_crudos`
  - 📁 `01_sinca`
  - 📁 `02_sensores_bajo_costo`
- 📁 `02_datos_procesados`
  - 📁 `01_sinca`
  - 📁 `02_sensores_bajo_costo`
  - 📁 `03_comparacion_sinca_sensores`

**📁 02_scripts**

| Archivo | Descripción |
|:---|:---|
| 📄 `01_cargar_librerias.r` | Configuración del ambiente de trabajo. |
| 📄 `02_cargar_datos.r` | Importación de los datos originales. |
| 📄 `03_explorar_datos.r` | Exploración inicial de los datos. |
| 📄 `04_validar_datos.r` | Diccionario y validación de datos. |
| 📄 `05_depurar_datos.r` | Depuración de registros. |
| 📄 `06_integrar_mediciones_sinca_sensores.r` | Integración de mediciones coincidentes. |
| 📄 `07_boxplots_sinca_sensores.r` | Estadísticas descriptivas y diagramas de caja. |
| 📄 `08_regresion_lineal_r2_sinca_sensores.r` | Regresión lineal y análisis de sensibilidad. |
| 📄 `09_analizar_episodios_extremos.r` | Análisis temporal de episodios extremos. |

**📁 03_figuras**

Visualizaciones generadas durante el análisis.

- 📁 `01_cobertura_temporal`
- 📁 `02_validacion`
- 📁 `03_comparacion_sinca_sensores`
  - 📁 `01_boxplots`
  - 📁 `02_modelos_lineales`
  - 📁 `03_analisis_sensibilidad`
  - 📁 `04_episodios_extremos`

**📁 04_tablas**

Resultados tabulares de las diferentes etapas del proyecto.

- 📁 `01_exploracion`
- 📁 `02_validacion`
- 📁 `03_depuracion`
- 📁 `04_integracion`
- 📁 `05_boxplots`
- 📁 `06_regresion_lineal`

**📁 05_imagenes**

Recursos visuales de apoyo y contextualización del estudio.

**📁 06_informe**

Informe final elaborado mediante Quarto.

**📁 docs**

Publicación del informe HTML mediante GitHub Pages.

**📁 renv**

Gestión del ambiente reproducible del proyecto.

| Archivo | Descripción |
|:---|:---|
| 📄 `proyecto-final-mp25.Rproj` | Archivo del proyecto de RStudio. |
| 📄 `readme.md` | Documentación general del proyecto. |
| 📄 `readme.html` | Versión HTML del README. |
| 📄 `renv.lock` | Registro de las versiones de los paquetes utilizados. |
| 📄 `.Rprofile` | Activación del ambiente reproducible. |
| 📄 `.gitignore` | Archivos excluidos del control de versiones. |

<details>
<summary><strong>📂 Ver estructura completa del repositorio</strong></summary>

```text
proyecto-final-mp25/
│
├── 01_datos/
│   ├── 01_datos_crudos/
│   │   ├── 01_sinca/
│   │   │   ├── 01_sinca_cerro_navia_mp25_2026.csv
│   │   │   ├── 02_sinca_parque_ohiggins_mp25_2026.csv
│   │   │   └── 03_sinca_puente_alto_mp25_2026.csv
│   │   └── 02_sensores_bajo_costo/
│   │       ├── 01_sensor_cerro_navia_ch4_mp25_2026.csv
│   │       ├── 02_sensor_parque_ohiggins_ch56_mp25_2026.csv
│   │       └── 03_sensor_puente_alto_ch2_mp25_2026.csv
│   │
│   └── 02_datos_procesados/
│       ├── 01_sinca/
│       │   ├── 01_sinca_cerro_navia_mp25_2026.csv
│       │   ├── 02_sinca_parque_ohiggins_mp25_2026.csv
│       │   └── 03_sinca_puente_alto_mp25_2026.csv
│       ├── 02_sensores_bajo_costo/
│       │   ├── 01_sensor_cerro_navia_ch4_mp25_2026.csv
│       │   ├── 02_sensor_parque_ohiggins_ch56_mp25_2026.csv
│       │   └── 03_sensor_puente_alto_ch2_mp25_2026.csv
│       └── 03_comparacion_sinca_sensores/
│           ├── 01_comparacion_cerro_navia.csv
│           ├── 02_comparacion_parque_ohiggins.csv
│           ├── 03_comparacion_puente_alto.csv
│           └── 04_mediciones_horarias_coincidentes_sinca_sensores_tres_comunas.csv
│
├── 02_scripts/
│   ├── 01_cargar_librerias.r
│   ├── 02_cargar_datos.r
│   ├── 03_explorar_datos.r
│   ├── 04_validar_datos.r
│   ├── 05_depurar_datos.r
│   ├── 06_integrar_mediciones_sinca_sensores.r
│   ├── 07_boxplots_sinca_sensores.r
│   ├── 08_regresion_lineal_r2_sinca_sensores.r
│   └── 09_analizar_episodios_extremos.r
│
├── 03_figuras/
│   ├── 01_cobertura_temporal/
│   │   └── 01_cobertura_temporal_datos_originales.png
│   ├── 02_validacion/
│   │   └── 01_registros_con_alertas_por_comuna.png
│   └── 03_comparacion_sinca_sensores/
│       ├── 01_boxplots/
│       │   ├── 01_boxplot_sinca_sensores_por_comuna.png
│       │   └── 02_boxplot_sinca_sensores_por_comuna_ampliado.png
│       ├── 02_modelos_lineales/
│       │   └── 01_regresion_lineal_r2_sinca_sensores_por_comuna.png
│       ├── 03_analisis_sensibilidad/
│       │   └── 02_comparacion_regresiones_r2_sinca_sensores.png
│       └── 04_episodios_extremos/
│           ├── 01_series_temporales_episodios_extremos.png
│           └── 02_series_temporales_episodios_extremos_ampliado.png
│
├── 04_tablas/
│   ├── 01_exploracion/
│   │   └── 01_estadisticas_iniciales_sinca_sensores.csv
│   ├── 02_validacion/
│   │   ├── 01_diccionario_datos_sinca_sensores.csv
│   │   ├── 02_revision_duplicados_sinca_sensores.csv
│   │   ├── 03_resumen_alertas_sinca_sensores.csv
│   │   ├── 04_concentraciones_superiores_200_sinca_sensores.csv
│   │   └── 05_registros_con_alertas_sinca_sensores.csv
│   ├── 03_depuracion/
│   │   └── 01_resumen_datos_procesados_sinca_sensores.csv
│   ├── 04_integracion/
│   │   └── 01_mediciones_coincidentes_sinca_sensores.csv
│   ├── 05_boxplots/
│   │   └── 01_estadisticas_descriptivas_sinca_sensores_por_comuna.csv
│   └── 06_regresion_lineal/
│       ├── 01_modelos_lineales_r2_sinca_sensores.csv
│       ├── 02_pares_extremos_sinca_sensores.csv
│       └── 03_sensibilidad_r2_sinca_sensores.csv
│
├── 05_imagenes/
│   ├── 01_santiago_contaminacion.jpg
│   ├── 02_complejo_industrial_ventanas.jpg
│   ├── 03_trafico_santiago.jpg
│   ├── 04_santiago1.jpg
│   ├── 05_santiago2.jpg
│   ├── 06_fsensor.jpg
│   ├── 07_sinca.jpg
│   └── 08_sensores.jpg
│
├── 06_informe/
│   ├── informe_final_mp25_santiago.html
│   ├── informe_final_mp25_santiago_actualizado.html
│   └── informe_final_mp25_santiago_actualizado.qmd
│
├── docs/
├── renv/
├── .gitignore
├── .Rprofile
├── proyecto-final-mp25.Rproj
├── readme.html
├── readme.md
└── renv.lock
```

</details>

<!-- FIN DE LA ORGANIZACIÓN DEL REPOSITORIO -->

<!-- PAQUETES UTILIZADOS -->

### 5.2. Paquetes utilizados

<p align="justify">
Para el procesamiento, análisis y visualización de los datos se utilizaron los siguientes paquetes de R. La gestión de sus versiones mediante renv permite favorecer la reproducibilidad del proyecto.
</p>

| Paquete | Función en el proyecto |
|:---|:---|
| `tidyverse` | Manipulación, análisis y visualización de datos. |
| `readr` | Lectura y escritura de archivos CSV. |
| `dplyr` | Transformación, filtrado, agrupación e integración de datos. |
| `tidyr` | Anidado y reorganización de datos. |
| `purrr` | Aplicación de funciones a datos agrupados. |
| `lubridate` | Manipulación de fechas y horas. |
| `datawizard` | Validación de datos. |
| `ggplot2` | Generación de visualizaciones. |
| `stats` | Ajuste de modelos de regresión lineal. |
| `renv` | Gestión de dependencias y reproducibilidad. |

<!-- FIN DE PAQUETES UTILIZADOS -->

<!-- FLUJO METODOLÓGICO -->

### 5.3. Flujo metodológico

<p align="justify">
El flujo metodológico comprende las etapas de configuración del ambiente de trabajo, importación, exploración, validación, depuración e integración de los datos, seguidas del análisis estadístico descriptivo, la regresión lineal, el análisis de sensibilidad y el estudio de los episodios extremos.
</p>

<!-- PENDIENTE: INCORPORAR FIGURA 6 DEL FLUJO METODOLÓGICO -->

<!-- FIN DEL FLUJO METODOLÓGICO -->

<!-- DEPURACIÓN DE LOS DATOS -->

### 5.4. Depuración de los datos

<p align="justify">
A partir de los resultados de la validación, se establecieron criterios de exclusión y conservación de registros, diferenciando las alertas que comprometen la validez de los datos de aquellas que poseen carácter informativo.
</p>

| Criterio | Decisión metodológica |
|:---|:---|
| Categorías inválidas | Excluir |
| Concentraciones faltantes | Excluir |
| Concentraciones negativas | Excluir |
| Fechas y horas faltantes | Excluir |
| Fechas fuera del período de estudio | Excluir |
| Registros duplicados | Comprobar antes de la integración |
| Concentraciones no negativas inferiores a 2 µg/m³ | Conservar con alerta |
| Concentraciones superiores a 200 µg/m³ | Conservar con alerta |

<p align="justify">
Las concentraciones no negativas inferiores a 2 µg/m³ y las superiores a 200 µg/m³ se conservaron para el análisis, debido a que estos valores constituyen criterios de revisión y no límites de exclusión automática ni umbrales normativos.
</p>

<p align="justify">
Los datos originales se mantuvieron sin modificaciones, almacenándose los registros depurados en la carpeta 02_datos_procesados.
</p>

<!-- FIN DE LA DEPURACIÓN DE LOS DATOS -->

<!-- INTEGRACIÓN DE LAS MEDICIONES HORARIAS -->

### 5.5. Integración de las mediciones horarias

<p align="justify">
La integración de las bases de datos se realizó mediante la función inner_join(), seleccionando exclusivamente las mediciones con coincidencia exacta de fecha y hora entre cada estación SINCA y su sensor de bajo costo asociado.
</p>

<p align="justify">
Este procedimiento se desarrolló de manera independiente para cada comuna, considerando las diferencias en la cobertura temporal y en la disponibilidad de registros de ambos sistemas de monitoreo.
</p>

<!-- PENDIENTE: INCORPORAR FIGURA 7 DE INTEGRACIÓN -->

| Comuna | Estación SINCA | Sensor | Registros SINCA depurados | Registros sensor depurados | Pares coincidentes |
|:---|:---|:---:|---:|---:|---:|
| Cerro Navia | Cerro Navia | CH4 | — | — | — |
| Santiago | Parque O’Higgins | CH56 | — | — | — |
| Puente Alto | Puente Alto | CH2 | — | — | — |
| **Total** | | | — | — | — |

<p align="justify">
Las mediciones horarias coincidentes constituyeron la base de datos utilizada para los análisis estadísticos descriptivos, los modelos de regresión lineal, el análisis de sensibilidad y el estudio de los episodios extremos.
</p>

<!-- FIN DE LA INTEGRACIÓN DE LAS MEDICIONES HORARIAS -->

<p align="center">
  <a href="#indice-del-proyecto">
    <img src="https://img.shields.io/badge/↑_Volver_al_índice-245478?style=for-the-badge">
  </a>
</p>

<hr>

<!-- FIN DE LA METODOLOGÍA -->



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
