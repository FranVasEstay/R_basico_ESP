# ==============================================================================
# TALLER DE INTRODUCCIÓN A R Y RSTUDIO APLICADO A SALUD PÚBLICA
# Script 02: Importación, Interoperabilidad y Depuración Epidemiológica
# Base de datos: linelist_raw (The Epidemiologist R Handbook)
# ==============================================================================

library(tidyverse)
library(janitor)
library(rio)
library(haven)
library(lubridate)

# 1. OBTENCIÓN E IMPORTACIÓN DE LA BASE DE DATOS -------------------------------
# Opción A: Descargar directamente desde el repositorio oficial de Epi R Handbook
# si aún no está guardada en la carpeta data/
url_epir <- "https://github.com/appliedepi/epirhandbook_eng/raw/master/data/case_linelists/linelist_raw.xlsx"

if (!file.exists("data/linelist_raw.xlsx")) {
  download.file(url_epir, destfile = "data/linelist_raw.xlsx", mode = "wb")
}

# Importar desde Excel usando rio::import()
linelist_raw <- import("data/linelist_raw.xlsx")

# Inspección inicial de la estructura y variables
glimpse(linelist_raw)
dim(linelist_raw)

# 2. DEMOSTRACIÓN DE INTEROPERABILIDAD (STATA / SPSS / EXCEL / RDS) ------------
# Exportamos una copia en formatos Stata (.dta) y SPSS (.sav) para probar lectura
export(linelist_raw, "data/linelist_ejemplo.dta")
export(linelist_raw, "data/linelist_ejemplo.sav")

# Lectura desde Stata y SPSS manteniendo compatibilidad de etiquetas
base_stata <- read_dta("data/linelist_ejemplo.dta")
base_spss  <- read_sav("data/linelist_ejemplo.sav")

# 3. DEPURACIÓN Y ESTANDARIZACIÓN EPIDEMIOLÓGICA -------------------------------
# Cargamos tabla auxiliar de población por hospital de referencia
pob_hospital <- import("data/poblacion_comunal_ref.csv")

linelist_clean <- linelist_raw |>
  # 3.1 Normalizar nombres de columnas (minúsculas y guiones bajos)
  clean_names() |>
  
  # 3.2 Eliminar filas o columnas completamente vacías y registros duplicados
  remove_empty(which = c("rows", "cols")) |>
  distinct() |>
  
  # 3.3 Estandarizar fechas (conversión desde texto/Excel a formato Date)
  mutate(
    date_onset = ymd(date_onset),
    date_hospitalisation = ymd(date_hospitalisation),
    date_outcome = ymd(date_outcome),
    # Calcular días de retraso entre inicio de síntomas y hospitalización
    dias_retraso_hosp = as.numeric(date_hospitalisation - date_onset),
    # Calcular semana epidemiológica (lunes como inicio de semana)
    semana_epi = floor_date(date_onset, unit = "week", week_start = 1)
  ) |>
  
  # 3.4 Limpiar variables categóricas y valores perdidos
  mutate(
    age = as.numeric(age),
    gender = case_when(
      gender %in% c("m", "M", "Male") ~ "Masculino",
      gender %in% c("f", "F", "Female") ~ "Femenino",
      TRUE ~ NA_character_
    ),
    outcome = case_when(
      outcome == "Death" ~ "Fallecido",
      outcome == "Recover" ~ "Recuperado",
      TRUE ~ "Sin información"
    ),
    # 3.5 Crear grupos etarios clínicos con case_when()
    grupo_edad = case_when(
      age < 5              ~ "0-4 años",
      age >= 5 & age < 18  ~ "5-17 años",
      age >= 18 & age < 60 ~ "18-59 años",
      age >= 60            ~ "60 y más años",
      TRUE                 ~ NA_character_
    ),
    # Ordenar niveles del factor para tablas y gráficos
    grupo_edad = factor(
      grupo_edad,
      levels = c("0-4 años", "5-17 años", "18-59 años", "60 y más años")
    )
  ) |>
  
  # 3.6 Cruce relacional con tabla auxiliar (equivalente a merge m:1 en Stata)
  left_join(pob_hospital, by = "hospital")

# Verificar resultados de la limpieza
glimpse(linelist_clean)

# 4. CHECKPOINT: EXPORTAR BASE LIMPIA PARA EL DÍA 2 ----------------------------
# Guardamos en .rds (conserva tipos de variables y factores de R) y .xlsx
saveRDS(linelist_clean, "data/linelist_clean.rds")
export(linelist_clean, "outputs/linelist_clean.xlsx")
