numero <- 10
ifelse(numero > 4, 
       yes = "alto", 
       no = "bajo") # Solo dos condiciones

peso <- c(50,71,80,30,55,63,100,150,45,33)
Donante<-ifelse(peso >=50,
       yes ="Donante",
       no ="No donante")
id <- c(1:10) # Aquí cree una secuencia de números enteros desde el 1 al 10
id

library(dplyr)
base_donacion <- bind_cols(id,peso,Donante)
colnames(base_donacion)[1]<-"ID"
colnames(base_donacion)[2]<-"PESO"
colnames(base_donacion)[3]<-"DONANTE" #Aquí estoy asignando un nombre a la columna
colnames(base_donacion)[3] # Aquí estoy preguntando el nombre de la columna
base_donacion


x <- 10        # dbl por defecto
y <- 10L       # int explícito
z <- 10.75     # dbl

typeof(x)      # "double"
typeof(y)      # "integer"

# Convertir dbl -> int (ojo: trunca decimales, no redondea)
as.integer(z)          # 10
as.integer(round(z))   # 11

numero <- 2

if (numero >= 6) {
  estado <- "Aprobado"
} else if (numero == 4) {
  estado <- "Examen"
} else {
  estado <- "Reprobado"
} # Esto es para más de una condición

#case_when() # Versi{on de dplyr}
datos <- tibble(
  estudiante = c("Ana", "Luis", "Sofía", "Tomás"),
  nota = c(6.3, 4.8, 3.2, NA)
)
datos_aprobacion <- datos |>
  mutate(
    estado = case_when(
      is.na(nota) ~ "Sin nota",
      nota >= 6.0 ~ "Aprobado",
      nota >= 4.0 ~ "Examen",
      .default = "Reprobado"
    )
  )
datos_aprobacion

# Operador de inclusión %in%

colores <- c("rojo", "verde", "azul", "rosado", "amarillo", 
             "morado", "naranjo", "gris", "lavanda", "celeste")
lindos <- c("morado", "rosado")

colores %in% lindos

opinion <- ifelse(colores %in% lindos,  yes = "lindos", no = "feos")
opinion

# tabla
table(opinion)

# texto con resultados
paste("Hay", sum(opinion == "feos"), "colores feos,",
      "y", sum(opinion == "lindos"), "colores lindos")

library(ggplot2)
df_opinion <- as.data.frame(opinion) #Aquí convierto un vector en un objeto data.frame o "Base de datos"

ggplot(df_opinion, aes(x = opinion, fill = opinion)) +
  geom_bar() +
  geom_text(stat = "count", aes(label = after_stat(count)), vjust = -0.5) +
  scale_fill_viridis_d(option = "mako") +
  labs(title = "Clasificación de colores", x = "Categoría", y = "Cantidad de colores") +
  theme_minimal() +
  theme(legend.position = "none")
