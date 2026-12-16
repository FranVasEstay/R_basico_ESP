# Taller de Introducción a R y RStudio aplicado a Salud Pública

Repositorio oficial del taller práctico de R y RStudio enfocado en flujos de trabajo reproducibles, interoperabilidad entre softwares estadísticos, depuración epidemiológica, visualización de datos y apoyo crítico con inteligencia artificial.

* **Fechas:** Miércoles 16 y jueves 17 de diciembre
* **Horario:** 09:00 a 13:00 hrs (2 jornadas de 4 horas)
* **Base de referencia:** *The Epidemiologist R Handbook* (`linelist_raw`)

---

## Estructura del Repositorio (Protocolo IPO)

```text
R_basico_ESP/
├── taller_r_salud_publica.Rproj   # Archivo de proyecto RStudio (abrir desde aquí)
├── .gitignore                     # Protección de privacidad para datos de salud
├── README.md                      # Guía general e instrucciones de inicio rápido
├── data/                          # Bases de datos de práctica (Input)
│   └── poblacion_comunal_ref.csv  # Tabla auxiliar para cruces (left_join)
├── scripts/                       # Código reproducible numerado (Procesamiento y Análisis)
│   ├── 01_entorno_y_equivalencias.R
│   ├── 02_importacion_y_limpieza_epir.R
│   ├── 03_tablas_y_visualizacion_epir.R
│   └── 04_solucionario_completo.R
├── docs/                          # Material de apoyo y guías rápidas
└── outputs/                       # Tablas y gráficos exportados durante las sesiones (Output)
```

---

## Cómo descargar y abrir este proyecto en tu computador

### Opción 1: Descarga directa como ZIP (Recomendada si no tienes Git configurado)
1. Haz clic en el botón verde **`<> Code`** en la parte superior derecha de este repositorio.
2. Selecciona **`Download ZIP`** y guarda el archivo en una carpeta conocida (por ejemplo, `Documentos` o `Escritorio`).
3. **Descomprime** la carpeta completa.
4. Abre la carpeta descomprimida y haz doble clic en **`taller_r_salud_publica.Rproj`** para iniciar RStudio con el directorio de trabajo configurado automáticamente.

### Opción 2: Clonar desde RStudio usando Git
1. Copia la URL HTTPS de este repositorio.
2. Abre **RStudio** y ve a: `File` → `New Project...` → `Version Control` → `Git`.
3. Pega la URL en *Repository URL*, elige la carpeta de destino y haz clic en **`Create Project`**.

---

## Requisitos Previos y Paquetes

Para ejecutar los scripts del taller necesitarás tener instalados **R** (versión ≥ 4.2) y **RStudio Desktop**. En la consola de RStudio, ejecuta la siguiente instrucción para instalar las librerías necesarias:

```r
install.packages(c(
  "tidyverse",   # Manipulación y gráficos (dplyr, ggplot2, tidyr, readr, stringr)
  "janitor",     # Limpieza de nombres y tablas de frecuencia (tabyl)
  "rio",         # Importación y exportación universal (.xlsx, .dta, .sav, .csv)
  "haven",       # Lectura de etiquetas de Stata (.dta) y SPSS (.sav)
  "lubridate",   # Manejo estandarizado de fechas epidemiológicas
  "gtsummary",   # Tablas clínicas y epidemiológicas listas para publicar
  "flextable",   # Exportación de tablas a Word (.docx)
  "epirhandbook" # Acceso directo a las bases del manual Epi R Handbook
))
```

---

## Buenas Prácticas de Privacidad en Salud Pública
* Nunca subas bases de datos reales con información identificable de pacientes a repositorios públicos de GitHub.
* Mantén los datos originales intactos en la carpeta `data/` y guarda siempre los resultados procesados en `outputs/` mediante código reproducible.
