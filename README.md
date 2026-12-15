# Taller de Introducción a R y RStudio aplicado a Salud Pública

Repositorio oficial del taller práctico de R y RStudio enfocado en flujos de trabajo reproducibles, interoperabilidad entre softwares estadísticos, depuración epidemiológica, visualización de datos y apoyo crítico con inteligencia artificial.

* **Fechas:** Miércoles 16 y jueves 17 de diciembre
* **Horario:** 09:00 a 13:00 hrs (2 jornadas de 4 horas)

---

## Estructura del Repositorio

```text
R_basico_ESP/
├── taller_r_salud_publica.Rproj   # Archivo de proyecto RStudio
├── README.md                      # Guía general e instrucciones de inicio rápido
├── data/                          # Bases de datos de práctica
├── scripts/                       # Scripts guiados de clase y solucionario
│   ├── taller_r_epir_script_clase.R
│   └── taller_r_epir_solucionario.R
├── docs/                          # Material de apoyo
└── outputs/                       # Tablas y gráficos exportados durante las sesiones
```

---

## Cómo descargar y abrir este proyecto en tu computador

### Opción 1: Descarga directa como ZIP (Recomendada si no tienes Git configurado)
1. Haz clic en el botón verde **`<> Code`** en la parte superior derecha de este repositorio.
2. Selecciona **`Download ZIP`** y guarda el archivo en una carpeta conocida (por ejemplo, `Documentos` o `Escritorio`).
3. **Descomprime** la carpeta completa.
4. Abre la carpeta descomprimida y haz doble clic en **`taller_r_salud_publica.Rproj`** para iniciar RStudio con el directorio de trabajo configurado automáticamente.

### Opción 2: Clonar desde RStudio usando Git
1. Copia la URL HTTPS de este repositorio (`https://github.com/USUARIO/taller-r-salud-publica.git`).
2. Abre **RStudio** y ve a: `File` → `New Project...` → `Version Control` → `Git`.
3. Pega la URL en *Repository URL*, elige la carpeta de destino y haz clic en **`Create Project`**.

---

## Requisitos Previos y Paquetes

Para ejecutar los scripts del taller necesitarás tener instalados **R** (versión $\ge 4.2$) y **RStudio Desktop**. En la consola de RStudio, ejecuta la siguiente instrucción para instalar las librerías necesarias:

```r
install.packages(c("tidyverse", "janitor", "rio", "haven", "lubridate", "gtsummary"))
```

---

## Programa Resumido

### Día 1 (16 de diciembre · 09:00 – 13:00 hrs)
1. **Entorno RStudio y Reproducibilidad:** Proyectos (`.Rproj`), rutas relativas y estructura de carpetas con GitHub.
2. **Paquetes y Equivalencias:** Traducción conceptual entre Excel, Stata, SPSS y R (`tidyverse`).
3. **Importación e Interoperabilidad:** Lectura y exportación de archivos `.xlsx`, `.dta`, `.sav` y `.csv` (`rio`, `haven`).
4. **Depuración Epidemiológica:** Limpieza de nombres (`janitor`), estandarización de fechas (`lubridate`), recodificación (`case_when`) y unión de tablas (`left_join`) usando la base `linelist_raw` de *The Epidemiologist R Handbook*.

### Día 2 (17 de diciembre · 09:00 – 13:00 hrs)
5. **Tablas Descriptivas y Epidemiológicas:** Frecuencias cruzadas (`tabyl`) y tablas clínicas estratificadas (`gtsummary`).
6. **Visualización en Salud Pública:** Curvas epidémicas y diagramas de caja (`ggplot2`), personalización y exportación (`ggsave`).
7. **Uso Crítico de IA:** Depuración de errores y traducción de sintaxis resguardando la privacidad de datos de salud.
8. **Mapa de Funciones Avanzadas:** Panorama de modelamiento estadístico, análisis espacial (`sf`) y reportes dinámicos (`Quarto`).

---
## Recursos para aprender R:
* **The Epidemiologist R Handbook:** [The Epidemiologist R Handbook (Versión en Español)](https://www.epirhandbook.com/es/index.es.html)
* **Blog de Visualización y análisis de datos:** [Blog de Bastián Olea Herrera](https://bastianolea.rbind.io)
* **"Torpedos" de R:** [Cheatsheets: Quick reference guides for our tools](https://opensource.posit.co/resources/cheatsheets/)
* **Visualización de datos en R:** [The R Graph Gallery](https://r-graph-gallery.com)

## Dónde encontrar ayuda: 
* **Documentación de librerías:**[RDocumentation](https://www.rdocumentation.org)
* **Stackoverflow:**[Foro Stackoverflow para consultas a expertos](https://stackoverflow.com/collectives/r-language)
* **Reddit:**[Subreddit de R](https://www.reddit.com/r/rstats/)

## Buenas Prácticas de Privacidad en Salud Pública
* Nunca subas bases de datos reales con información identificable de pacientes a repositorios públicos de GitHub.
* Mantén los datos originales intactos en la carpeta `data/` y guarda siempre los resultados procesados en `outputs/` mediante código reproducible.
