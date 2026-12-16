# ==============================================================================
# TALLER DE INTRODUCCIÓN A R Y RSTUDIO APLICADO A SALUD PÚBLICA
# Script 01: Entorno de Trabajo, Paquetes y Equivalencias (Excel / Stata / R)
# ==============================================================================

# 1. VERIFICACIÓN DE DIRECTORIO DE TRABAJO -------------------------------------
# Si abriste el proyecto desde 'taller_r_salud_publica.Rproj', esta ruta debe
# apuntar directamente a la carpeta raíz del taller (sin usar setwd()).
getwd()

# 2. INSTALACIÓN Y CARGA DE PAQUETES -------------------------------------------
# Ejecuta install.packages() solo UNA vez si aún no tienes los paquetes:
# install.packages(c("tidyverse", "janitor", "rio", "haven", "lubridate", "gtsummary", "flextable"))

library(tidyverse)  # Conjunto de paquetes para ciencia de datos (dplyr, ggplot2, etc.)
library(janitor)    # Limpieza de nombres y tablas de frecuencia rápidas
library(rio)        # Importación y exportación multiformato (.xlsx, .dta, .sav, .csv)
library(haven)      # Manejo de etiquetas desde Stata y SPSS
library(lubridate)  # Operaciones con fechas epidemiológicas

# 3. CONCEPTOS BÁSICOS: OBJETOS EN MEMORIA -------------------------------------
# A diferencia de Excel (una hoja visible) o Stata (una base activa a la vez),
# en R puedes tener múltiples objetos cargados simultáneamente.

# Vectores (equivalente a una columna o lista de valores)
casos_semanales <- c(12, 18, 25, 41, 33, 19)
comunas <- c("Cerrillos", "Maipú", "Estación Central", "Pudahuel", "Lo Prado", "Quinta Normal")

# Operaciones vectorizadas
mean(casos_semanales)
sum(casos_semanales)

# Data frame / Tibble (equivalente a una planilla o base de datos rectangular)
vigilancia_demo <- tibble(
  comuna = comunas,
  casos = casos_semanales,
  poblacion = c(88956, 578605, 206792, 253139, 104403, 136368)
)

# Inspección rápida
glimpse(vigilancia_demo)

# 4. EL OPERADOR TUBERÍA (|> o %>%) --------------------------------------------
# Se lee como "Y LUEGO...". Permite encadenar pasos de izquierda a derecha.
resumen_tasas <- vigilancia_demo |>
  mutate(tasa_100k = round((casos / poblacion) * 100000, 2)) |>
  filter(casos >= 20) |>
  arrange(desc(tasa_100k))

print(resumen_tasas)
