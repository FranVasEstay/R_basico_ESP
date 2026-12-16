# ==============================================================================
# TALLER DE INTRODUCCIÓN A R Y RSTUDIO APLICADO A SALUD PÚBLICA
# Script 04: Solucionario de Ejercicios Prácticos y Análisis Bivariado
# ==============================================================================

library(tidyverse)
library(janitor)
library(lubridate)

linelist_clean <- readRDS("data/linelist_clean.rds")

# EJERCICIO 1: Cálculo de letalidad hospitalaria por grupo de edad -------------
letalidad_edad <- linelist_clean |>
  filter(outcome %in% c("Fallecido", "Recuperado"), !is.na(grupo_edad)) |>
  group_by(grupo_edad) |>
  summarise(
    total_casos = n(),
    fallecidos = sum(outcome == "Fallecido"),
    letalidad_pct = round((fallecidos / total_casos) * 100, 1),
    .groups = "drop"
  )

print(letalidad_edad)

# EJERCICIO 2: Tasa de incidencia referencial por hospital --------------------
incidencia_hospital <- linelist_clean |>
  group_by(hospital, poblacion_referencia) |>
  summarise(casos = n(), .groups = "drop") |>
  mutate(tasa_100k = round((casos / poblacion_referencia) * 100000, 1)) |>
  arrange(desc(tasa_100k))

print(incidencia_hospital)

# EJERCICIO 3: Comparación de retraso diagnóstico (Prueba no paramétrica) ------
# Validación de código sugerido por asistente de IA
linelist_clean |>
  filter(!is.na(dias_retraso_hosp), dias_retraso_hosp >= 0, outcome %in% c("Fallecido", "Recuperado")) |>
  group_by(outcome) |>
  summarise(
    n = n(),
    mediana_dias = median(dias_retraso_hosp),
    ric_dias = IQR(dias_retraso_hosp)
  )

wilcox.test(
  dias_retraso_hosp ~ outcome,
  data = filter(linelist_clean, dias_retraso_hosp >= 0, outcome %in% c("Fallecido", "Recuperado"))
)
