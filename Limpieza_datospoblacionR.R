head(poblacionINE_gruposedad)
library(dplyr)
library(tidyr)

poblacion_edad <- poblacionINE_gruposedad %>%
  # 1. Filtrar solo el último año, totales de sexo/nacionalidad y nivel municipal
  filter(
    Periodo == 2025,
    Sexo == "Total",
    Nacionalidad == "Total",
    Municipios != "",
    !is.na(Municipios)
  ) %>%
  # 2. Quitar los puntos de miles y convertir la población a número
  mutate(
    Total = as.numeric(gsub("\\.", "", Total))
  ) %>%
  # 3. Separar el código INE de 5 dígitos del nombre del municipio (ej. "28079 Madrid")
  separate(Municipios, into = c("Cod_Municipio", "Municipio"), sep = " ", extra = "merge") %>%
  # 4. Eliminar columnas que ya no aportan nada
  select(Provincias, Cod_Municipio, Municipio, Edad, Total)


#Agrupamos por grupos de edad más sencillos
poblacion_limpia <- poblacion_edad %>%
  # 1. Agrupar los tramos en 4 bloques + el total
  mutate(
    Grupo_Edad = case_when(
      Edad == "Todas las edades" ~ "Pob_Total",
      Edad %in% c("De 0 a 4 años", "De 5 a 9 años", "De 10 a 14 años") ~ "Pob_0_14",
      Edad %in% c("De 15 a 19 años", "De 20 a 24 años", "De 25 a 29 años",
                  "De 30 a 34 años", "De 35 a 39 años", "De 40 a 44 años",
                  "De 45 a 49 años", "De 50 a 54 años", "De 55 a 59 años",
                  "De 60 a 64 años") ~ "Pob_15_64",
      Edad %in% c("De 65 a 69 años", "De 70 a 74 años", "De 75 a 79 años") ~ "Pob_65_79",
      Edad %in% c("De 80 a 84 años", "De 85 a 89 años", "De 90 a 94 años",
                  "De 95 a 99 años", "100 y más años") ~ "Pob_80_mas"
    )
  ) %>%
  # 2. Sumar la población por municipio y nuevo grupo
  group_by(Provincias, Cod_Municipio, Municipio, Grupo_Edad) %>%
  summarise(Poblacion = sum(Total, na.rm = TRUE), .groups = "drop") %>%
  # 3. Pasar los grupos de edad a columnas (1 fila = 1 municipio)
  pivot_wider(names_from = Grupo_Edad, values_from = Poblacion, values_fill = 0) %>%
  # 4. Calcular métricas clave de vulnerabilidad
  mutate(
    Pob_65_mas = Pob_65_79 + Pob_80_mas,
    Pct_Mayores_65 = round((Pob_65_mas / Pob_Total) * 100, 2),
    Pct_Mayores_80 = round((Pob_80_mas / Pob_Total) * 100, 2)
  )

# Exportar listo para Tableau
write.csv(poblacion_limpia, "poblacion_municipios_2025.csv", row.names = FALSE, fileEncoding = "UTF-8")