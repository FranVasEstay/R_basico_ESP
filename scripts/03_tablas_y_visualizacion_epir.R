# ==============================================================================
# TALLER DE INTRODUCCIÓN A R Y RSTUDIO APLICADO A SALUD PÚBLICA
# Script 03: Tablas Descriptivas (janitor / gtsummary) y Gráficos (ggplot2)
# ==============================================================================

library(tidyverse)
library(janitor)
library(gtsummary)
library(flextable)
library(lubridate)

# 1. CARGAR CHECKPOINT DEL DÍA 1 -----------------------------------------------
linelist_clean <- readRDS("data/linelist_clean.rds")

# 2. TABLAS DE FRECUENCIA RÁPIDAS CON JANITOR::TABYL() -------------------------
# Tabla univariada por grupo etario
linelist_clean |>
  tabyl(grupo_edad) |>
  adorn_pct_formatting(digits = 1)

# Tabla cruzada: Desenlace clínico según sexo (con porcentajes por fila)
tabla_cruzada <- linelist_clean |>
  filter(!is.na(gender)) |>
  tabyl(gender, outcome) |>
  adorn_totals(where = c("row", "col")) |>
  adorn_percentages(denominator = "row") |>
  adorn_pct_formatting(digits = 1) |>
  adorn_ns(position = "front")

print(tabla_cruzada)

# 3. TABLA 1 CLÍNICO-EPIDEMIOLÓGICA CON GTSUMMARY ------------------------------
tabla_1 <- linelist_clean |>
  select(age, grupo_edad, gender, fever, cough, hospital, outcome) |>
  tbl_summary(
    by = outcome,
    label = list(
      age ~ "Edad (años)",
      grupo_edad ~ "Grupo etario",
      gender ~ "Sexo",
      fever ~ "Fiebre",
      cough ~ "Tos",
      hospital ~ "Hospital de atención"
    ),
    statistic = list(
      all_continuous() ~ "{median} ({p25} - {p75})",
      all_categorical() ~ "{n} ({p}%)"
    ),
    missing_text = "Dato faltante"
  ) |>
  add_overall() |>
  add_p() |>
  bold_labels()

# Visualizar en el panel Viewer de RStudio
tabla_1

# Exportar Tabla 1 a Microsoft Word (.docx)
tabla_1 |>
  as_flex_table() |>
  save_as_docx(path = "outputs/Tabla1_Caracterizacion_Clinica.docx")

# 4. VISUALIZACIÓN EPIDEMIOLÓGICA CON GGPLOT2 ----------------------------------
# 4.1 Curva Epidémica por Semana Epidemiológica
curva_epi <- linelist_clean |>
  filter(!is.na(semana_epi), !is.na(gender)) |>
  ggplot(aes(x = semana_epi, fill = gender)) +
  geom_bar(color = "white", linewidth = 0.2) +
  scale_fill_manual(
    values = c("Femenino" = "#0072B2", "Masculino" = "#D55E00"),
    name = "Sexo"
  ) +
  scale_x_date(date_breaks = "1 month", date_labels = "%b %Y") +
  labs(
    title = "Curva Epidémica de Casos Notificados por Semana Epidemiológica",
    subtitle = "Distribución según sexo biológico (Base linelist_raw - Epi R Handbook)",
    x = "Semana epidemiológica de inicio de síntomas",
    y = "Número de casos",
    caption = "Fuente: Elaboración propia en R (ggplot2) con datos de The Epidemiologist R Handbook."
  ) +
  theme_minimal(base_size = 12) +
  theme(
    legend.position = "top",
    axis.text.x = element_text(angle = 45, hjust = 1),
    plot.title = element_text(face = "bold")
  )

print(curva_epi)

# Exportar gráfico en alta resolución (300 dpi)
ggsave(
  filename = "outputs/Fig1_Curva_Epidemica.png",
  plot = curva_epi,
  width = 9,
  height = 5,
  dpi = 300
)

# 4.2 Distribución de Edad según Desenlace Clínico (Boxplot + Jitter)
boxplot_edad <- linelist_clean |>
  filter(!is.na(age), outcome != "Sin información") |>
  ggplot(aes(x = outcome, y = age, fill = outcome)) +
  geom_boxplot(alpha = 0.7, outlier.shape = NA) +
  geom_jitter(width = 0.15, alpha = 0.15, size = 1) +
  scale_fill_manual(values = c("Fallecido" = "#CC79A7", "Recuperado" = "#009E73")) +
  labs(
    title = "Distribución de Edad según Desenlace Clínico",
    x = "Desenlace clínico",
    y = "Edad (años)"
  ) +
  theme_minimal(base_size = 12) +
  theme(legend.position = "none", plot.title = element_text(face = "bold"))

print(boxplot_edad)

ggsave(
  filename = "outputs/Fig2_Boxplot_Edad_Desenlace.png",
  plot = boxplot_edad,
  width = 7,
  height = 5,
  dpi = 300
)
