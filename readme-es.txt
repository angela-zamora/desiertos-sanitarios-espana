------------------
INFORMACIÓN GENERAL
-------------------
1. Título del proyecto
Radiografía del Sistema Sanitario Español: cobertura asistencial y detección de desiertos sanitarios a escala municipal

2. Contacto 

        Nombre: Ángela Zamora
        Filiación: Universidad Carlos III Madrid
        Correo electrónico: angelazamoraespadas@gmail.com / 100524369@alumnos.uc3m.es

3. Descripción del proyecto
Este proyecto reutiliza y combina datos abiertos oficiales de infraestructuras sanitarias, demografía municipal y cartografía administrativa para analizar la distribución territorial del sistema sanitario español y detectar «desiertos sanitarios» (municipios con población envejecida alejados de hospitales públicos y centros de salud). El análisis combina dos dimensiones clave: la comparación territorial entre provincias, comunidades autónomas y municipios, y el cruce de indicadores demográficos (envejecimiento) con indicadores de oferta y accesibilidad sanitaria. Está orientado a responsables de planificación sanitaria, administraciones públicas locales/autonómicas, periodistas de datos y ciudadanía interesada en la equidad territorial del acceso a la salud.

4. Descripción de los conjuntos de datos originales utilizados
	
Conjunto de datos 1 
	Título: Catálogo Nacional de Hospitales
	Portal de descarga: Ministerio de Sanidad - Gobierno de España
	Fecha de descarga: 2026-11-03
	Descripción: Catálogo elaborado a partir del Registro General de Centros, Servicios y Establecimientos Sanitarios (REGCESS) y el Sistema de Información de Atención Especializada 	(SIAE). Recoge todos los centros con internamiento autorizados con más de 10 camas instaladas. Proporciona datos estructurales y funcionales como la clase de centro, dependencia 	funcional, camas instaladas, acreditación docente y concierto con el SNS.
	Cobertura territorial: Nacional (Comunidades Autónomas, ciudades autónomas de Ceuta y Melilla, y hospitales militares del Ministerio de Defensa).
	Cobertura temporal: Datos consolidados de centros activos a 31 de diciembre de 2024.
	Frecuencia de actualización: Anual
	Formato: CSV
	Licencia: Condiciones de reutilización del Ministerio de Sanidad (Equivalente a CC-BY 4.0)
	URL: https://www.sanidad.gob.es/estadEstudios/sistInfSanit/centrosServicios/centrosAPUrgExtraH_cnh/Hospitales/home.htm
	Observaciones: El dataset carece de coordenadas geográficas (latitud/longitud) y de código INE municipal, por lo que su integración espacial depende de la limpieza de la variable 	«Municipio». Contiene 164 filas completamente vacías, columnas no relevantes (teléfonos y observaciones), inconsistencias de puntuación en el campo «Concierto», excesiva 	desagregación administrativa en «Dependencia Funcional» y una anomalía en el registro de Melilla (figura con 0 hospitales tras el cruce pese a contar con hospital público 	operativo).
	Nota de actualización (diciembre de 2026): tras una reestructuración del portal web del Ministerio de Sanidad, se ha actualizado la URL de acceso a la página activa del catálogo. 	Asimismo, aunque en la fecha de depósito de este documento ya se ha publicado el Catálogo Nacional de Hospitales de 2025, el estudio emplea la edición consolidada de 2024 por ser 	la última disponible en el momento de la descarga (2026-11-03).

Conjunto de datos 2
	Título: Catálogo de Centros de Atención Primaria del SNS
	Portal de descarga: Ministerio de Sanidad
	Fecha de descarga: 2026-11-07
	Descripción: Relación detallada de las infraestructuras de Atención Primaria, diferenciando entre «Centros de Salud» (donde operan los Equipos de Atención Primaria) y «Consultorios 	Locales». Incluye la dependencia de gestión, modalidad (pública/privada), acreditación docente y organización territorial (Áreas y Zonas Básicas de Salud).
	Cobertura territorial: Nacional (Comunidades Autónomas, Provincias, Áreas y Zonas Básicas de Salud).
	Cobertura temporal: Datos consolidados a 31 de diciembre de 2025.
	Frecuencia de actualización: Anual
	Formato: XLSX
	Licencia: Condiciones de reutilización del Ministerio de Sanidad (Equivalente a CC-BY 4.0).
	URL: https://www.sanidad.gob.es/estadEstudios/sistInfSanit/centrosServicios/centrosAPUrgExtraH_cnh/AtencionPrimaria/home.htm
	Observaciones: El libro XLSX incluye varias pestañas, siendo únicamente relevante la hoja «catálogo-2026». Carece de coordenadas y clave INE municipal, requiere homogeneizar su 	esquema de columnas con el catálogo hospitalario y presenta centros con gestión privada bajo cobertura pública universal (concesiones o cooperativas). Además, existen diferencias 	autonómicas al clasificar centros rurales (por ejemplo, en Galicia casi toda la red figura como Centro de Salud sin detallar horarios reales de apertura ni plantilla).
	Nota de actualización (diciembre de 2026): se ha actualizado la URL de acceso tras la reestructuración del portal web del Ministerio de Sanidad.

Conjunto de datos 3
	Título: Población por municipio y grupos de edad (2025) 
	Portal de descarga: Instituto Nacional de Estadística (INE)
	Fecha de descarga: 2026-11-07
	Descripción: Población residente por municipio español (8.132 municipios) desagregada por grupos de edad, procesada en RStudio para obtener grandes tramos (0-14, 15-64, 65-79 y 80 	o más años), población total y porcentaje de mayores de 65 años.
	Cobertura territorial: España (municipal, 8.132 municipios)
	Cobertura temporal: 2025
	Frecuencia de actualización: Anual
	Formato: CSV (poblacion_municipios_2025.csv; 11 campos físicos, 8.132 filas)
	Licencia: Aviso legal del INE (reutilización libre citando la fuente; equivalente a CC BY 4.0)
	URL: https://www.ine.es/jaxiT3/Tabla.htm?t=68535
	Observaciones: Contiene código INE de municipio (Cod_Municipio) y nombre oficial. Se verificó la coherencia con los 8.220 polígonos del CNIG (los 88 registros adicionales de la 	cartografía corresponden a territorios/unidades administrativas no municipales sin población censada).

Conjunto de datos 4
	Título: Límites y Unidades Administrativas Actuales (Límites municipales, provinciales y autonómicos)
	Portal de descarga: Centro de Descargas del CNIG — Instituto Geográfico Nacional (IGN)
	Fecha de descarga: 2026-11-27
	Descripción: Cartografía oficial de recintos municipales, provinciales y autonómicos de España a escala 1:25.000, con geometrías poligonales (Polygon/MultiPolygon) y códigos 	territoriales normalizados (NATCODE, CODNUT2, CODNUT3 y NAMEUNIT).	
	Cobertura territorial: España (Península, Baleares, Canarias, Ceuta y Melilla; 8.220 recintos)
	Cobertura temporal: Actualizado a 26/11/2026
	Frecuencia de actualización: Continua
	Formato: SHAPEFILE (.shp, 158,83 MB en descarga original; fichero integrado municipios_espana_completo.shp con 5 campos físicos y 8.220 filas)	
	Licencia: CC BY 4.0 (IGN-CNIG)
	URL: https://centrodedescargas.cnig.es/CentroDescargas/limites-municipales-provinciales-autonomicos
	Observaciones: Escala 1:25.000 de alta precisión. La descarga oficial del CNIG distribuye por separado las capas de Península/Baleares y de Canarias, por lo que ambas se fusionaron 	previamente en un único Shapefile nacional (municipios_espana_completo.shp). Incluye 88 recintos no municipales (facerías, condominios e islotes) sin población censada.

5. Notas

Las distancias a hospitales públicos y centros de salud se calculan en línea recta (fórmula geodésica de Haversine) desde el centroide geométrico de cada municipio hasta el centro sanitario más cercano; no representan tiempos reales de desplazamiento por carretera ni consideran la orografía. Por este motivo, municipios de gran extensión con hospital propio pueden mostrar distancias superiores a 0 km desde su centroide. En el detector de desiertos se consideran únicamente Hospitales Generales con «Cobertura Pública Total» o «Concierto total», y en Atención Primaria se distinguen explícitamente los Centros de Salud de los Consultorios Locales. Durante el cruce se detectó la omisión hospitalaria de Melilla (0 hospitales registrados) y 2 centros de Atención Primaria sin provincia asignada (NULL), excluidos de la tabla provincial del Dashboard 1.

6. Fecha de depósito de los ficheros
2026-12-28

7. Fecha de creación de los ficheros
2026-11-03 a 2026-12-28

8. Idioma
	Español


--------------------------
AUTORÍA
--------------------------
1. Autora
        Nombre: Ángela
        Apellidos: Zamora Espadas
        Filiación: Universidad Carlos III de Madrid
        Correo electrónico: 100524369@alumnos.uc3m.es
	ORCID: N/A

--------------------------
METODOLOGÍA
--------------------------
1. Metodología (empleada para la recogida, limpieza, curación y generación de los datos/visualizaciones)

1) Recogida y evaluación de fuentes: descarga de los catálogos oficiales de hospitales (CNH) y de centros de Atención Primaria (hoja «catálogo-2026»), la población municipal de 2025 (INE) y la cartografía de límites administrativos del CNIG (escala 1:25.000, formato Shapefile).

2) Preparación de direcciones y geocodificación (Microsoft Excel y Google Sheets con Apps Script): dado que los catálogos sanitarios carecían de latitud y longitud, se eliminaron columnas irrelevantes (teléfonos y observaciones) y se construyó un campo de dirección postal completa concatenando vía, código postal, municipio y país mediante fórmulas en hoja de cálculo. A continuación, se desarrolló una función personalizada en Google Apps Script utilizando el servicio Maps.newGeocoder() (con pausas de 1 segundo por petición para evitar bloqueos de cuota) para obtener las coordenadas de cada centro, corrigiendo posteriormente las direcciones con símbolos extraños que devolvieron error.

3) Limpieza, reclasificación y unificación sanitaria (OpenRefine):
- En el Catálogo Nacional de Hospitales se eliminaron 164 filas completamente vacías, se depuraron incoherencias tipográficas en el campo «Concierto» (eliminando puntos finales y unificándolo en «Sin concierto», «Concierto total», «Concierto parcial» y «Cobertura Pública Total») y se reagrupó «Dependencia Funcional» en una nueva variable operativa («Titularidad»: Público, Privado, Mutuas y ONG) orientada al acceso real del ciudadano.
- En Atención Primaria se reordenaron las columnas para igualar su estructura a la del catálogo hospitalario y se homogeneizó su clasificación bajo cobertura pública universal: aunque existen centros con gestión privada mediante concesiones o cooperativas (p. ej., en Cataluña o Comunidad Valenciana), todos operan con cobertura pública total y gratuita para la población de su zona básica de salud.
- Ambos directorios se unificaron en sanidad_espana_unificado.csv (15 campos físicos y 13.872 registros).

4) Limpieza y agregación demográfica (R / RStudio): debido al volumen del archivo original del INE, se empleó el script Limpieza_datospoblacionR.R (paquetes dplyr y tidyr) para filtrar el año 2025 y los totales de sexo y nacionalidad, eliminar puntos de miles, separar el código INE de 5 dígitos (Cod_Municipio) del nombre municipal, agrupar los tramos quinquenales en cuatro bloques más el total, pivotar la tabla a una fila por municipio y calcular Pob_65_mas, Pct_Mayores_65 y Pct_Mayores_80, generando poblacion_municipios_2025.csv (11 campos físicos y 8.132 municipios).

5) Unificación cartográfica y cálculo espacial de distancias (Python en Google Colab): tras fusionar las capas oficiales del CNIG de Península/Baleares y Canarias en municipios_espana_completo.shp (8.220 recintos), mediante el cuaderno Calculo_distancias_sanitarias_Python.ipynb (geopandas, pandas y numpy) se extrajo el centroide geométrico de cada polígono  y se dividió el campo Coordenadas de sanidad_espana_unificado.csv en latitud y longitud. Para reflejar el acceso asistencial generalista real, se filtraron únicamente los Hospitales Generales con «Cobertura Pública Total» o «Concierto total» y, en Atención Primaria, los «Centros de Salud». Mediante la fórmula geodésica de Haversine (R = 6.371 km) se calculó la distancia mínima en km y el centro más cercano para cada municipio, y se clasificó la cobertura local cruzando los códigos NATCODE presentes en ambos ficheros, generando distancias_sanitarias_municipios.csv (7 campos físicos y 8.220 filas).

6) Integración, verificación y visualización (Tableau Public): relación de las cuatro tablas mediante NATCODE y código INE, comprobación de la diferencia entre los 8.220 polígonos del CNIG y los 8.132 municipios del INE (88 recintos no municipales sin población censada), creación de campos calculados (envejecimiento agregado, camas por 1.000 hab., geometrías de buffers y doble aislamiento) y publicación de tres dashboards interactivos.

2. Software/s utilizados en cada fase del proyecto

Software 1
	Nombre: Microsoft Excel
	Descripción de los usos del software: Inspección inicial de ficheros, eliminación de columnas irrelevantes y construcción de direcciones postales completas en el catálogo de 	Atención Primaria.

Software 2
	Nombre: Google Sheets y Google Apps Script
	Descripción de los usos del software: Generación de direcciones completas en hospitales y geocodificación automatizada de centros sanitarios (latitud y longitud) mediante función 	personalizada con Maps.newGeocoder().

Software 3
	Nombre: OpenRefine
	Descripción de los usos del software: Eliminación de registros vacíos (164 filas), normalización de textos y puntuación, reclasificación de «Dependencia Funcional» en 	«Titularidad», unificación de categorías de «Concierto» y alineación de esquemas para fusionar hospitales y Atención Primaria.

Software 4
	Nombre: R / RStudio (paquetes dplyr y tidyr)
	Descripción de los usos del software: Filtrado a 2025, limpieza numérica, separación de códigos INE, agregación por tramos de edad, pivotado y generación de poblacion_municipios_	2025.csv mediante Limpieza_datospoblacionR.R.

Software 5
	Nombre: Google Colab (Python: geopandas, pandas, numpy)
	Descripción de los usos del software: Extracción de centroides municipales (EPSG:3857 a EPSG:4326), filtrado de Hospitales Generales públicos/concertados y Centros de Salud, 	cálculo vectorizado de distancias geodésicas mediante la fórmula de Haversine y generación de distancias_sanitarias_municipios.csv.

Software 6
	Nombre: Tableau Public
	Descripción de los usos del software: Integración relacional de las cuatro fuentes, cálculo de indicadores sanitarios y demográficos, diseño de los tres dashboards interactivos con 	mapas de buffers y publicación abierta del proyecto.

--------------------------
PALABRAS CLAVE Y MATERIAS
--------------------------
1. Palabras clave 
Sistema sanitario español; Atención Primaria; Hospitales; Desiertos sanitarios; Accesibilidad geográfica; Envejecimiento demográfico; Datos abiertos; España.

--------------------------
INFORMACIÓN GEOGRÁFICA
--------------------------
1. Cobertura geográfica
España (conjunto del territorio nacional: 17 comunidades autónomas, 2 ciudades autónomas —Ceuta y Melilla—, 52 provincias y totalidad de los municipios españoles con datos demográficos y cartográficos disponibles).

--------------------------
INFORMACIÓN TEMPORAL
--------------------------
1. Cobertura temporal
Periodo de referencia 2024–2026 (última versión oficial disponible de cada fuente en el momento de la descarga):
- Catálogo Nacional de Hospitales: consolidado a 31 de diciembre de 2024.
- Catálogo de Centros de Atención Primaria: consolidado a 31 de diciembre de 2025.
- Población por municipio y grupos de edad (INE): 2025.
- Límites y Unidades Administrativas (IGN/CNIG): actualizado a noviembre de 2026.

Nota de consistencia temporal: el proyecto plantea un análisis transversal orientado a retratar la situación estructural actual del acceso sanitario, y no una evolución temporal. Dado que las infraestructuras hospitalarias, la red de Atención Primaria, los límites administrativos y los patrones demográficos de envejecimiento varían muy lentamente de un año a otro, el desfase de un año entre el catálogo hospitalario (2024) y los datos de población y Atención Primaria (2025) no altera de forma significativa los resultados ni las conclusiones del análisis.

--------------------------
FICHEROS
--------------------------
1. Recursos (Relación de todos los recursos -informe, dashboard/story y, en su caso, datasets generados- que se incluyen en la entrega, estructura breve descripción de su contenido, indicar formato, idioma, etc.) 

- Dashboard interactivo en Tableau Public (enlace público, español):
  https://public.tableau.com/views/BrechaSanitariaenEspaaMapadeCoberturayDesiertosRurales_17983133743190/RadiografadelSistemaSanitarioEspaolporProvincia?:language=es-ES&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link
  Construido sobre cuatro tablas relacionadas (municipios_espana_completo.shp, poblacion_municipios_2025.csv, sanidad_espana_unificado.csv y distancias_sanitarias_municipios.csv) y articulado en tres vistas conectadas: (1) Radiografía del Sistema Sanitario Español por Provincia, (2) Detalle provincial con mapa de buffers y directorio de hospitales, y (3) Detector de desiertos sanitarios.
- Repositorio reproducible en GitHub (enlace público): https://github.com/angela-zamora/desiertos-sanitarios-espana
  Aloja los scripts de procesamiento, los conjuntos de datos tabulares depurados y este documento README.
- Informe del proyecto (PDF, español, 3 páginas de contenido): Radiografía del Sistema Sanitario Español - Datos Abiertos.pdf. Contiene pregunta de investigación, público destinatario, evaluación de fuentes y licencias, metodología de integración, hallazgos cuantitativos, limitaciones y conclusiones.
- Documento README (TXT, español): readme-es.txt. Recoge metadatos, fuentes originales, metodología reproducible, licencias y diccionario de variables.
- Código reproducible (alojado en GitHub):
  * Limpieza_datospoblacionR.R (R): depuración, filtrado a 2025 y agregación demográfica del INE.
  * Calculo_distancias_sanitarias_Python.ipynb (Python / Google Colab): extracción de centroides y cálculo geodésico de distancias sanitarias (fórmula de Haversine).
- Datasets procesados (CSV, UTF-8, alojados en GitHub):
  * sanidad_espana_unificado.csv (13.872 filas): hospitales y centros de Atención Primaria depurados y geocodificados.
  * poblacion_municipios_2025.csv (8.132 filas): población municipal de 2025 agrupada por tramos de edad.
  * distancias_sanitarias_municipios.csv (8.220 filas): distancias mínimas en línea recta a hospital general y centro de salud, y nivel de cobertura local.
  * Nota cartográfica: municipios_espana_completo.shp no se aloja en GitHub por superar el límite de tamaño de la plataforma; puede reconstruirse descargando las capas oficiales (Península/Baleares y Canarias) desde el enlace del CNIG indicado en la sección 4.

--------------------------
DERECHOS DE USO Y PRIVACIDAD
--------------------------
1. Licencias de uso 
Los datos derivados, el código, la documentación y las visualizaciones generadas en este proyecto se publican bajo licencia Creative Commons Reconocimiento 4.0 Internacional (CC BY 4.0), respetando las condiciones de reutilización y atribución de las fuentes públicas originales (Ministerio de Sanidad, INE e IGN/CNIG).

2. Privacidad (anonimización, etc.)
No aplica anonimización adicional: todos los conjuntos de datos utilizados son datos abiertos públicos agregados a nivel territorial (municipio/provincia) o directorios oficiales de centros sanitarios públicos y privados, sin datos de carácter personal.

--------------------------
OTROS
--------------------------
1. Diccionario datos

=== Tabla 1: municipios_espana_completo.shp (5 campos físicos + 1 calculado en Tableau; 8.220 filas) ===

Variable 1
	Nombre: Natcode
	Tipo de dato: Texto
	Descripción: Código territorial oficial del IGN/CNIG que identifica de forma unívoca cada recinto municipal español; clave principal de enlace entre tablas.

Variable 2
	Nombre: Nameunit
	Tipo de dato: Texto
	Descripción: Denominación oficial del municipio o unidad administrativa según la cartografía del CNIG.

Variable 3
	Nombre: Codnut2
	Tipo de dato: Texto
	Descripción: Código europeo NUTS 2 correspondiente a la Comunidad o Ciudad Autónoma.

Variable 4
	Nombre: Codnut3
	Tipo de dato: Texto
	Descripción: Código europeo NUTS 3 correspondiente a la provincia o isla.

Variable 5
	Nombre: Geometría
	Tipo de dato: Espacial (Polygon / MultiPolygon)
	Descripción: Geometría poligonal oficial de cada término municipal a escala 1:25.000.

Variable 6
	Nombre: Comunidad autónoma
	Tipo de dato: Texto (campo calculado en Tableau)
	Descripción: Nombre normalizado de la Comunidad o Ciudad Autónoma derivado de Codnut2 para permitir el filtrado territorial sin pérdida de municipios sin centros sanitarios.

=== Tabla 2: poblacion_municipios_2025.csv (11 campos físicos + 1 calculado en Tableau; 8.132 filas) ===

Variable 7
	Nombre: Provincias
	Tipo de dato: Texto
	Descripción: Código numérico y denominación oficial de la provincia según el INE (p. ej., «01 Araba/Álava»).

Variable 8
	Nombre: Cod Municipio
	Tipo de dato: Numérico entero
	Descripción: Código oficial municipal del INE (5 dígitos).

Variable 9
	Nombre: Municipio
	Tipo de dato: Texto
	Descripción: Nombre oficial del municipio según el INE.

Variable 10
	Nombre: Pob 0 14
	Tipo de dato: Numérico entero
	Descripción: Población residente de entre 0 y 14 años en el municipio (2025).

Variable 11
	Nombre: Pob 15 64
	Tipo de dato: Numérico entero
	Descripción: Población residente de entre 15 y 64 años en el municipio (2025).

Variable 12
	Nombre: Pob 65 79
	Tipo de dato: Numérico entero
	Descripción: Población residente de entre 65 y 79 años en el municipio (2025).

Variable 13
	Nombre: Pob 80 mas
	Tipo de dato: Numérico entero
	Descripción: Población residente de 80 o más años en el municipio (2025).

Variable 14
	Nombre: Pob Total
	Tipo de dato: Numérico entero
	Descripción: Población total residente en el municipio (2025).

Variable 15
	Nombre: Pob 65 mas
	Tipo de dato: Numérico entero
	Descripción: Población total de 65 o más años en el municipio (suma de Pob 65 79 y Pob 80 mas).

Variable 16
	Nombre: Pct Mayores 65
	Tipo de dato: Texto
	Descripción: Porcentaje precalculado de población mayor de 65 años en el fichero de origen (en Tableau se recalcula de forma agregada para evitar promedios de porcentajes).

Variable 17
	Nombre: Pct Mayores 80
	Tipo de dato: Texto
	Descripción: Porcentaje precalculado de población de 80 o más años en el fichero de origen.

Variable 18
	Nombre: Provincia
	Tipo de dato: Texto (campo calculado en Tableau)
	Descripción: Nombre limpio de la provincia extraído del campo Provincias (eliminando el prefijo numérico del INE) para mostrarlo en filtros, títulos y etiquetas.

=== Tabla 3: sanidad_espana_unificado.csv (15 campos físicos + 6 calculados en Tableau; 13.872 filas) ===

Variable 19
	Nombre: Nivel Asistencial
	Tipo de dato: Texto
	Descripción: Nivel de atención al que pertenece el centro sanitario (Hospital o Atención Primaria).

Variable 20
	Nombre: Codigo CCN
	Tipo de dato: Numérico entero
	Descripción: Código Normalizado de Centros del Ministerio de Sanidad que identifica de forma única cada establecimiento sanitario.

Variable 21
	Nombre: Nombre
	Tipo de dato: Texto
	Descripción: Denominación oficial del hospital o centro de Atención Primaria.

Variable 22
	Nombre: Ccaa
	Tipo de dato: Texto
	Descripción: Comunidad o Ciudad Autónoma donde se ubica el centro sanitario.

Variable 23
	Nombre: Provincia sanidad
	Tipo de dato: Texto (rol geográfico: provincia)
	Descripción: Provincia de ubicación del centro sanitario según los catálogos del Ministerio de Sanidad.

Variable 24
	Nombre: Municipio
	Tipo de dato: Texto
	Descripción: Municipio donde se localiza el centro sanitario.

Variable 25
	Nombre: Direccion
	Tipo de dato: Texto
	Descripción: Dirección postal del centro sanitario.

Variable 26
	Nombre: CP
	Tipo de dato: Numérico entero
	Descripción: Código postal del centro sanitario.

Variable 27
	Nombre: Num Camas
	Tipo de dato: Numérico entero
	Descripción: Número total de camas hospitalarias instaladas (aplica a hospitales).

Variable 28
	Nombre: Tipo Centro
	Tipo de dato: Texto
	Descripción: Tipología funcional o asistencial original del centro según el catálogo oficial.

Variable 29
	Nombre: Titularidad
	Tipo de dato: Texto
	Descripción: Categoría operativa derivada de Dependencia Funcional: Público, Privado, Mutuas u ONG.

Variable 30
	Nombre: Concierto
	Tipo de dato: Texto
	Descripción: Régimen de vinculación o cobertura con el Sistema Nacional de Salud (Cobertura Pública Total, Concierto total, Concierto parcial o Sin concierto).

Variable 31
	Nombre: Docente
	Tipo de dato: Texto
	Descripción: Indicador de si el hospital cuenta con acreditación docente (SÍ/NO).

Variable 32
	Nombre: Coordenadas
	Tipo de dato: Texto
	Descripción: Par de coordenadas geográficas (latitud y longitud) del centro sanitario en formato texto.

Variable 33
	Nombre: NATCODE
	Tipo de dato: Texto
	Descripción: Código territorial oficial del municipio en el que se ubica el centro, empleado como clave de enlace con la cartografía y la población.

Variable 34
	Nombre: Buffer hospital
	Tipo de dato: Espacial (campo calculado en Tableau)
	Descripción: Área circular de cobertura (BUFFER) generada alrededor de cada hospital público según el parámetro interactivo «Radio cobertura (km)».

Variable 35
	Nombre: Punto hospital
	Tipo de dato: Espacial (campo calculado en Tableau)
	Descripción: Geometría puntual (MAKEPOINT) de cada hospital para su representación sobre el mapa provincial.

Variable 36
	Nombre: Punto AP
	Tipo de dato: Espacial (campo calculado en Tableau)
	Descripción: Geometría puntual (MAKEPOINT) de cada centro de Atención Primaria filtrada según el selector del usuario.

Variable 37
	Nombre: Tipo AP
	Tipo de dato: Texto (campo calculado en Tableau)
	Descripción: Clasificación homogénea de los centros de Atención Primaria en dos categorías: Centro de Salud o Consultorio Local.

Variable 38
	Nombre: Latitud
	Tipo de dato: Numérico decimal con rol geográfico (campo calculado en Tableau)
	Descripción: Coordenada de latitud extraída del campo Coordenadas.

Variable 39
	Nombre: Longitud
	Tipo de dato: Numérico decimal con rol geográfico (campo calculado en Tableau)
	Descripción: Coordenada de longitud extraída del campo Coordenadas.

=== Tabla 4: distancias_sanitarias_municipios.csv (7 campos físicos + 1 calculado en Tableau; 8.220 filas) ===

Variable 40
	Nombre: NATCODE
	Tipo de dato: Texto
	Descripción: Código territorial oficial del municipio que enlaza las distancias calculadas con municipios_espana_completo.shp.

Variable 41
	Nombre: Municipio shp
	Tipo de dato: Texto
	Descripción: Denominación del municipio procedente de la capa cartográfica del CNIG.

Variable 42
	Nombre: Distancia hosp publico km
	Tipo de dato: Numérico decimal
	Descripción: Distancia geodésica en línea recta (km, fórmula de Haversine) desde el centroide municipal hasta el Hospital General con cobertura pública total o concierto total más 	cercano.

Variable 43
	Nombre: Hospital publico cercano
	Tipo de dato: Texto
	Descripción: Denominación del Hospital General público o con concierto total situado a menor distancia del centroide municipal.

Variable 44
	Nombre: Distancia cs km
	Tipo de dato: Numérico decimal
	Descripción: Distancia en línea recta (km) desde el centroide municipal hasta el centro de salud más cercano.

Variable 45
	Nombre: Centro salud cercano
	Tipo de dato: Texto
	Descripción: Denominación del centro de salud más próximo al centroide del municipio.

Variable 46
	Nombre: Nivel cobertura local
	Tipo de dato: Texto
	Descripción: Categoría de dotación sanitaria dentro del propio municipio (Con Hospital público, Solo Centro de Salud, Solo Consultorio Local o Sin centro sanitario).

Variable 47
	Nombre: En doble aislamiento
	Tipo de dato: Booleano (campo calculado en Tableau)
	Descripción: Indicador lógico (Verdadero/Falso) que identifica si un municipio supera simultáneamente los umbrales dinámicos de distancia al hospital y al centro de salud.




