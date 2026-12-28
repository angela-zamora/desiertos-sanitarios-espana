# Radiografía del Sistema Sanitario Español: cobertura asistencial y desiertos sanitarios

Análisis territorial a escala municipal (8.132 municipios) de la cobertura de hospitales públicos y centros de Atención Primaria en España frente al envejecimiento demográfico, elaborado con datos abiertos oficiales del Ministerio de Sanidad, INE e IGN–CNIG.

🔗 **[Explorar el dashboard interactivo en Tableau Public](https://public.tableau.com/views/BrechaSanitariaenEspaaMapadeCoberturayDesiertosRurales_17983133743190/RadiografadelSistemaSanitarioEspaolporProvincia?:language=es-ES&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

---

## Principales hallazgos (umbrales de 30 km a hospital y 15 km a centro de salud)
* **2.786 municipios** (un tercio de España) y **590.439 personas mayores de 65 años** quedan a más de 30 km de un Hospital General público o con concierto total.
* **56.280 mayores de 65 años** viven en situación de **doble aislamiento**, superando simultáneamente ambos umbrales.
* Aunque en volumen absoluto Andalucía, Castilla y León y Castilla-La Mancha concentran casi tres cuartas partes del doble aislamiento, la **vulnerabilidad relativa** se dispara en la España interior: **Castilla-La Mancha** y **Castilla y León** superan el 22 % de mayores lejos de un hospital y el 2 % en doble aislamiento, seguidas de **Extremadura** y **Aragón**.

---

## Contenido del repositorio

| Archivo | Descripción |
| :--- | :--- |
| `Radiografía del Sistema Sanitario Español - Datos Abiertos.pdf` | Informe completo del proyecto (objetivos, fuentes, metodología, hallazgos, limitaciones y conclusiones). |
| `readme-es.txt` | Documentación técnica completa, metadatos de fuentes originales, metodología reproducible y diccionario de 47 variables. |
| `Limpieza_datospoblacionR.R` | Script en R (`dplyr`, `tidyr`) para depurar y agrupar por edades los datos municipales de población del INE (2025). |
| `Calculo_distancias_sanitarias_Python.ipynb` | Cuaderno en Python (`geopandas`, `pandas`, `numpy`) para extraer centroides municipales y calcular distancias geodésicas (fórmula de Haversine). |
| `sanidad_espana_unificado.csv` | Catálogo unificado, depurado y geocodificado de hospitales y centros de Atención Primaria (13.872 registros). |
| `poblacion_municipios_2025.csv` | Población municipal de 2025 agrupada por tramos de edad (8.132 municipios). |
| `distancias_sanitarias_municipios.csv` | Distancias mínimas en línea recta a hospital general y centro de salud, y nivel de cobertura local (8.220 recintos). |

> **Nota sobre la cartografía:** `municipios_espana_completo.shp` no se aloja en este repositorio por superar el límite de tamaño de GitHub. Puede reconstruirse descargando las capas oficiales (Península/Baleares y Canarias, escala 1:25.000) desde el [Centro de Descargas del CNIG](https://centrodedescargas.cnig.es/CentroDescargas/limites-municipales-provinciales-autonomicos).

---

## Licencia y autoría
**Autora:** Ángela Zamora Espadas (Universidad Carlos III de Madrid).  
Los datos derivados, el código y la documentación de este repositorio se publican bajo licencia **Creative Commons Reconocimiento 4.0 Internacional (CC BY 4.0)**, respetando las condiciones de atribución de las fuentes públicas originales (Ministerio de Sanidad, INE e IGN–CNIG).
