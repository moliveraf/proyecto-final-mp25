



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
  <a href="https://moliveraf.github.io/proyecto-final-mp25/?v=0936274">
    Consultar informe en formato HTML
  </a>
</p>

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
  <a href="#reproducibilidad">
    <img src="https://img.shields.io/badge/08_Reproducibilidad-245478?style=for-the-badge&logo=rstudioide&logoColor=white">
  </a>
  <a href="#uso-de-ia">
    <img src="https://img.shields.io/badge/09_Uso_de_IA-245478?style=for-the-badge&logo=openai&logoColor=white">
  </a>
</p>

<p align="center">
  <a href="#referencias-bibliograficas">
    <img src="https://img.shields.io/badge/10_Referencias-245478?style=for-the-badge&logo=zotero&logoColor=white">
  </a>
</p>

<hr>

<!-- FIN DEL ÍNDICE DEL PROYECTO -->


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

<pre>
📂 <b>proyecto-final-mp25</b>
│
├── 📁 <b>01_datos</b>                                     <span style="color:#527A52;"><i># Bases de datos originales y procesadas</i></span>
│   ├── 📁 01_datos_crudos                           <span style="color:#527A52;"><i># Registros originales</i></span>
│   │   ├── 📁 01_sinca                              <span style="color:#527A52;"><i># Estaciones oficiales</i></span>
│   │   └── 📁 02_sensores_bajo_costo                <span style="color:#527A52;"><i># Sensores calibrados</i></span>
│   └── 📁 02_datos_procesados                       <span style="color:#527A52;"><i># Registros depurados e integrados</i></span>
│       ├── 📁 01_sinca                              <span style="color:#527A52;"><i># Datos SINCA depurados</i></span>
│       ├── 📁 02_sensores_bajo_costo                <span style="color:#527A52;"><i># Datos de sensores depurados</i></span>
│       └── 📁 03_comparacion_sinca_sensores         <span style="color:#527A52;"><i># Mediciones coincidentes</i></span>
│
├── 📁 <b>02_scripts</b>                                   <span style="color:#527A52;"><i># Procesamiento y análisis</i></span>
│   ├── 📄 01_cargar_librerias.r                     <span style="color:#527A52;"><i># Configuración del ambiente</i></span>
│   ├── 📄 02_cargar_datos.r                         <span style="color:#527A52;"><i># Importación de datos</i></span>
│   ├── 📄 03_explorar_datos.r                       <span style="color:#527A52;"><i># Exploración inicial</i></span>
│   ├── 📄 04_validar_datos.r                        <span style="color:#527A52;"><i># Diccionario y validación</i></span>
│   ├── 📄 05_depurar_datos.r                        <span style="color:#527A52;"><i># Depuración de registros</i></span>
│   ├── 📄 06_integrar_mediciones_sinca_sensores.r   <span style="color:#527A52;"><i># Integración de mediciones</i></span>
│   ├── 📄 07_boxplots_sinca_sensores.r              <span style="color:#527A52;"><i># Estadísticas descriptivas y boxplots</i></span>
│   ├── 📄 08_regresion_lineal_r2_sinca_sensores.r   <span style="color:#527A52;"><i># Regresión y análisis de sensibilidad</i></span>
│   └── 📄 09_analizar_episodios_extremos.r          <span style="color:#527A52;"><i># Análisis temporal de extremos</i></span>
│

├── 📁 <b>03_figuras</b>                                  <span style="color:#527A52;"><i># Visualizaciones del análisis</i></span>
│   ├── 📁 01_cobertura_temporal                    <span style="color:#527A52;"><i># Disponibilidad temporal</i></span>
│   ├── 📁 02_validacion                            <span style="color:#527A52;"><i># Alertas de validación</i></span>
│   ├── 📁 03_integracion                           <span style="color:#527A52;"><i># Integración de mediciones</i></span>
│   ├── 📁 04_metodos_analisis                      <span style="color:#527A52;"><i># Esquema de los métodos de análisis</i></span>
│   └── 📁 05_comparacion_sinca_sensores             <span style="color:#527A52;"><i># Comparación de mediciones</i></span>
│       ├── 📁 01_boxplots                          <span style="color:#527A52;"><i># Distribución de concentraciones</i></span>
│       ├── 📁 02_modelos_lineales                  <span style="color:#527A52;"><i># Regresión lineal</i></span>
│       ├── 📁 03_analisis_sensibilidad             <span style="color:#527A52;"><i># Influencia de valores extremos</i></span>
│       └── 📁 04_episodios_extremos                <span style="color:#527A52;"><i># Series temporales</i></span>
│


├── 📁 <b>04_tablas</b>                                    <span style="color:#527A52;"><i># Resultados tabulares</i></span>
│   ├── 📁 01_exploracion                            <span style="color:#527A52;"><i># Estadísticas iniciales</i></span>
│   ├── 📁 02_validacion                             <span style="color:#527A52;"><i># Controles de calidad</i></span>
│   ├── 📁 03_depuracion                             <span style="color:#527A52;"><i># Resumen de registros depurados</i></span>
│   ├── 📁 04_integracion                            <span style="color:#527A52;"><i># Mediciones coincidentes</i></span>
│   ├── 📁 05_boxplots                               <span style="color:#527A52;"><i># Estadísticas descriptivas</i></span>
│   └── 📁 06_regresion_lineal                       <span style="color:#527A52;"><i># Modelos y sensibilidad</i></span>
│
├── 📁 <b>05_imagenes</b>                                  <span style="color:#527A52;"><i># Recursos visuales de apoyo</i></span>
├── 📁 <b>06_informe</b>                                   <span style="color:#527A52;"><i># Informe elaborado en Quarto</i></span>
├── 📁 <b>docs</b>                                         <span style="color:#527A52;"><i># Publicación en GitHub Pages</i></span>
├── 📁 <b>renv</b>                                         <span style="color:#527A52;"><i># Gestión del ambiente reproducible</i></span>
│
├── 📄 proyecto-final-mp25.Rproj                     <span style="color:#527A52;"><i># Proyecto de RStudio</i></span>
├── 📄 readme.md                                     <span style="color:#527A52;"><i># Documentación general del proyecto</i></span>
├── 📄 readme.html                                   <span style="color:#527A52;"><i># Versión HTML del README</i></span>
├── 📄 renv.lock                                     <span style="color:#527A52;"><i># Versiones de los paquetes utilizados</i></span>
├── 📄 .Rprofile                                     <span style="color:#527A52;"><i># Activación del ambiente reproducible</i></span>
└── 📄 .gitignore                                    <span style="color:#527A52;"><i># Exclusiones del control de versiones</i></span>
</pre>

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


<!-- DEPURACIÓN DE LOS DATOS -->


<!-- DEPURACIÓN DE LOS DATOS -->

### 5.3. Depuración de los datos

<p align="justify">
A partir de los resultados obtenidos durante la validación, se establecieron criterios de exclusión y conservación de registros, diferenciando las alertas que comprometen la validez de los datos de aquellas de carácter informativo.
</p>

| Criterio | Decisión metodológica |
|:---|:---|
| Categorías inválidas | Excluir |
| Concentraciones faltantes | Excluir |
| Concentraciones negativas | Excluir |
| Fechas y horas faltantes | Excluir |
| Fechas fuera del período de estudio | Excluir |
| Registros duplicados | Comprobar antes de la integración |
| Concentraciones no negativas inferiores a 2 µg/m³ | Conservar |
| Concentraciones superiores a 200 µg/m³ | Conservar |

<p align="justify">
Las concentraciones no negativas inferiores a 2 µg/m³ y las superiores a 200 µg/m³ se mantuvieron en las bases de datos, dado que corresponden a alertas de carácter informativo.
</p>

<br>

<h4 align="center">
  <strong>Balance de la depuración por comuna y fuente de medición</strong>
</h4>

<br>

| Comuna | Fuente | Registros originales | Registros excluidos | Registros conservados | Conservación (%) |
|:---|:---:|---:|---:|---:|---:|
| Cerro Navia | SINCA | 5.135 | 126 | 5.009 | 97,6 |
| Cerro Navia | CH4 | 4.253 | 345 | 3.908 | 91,9 |
| Santiago | SINCA | 5.135 | 104 | 5.031 | 98,0 |
| Santiago | CH56 | 3.182 | 224 | 2.958 | 93,0 |
| Puente Alto | SINCA | 5.135 | 89 | 5.046 | 98,3 |
| Puente Alto | CH2 | 2.840 | 308 | 2.532 | 89,2 |
| **Total** | | **25.680** | **1.196** | **24.484** | **95,3** |


<p align="justify">
En términos generales, se conservó el 95,3 % de los registros originales. Las estaciones SINCA presentaron porcentajes de conservación superiores al 97 %, mientras que en los sensores de bajo costo estos oscilaron entre el 89,2 % y el 93,0 %. El sensor CH2, ubicado en Puente Alto, presentó la mayor proporción de registros excluidos (10,8 %).
</p>

<p align="justify">
Finalmente, los registros depurados se almacenaron en la carpeta 02_datos_procesados, manteniendo las bases de datos originales sin modificaciones.
</p>

<!-- FIN DE LA DEPURACIÓN DE LOS DATOS -->


<!-- INTEGRACIÓN DE LAS MEDICIONES HORARIAS -->

### 5.4. Integración de las mediciones horarias

<p align="justify">
Una vez depuradas las bases de datos, se integraron las mediciones horarias de MP<sub>2.5</sub> de las estaciones SINCA y los sensores de bajo costo calibrados, seleccionando los registros coincidentes en fecha y hora para cada comuna.
</p>

<!-- INCORPORAR FIGURA 6 DE INTEGRACIÓN -->

<br>

<p align="center">
  <img src="03_figuras/03_integracion/01_integracion_mediciones_horarias.png" width="85%">
</p>

<p align="center">
  <em>Figura 6. Integración de las mediciones horarias de MP<sub>2.5</sub>.</em>
</p>

<br>

<h4 align="center">
  <strong>Balance de la integración de las mediciones horarias por comuna</strong>
</h4>

<br>

| Comuna | Estación SINCA | Sensor | Registros SINCA depurados | Registros sensor depurados | Pares coincidentes |
|:---|:---|:---:|---:|---:|---:|
| Cerro Navia | Cerro Navia | CH4 | 5.009 | 3.908 | 3.807 |
| Santiago | Parque O’Higgins | CH56 | 5.031 | 2.958 | 2.956 |
| Puente Alto | Puente Alto | CH2 | 5.046 | 2.532 | 2.524 |
| **Total** | | | **15.086** | **9.398** | **9.287** |


<p align="justify">
Como resultado de la integración, se obtuvieron 9.287 pares de mediciones horarias coincidentes, correspondientes al 98,8 % de los registros depurados de los sensores de bajo costo. Cerro Navia presentó la mayor cantidad de pares, seguida de Santiago y Puente Alto.
</p>

<p align="justify">
La base de datos integrada constituyó el punto de partida para los análisis estadísticos y las visualizaciones desarrolladas en el proyecto.
</p>

<!-- FIN DE LA INTEGRACIÓN DE LAS MEDICIONES HORARIAS -->

<!-- MÉTODOS DE ANÁLISIS -->

### 5.5. Métodos de análisis

<p align="justify">
El análisis de las mediciones horarias coincidentes se estructuró en tres etapas, en correspondencia con los objetivos específicos del proyecto.
</p>

<!-- INCORPORAR FIGURA 7 DE MÉTODOS DE ANÁLISIS -->


<p align="center">
  <img src="03_figuras/04_metodos_analisis/01_metodos_analisis.png" width="95%">
</p>

<p align="center">
  <em>Figura 7. Métodos de análisis aplicados a las mediciones horarias coincidentes.</em>
</p>

<br>

<!-- FIN DE LOS MÉTODOS DE ANÁLISIS -->

<p align="center">
  <a href="#indice-del-proyecto">
    <img src="https://img.shields.io/badge/↑_Volver_al_índice-245478?style=for-the-badge">
  </a>
</p>

<hr>

<!-- FIN DE LA METODOLOGÍA -->


<!-- RESULTADOS -->

## 6. Resultados

### 6.1. Análisis descriptivo de las concentraciones de MP<sub>2.5</sub>

<p align="justify">
Se caracterizó la distribución de las concentraciones horarias coincidentes de MP<sub>2.5</sub> mediante estadísticos descriptivos y diagramas de caja, diferenciando por comuna y fuente de medición.
</p>

<br>

<h4 align="center">
  <strong>Estadísticas descriptivas de las concentraciones de MP<sub>2.5</sub> por comuna y fuente de medición</strong>
</h4>

| Comuna | Fuente | n | Media | DE | Mín. | Q1 | Mediana | Q3 | Máx. |
|:---|:---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Cerro Navia | SINCA | 3.807 | 34,1 | 28,2 | 1 | 14 | 26 | 46 | 214 |
| Cerro Navia | CH4 | 3.807 | 31,7 | 23,1 | 0,036 | 14,3 | 25,1 | 45,6 | 141 |
| Santiago | SINCA | 2.956 | 31,8 | 21,7 | 1 | 16 | 28 | 43 | 171 |
| Santiago | CH56 | 2.956 | 30,8 | 24,6 | 3,91 | 14,9 | 24,6 | 38,2 | 421 |
| Puente Alto | SINCA | 2.524 | 30,0 | 20,3 | 1 | 14 | 27 | 41 | 133 |
| Puente Alto | CH2 | 2.524 | 31,6 | 21,0 | 0,0812 | 14,2 | 27,9 | 44,7 | 136 |

<div style="margin-top: -20px; margin-bottom: 10px;">
  <small><i>n: número de registros; DE: desviación estándar; Q1: primer cuartil; Q3: tercer cuartil. Concentraciones expresadas en µg/m³.</i></small>
</div>

<p align="center">
  <img src="03_figuras/05_comparacion_sinca_sensores/01_boxplots/02_boxplot_sinca_sensores_por_comuna_ampliado.png" width="100%">
</p>

<p align="center">
  <small><strong>Figura 8.</strong> Distribución de las concentraciones de MP<sub>2.5</sub> por comuna y fuente de medición.</small>
</p>

<p align="justify">
Las distribuciones presentan similitudes entre ambas fuentes de medición, particularmente en Cerro Navia y Puente Alto. En Santiago se observa una mayor diferencia entre las medianas. Las seis distribuciones muestran indicios de asimetría positiva y presencia de valores atípicos.
</p>

<!-- FIN DEL ANÁLISIS DESCRIPTIVO -->


<!-- REGRESIÓN LINEAL Y ANÁLISIS DE SENSIBILIDAD -->

### 6.2. Regresión lineal y análisis de sensibilidad

<p align="justify">
La relación entre las concentraciones horarias coincidentes de MP<sub>2.5</sub> registradas por las estaciones SINCA y los sensores de bajo costo calibrados se evaluó mediante modelos de regresión lineal. La influencia de las concentraciones extremas sobre el ajuste de los modelos se examinó mediante un análisis de sensibilidad bajo dos escenarios.
</p>

<br>

<h4 align="center">
  <strong>Resultados de los modelos lineales y del análisis de sensibilidad</strong>
</h4>

<table border="1" cellpadding="8" cellspacing="0" width="100%" style="border-collapse: collapse;">
  <thead>
    <tr>
      <th align="center" width="32%">Escenario de análisis</th>
      <th align="center" width="18%">Comuna</th>
      <th align="center" width="14%">Pares de<br>mediciones</th>
      <th align="center" width="14%">Intercepto<br>(µg/m³)</th>
      <th align="center" width="13%">Pendiente</th>
      <th align="center" width="9%">R²</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td rowspan="3" align="center" valign="middle">
        <strong>Sin restricción</strong><br>
        (Todos los pares<br>de mediciones)
      </td>
      <td align="center">Cerro&nbsp;Navia</td>
      <td align="center">3.807</td>
      <td align="center">6,19</td>
      <td align="center">0,748</td>
      <td align="center">0,839</td>
    </tr>
    <tr>
      <td align="center">Santiago</td>
      <td align="center">2.956</td>
      <td align="center">3,28</td>
      <td align="center">0,863</td>
      <td align="center">0,577</td>
    </tr>
    <tr>
      <td align="center">Puente&nbsp;Alto</td>
      <td align="center">2.524</td>
      <td align="center">5,21</td>
      <td align="center">0,878</td>
      <td align="center">0,721</td>
    </tr>
    <tr>
      <td rowspan="3" align="center" valign="middle">
        <strong>Con restricción</strong><br>
        (Pares de mediciones<br>
        con concentraciones<br>
        ≤ 200 µg/m³)
      </td>
      <td align="center">Cerro&nbsp;Navia</td>
      <td align="center">3.806</td>
      <td align="center">6,13</td>
      <td align="center">0,750</td>
      <td align="center">0,839</td>
    </tr>
    <tr>
      <td align="center">Santiago</td>
      <td align="center">2.952</td>
      <td align="center">2,65</td>
      <td align="center">0,871</td>
      <td align="center">0,731</td>
    </tr>
    <tr>
      <td align="center">Puente&nbsp;Alto</td>
      <td align="center">2.524</td>
      <td align="center">5,21</td>
      <td align="center">0,878</td>
      <td align="center">0,721</td>
    </tr>
  </tbody>
</table>

<br>

<p align="center">
  <img src="03_figuras/05_comparacion_sinca_sensores/03_analisis_sensibilidad/02_comparacion_regresiones_r2_sinca_sensores.png" width="100%">
</p>

<p align="center">
  <small><strong>Figura 9.</strong> Modelos de regresión lineal entre las mediciones SINCA y los sensores de bajo costo calibrados bajo ambos escenarios de análisis.</small>
</p>

<p align="justify">
Cerro Navia presentó el mayor coeficiente de determinación en ambos escenarios. El análisis de sensibilidad evidenció que el ajuste lineal en Santiago fue el más susceptible a la presencia de concentraciones extremas, con un incremento del R² de 0,154 tras la exclusión de cuatro pares de mediciones. En Cerro Navia, el efecto fue prácticamente despreciable, mientras que en Puente Alto la ausencia de concentraciones superiores al umbral establecido determinó que ambos escenarios fueran equivalentes.
</p>

<!-- FIN DE LA REGRESIÓN LINEAL Y ANÁLISIS DE SENSIBILIDAD -->


<!-- ANÁLISIS TEMPORAL DE LOS EPISODIOS EXTREMOS -->

### 6.3. Análisis temporal de los episodios extremos

<p align="justify">
Se analizó el comportamiento temporal de las concentraciones horarias coincidentes de MP<sub>2.5</sub> durante los episodios con registros superiores a 200 µg/m³, considerando las 24 horas anteriores al inicio y las 24 horas posteriores al término de cada episodio.
</p>

<br>

<h4 align="center">
  <strong>Registros de concentraciones extremas de MP<sub>2.5</sub></strong>
</h4>

| Comuna | Fecha | Hora | SINCA (µg/m³) | Sensor calibrado (µg/m³) |
|:---|:---:|:---:|---:|---:|
| Cerro Navia | 13/06/2026 | 22:00 | **214** | 134 |
| Santiago | 14/06/2026 | 18:00 | 133 | **203** |
| Santiago | 22/06/2026 | 19:00 | 11 | **357** |
| Santiago | 22/06/2026 | 20:00 | 16 | **304** |
| Santiago | 17/08/2026 | 19:00 | 13 | **421** |

<p align="center">
  <img src="03_figuras/05_comparacion_sinca_sensores/04_episodios_extremos/01_series_temporales_episodios_extremos.png" width="100%">
</p>

<p align="center">
  <small><strong>Figura 10.</strong> Comportamiento temporal de las concentraciones de MP<sub>2.5</sub> durante los episodios extremos identificados.</small>
</p>

<p align="justify">
Se identificaron cuatro episodios extremos, uno en Cerro Navia y tres en Santiago. Durante los episodios del 13 y 14 de junio, ambas fuentes de medición presentaron patrones temporales similares, aunque con diferencias en la magnitud de las concentraciones máximas. En contraste, los episodios del 22 de junio y 17 de agosto se caracterizaron por incrementos abruptos en las concentraciones registradas por el sensor CH56, sin aumentos equivalentes en la estación SINCA.
</p>

<p align="justify">
Estas discrepancias evidencian la necesidad de examinar las condiciones locales y el funcionamiento del sensor durante dichos episodios, sin que los resultados obtenidos permitan establecer su causa.
</p>

<!-- FIN DEL ANÁLISIS TEMPORAL DE LOS EPISODIOS EXTREMOS -->

<p align="center">
  <a href="#indice-del-proyecto">
    <img src="https://img.shields.io/badge/↑_Volver_al_índice-245478?style=for-the-badge">
  </a>
</p>

<hr>

<!-- FIN DE LOS RESULTADOS -->


<!-- CONCLUSIONES -->

## 7. Conclusiones

<p align="justify">
1.&nbsp; Santiago presentó las mayores diferencias entre las medianas, mientras que las comunas de Cerro Navia y Puente Alto mostraron mayores similitudes en las distribuciones de las concentraciones de MP<sub>2.5</sub> registradas por las estaciones SINCA y los sensores de bajo costo calibrados.
</p>

<p align="justify">
2.&nbsp; Cerro Navia presentó el mayor ajuste lineal (R² = 0,839). Las concentraciones extremas influyeron principalmente en el ajuste de Santiago, cuyo R² aumentó de 0,577 a 0,731 tras la exclusión de los pares de mediciones con concentraciones superiores a 200 µg/m³.
</p>

<p align="justify">
3.&nbsp; Se identificaron cuatro episodios extremos, de los cuales dos presentaron incrementos abruptos en las concentraciones registradas por el sensor CH56, sin aumentos equivalentes en la estación SINCA.
</p>

<p align="center">
  <a href="#indice-del-proyecto">
    <img src="https://img.shields.io/badge/↑_Volver_al_índice-245478?style=for-the-badge">
  </a>
</p>

<hr>

<!-- FIN DE LAS CONCLUSIONES -->

<!-- REPRODUCIBILIDAD -->

<a id="reproducibilidad"></a>

## 8. Reproducibilidad del proyecto

<p align="justify">
Para garantizar la reproducibilidad del análisis, el proyecto incorpora los datos originales, los scripts de procesamiento y análisis, y el archivo <code>renv.lock</code>, que permite restaurar las versiones de los paquetes de R utilizados.
</p>

### 8.1. Descarga del repositorio

Clonar el repositorio mediante Git:

```bash
git clone https://github.com/moliveraf/proyecto-final-mp25.git
```

Abrir el archivo `proyecto-final-mp25.Rproj` en RStudio.

### 8.2. Restauración del entorno de trabajo

Ejecutar en la consola de RStudio:

```r
install.packages("renv")
renv::restore()
```

### 8.3. Ejecución de los scripts

<p align="justify">
Ejecutar los scripts en el orden establecido para reproducir el procesamiento de los datos, los análisis estadísticos y las visualizaciones.
</p>

```r
source("02_scripts/01_cargar_librerias.r")
source("02_scripts/02_cargar_datos.r")
source("02_scripts/03_explorar_datos.r")
source("02_scripts/04_validar_datos.r")
source("02_scripts/05_depurar_datos.r")
source("02_scripts/06_integrar_mediciones_sinca_sensores.r")
source("02_scripts/07_boxplots_sinca_sensores.r")
source("02_scripts/08_regresion_lineal_r2_sinca_sensores.r")
source("02_scripts/09_analizar_episodios_extremos.r")
```

<p align="justify">
Los datos procesados, las figuras y las tablas se generan en sus respectivas carpetas, manteniendo los datos originales sin modificaciones.
</p>

<p align="center">
  <a href="#indice-del-proyecto">
    <img src="https://img.shields.io/badge/↑_Volver_al_índice-245478?style=for-the-badge">
  </a>
</p>

<hr>


<!-- FIN DE LA REPRODUCIBILIDAD -->

<!-- DECLARACIÓN DE USO DE INTELIGENCIA ARTIFICIAL -->

<a id="uso-de-ia"></a>

## 9. Declaración de uso de inteligencia artificial

<p align="justify">
Durante el desarrollo del proyecto se utilizó ChatGPT (OpenAI) como herramienta de apoyo para la elaboración, revisión y depuración de códigos en R, así como para la optimización de las visualizaciones.
</p>

<p align="justify">
Las decisiones metodológicas, la revisión de los códigos, la interpretación de los resultados, la organización del repositorio y la redacción del informe constituyen responsabilidades de la autora.
</p>

<p align="center">
  <a href="#indice-del-proyecto">
    <img src="https://img.shields.io/badge/↑_Volver_al_índice-245478?style=for-the-badge">
  </a>
</p>

<hr>

<!-- FIN DE LA DECLARACIÓN DE USO DE INTELIGENCIA ARTIFICIAL -->


<!-- REFERENCIAS BIBLIOGRÁFICAS -->

<a id="referencias-bibliograficas"></a>

## 10. Referencias bibliográficas

<p align="justify">
&bull; Aire Ciudadano. (2026). <i>Plataforma de monitoreo de calidad del aire mediante sensores de bajo costo</i>. <a href="https://sensor.aireciudadano.com/d/xTdfdbchs/sensores-chs?orgId=1">https://sensor.aireciudadano.com/d/xTdfdbchs/sensores-chs?orgId=1</a>
</p>

<p align="justify">
&bull; IARC Working Group. (2016). <i>Outdoor air pollution</i>. IARC Monographs on the Evaluation of Carcinogenic Risks to Humans (Vol. 109). International Agency for Research on Cancer.
</p>

<p align="justify">
&bull; Ministerio del Medio Ambiente de Chile. (2026). <i>Sistema de Información Nacional de Calidad del Aire (SINCA)</i>. <a href="https://sinca.mma.gob.cl/">https://sinca.mma.gob.cl/</a>
</p>

<p align="justify">
&bull; Muñoz, R. C., Garreaud, R., Rutllant, J. A., Seguel, R., &amp; Corral, M. (2023). New observations of the meteorological conditions associated with particulate matter air pollution episodes in Santiago, Chile. <i>Atmosphere, 14</i>(9), 1454. <a href="https://doi.org/10.3390/atmos14091454">https://doi.org/10.3390/atmos14091454</a>
</p>

<p align="justify">
&bull; Puentes, R., Marchant, C., Leiva, V., Figueroa-Zúñiga, J. I., &amp; Ruggeri, F. (2021). Predicting PM2.5 and PM10 levels during critical episodes management in Santiago, Chile, with a bivariate Birnbaum–Saunders log-linear model. <i>Mathematics, 9</i>(6), 645. <a href="https://doi.org/10.3390/math9060645">https://doi.org/10.3390/math9060645</a>
</p>

<p align="justify">
&bull; World Health Organization. (2021). <i>WHO global air quality guidelines: Particulate matter (PM2.5 and PM10), ozone, nitrogen dioxide, sulfur dioxide and carbon monoxide</i>. World Health Organization.
</p>

<p align="center">
  <a href="#indice-del-proyecto">
    <img src="https://img.shields.io/badge/↑_Volver_al_índice-245478?style=for-the-badge">
  </a>
</p>

<hr>

<!-- FIN DE LAS REFERENCIAS BIBLIOGRÁFICAS -->
