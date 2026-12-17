
# ESTO ES EL INICIO DE LA CLASE 1
2+2 # suma clase 1
"hola" # Dato character
is.numeric("hola")# Dato logico

2 +2 # suma 
50 *100 #multiplicación
100/10 # división
4500 - 200 # resta
"1" + "1" 
# COMPARACIONES
1 == 1
1 == 2
40 != 30 # 40 no es igual a 30
40 != 40 # 40 no es igual a 40

40 != 30 # 40 no es igual a 30
40 != 40 # 40 no es igual a 40

edades <- c(25, 27, 30, 45, 37, 28, 46, 54)
!select(edades>30)

31 > 18
40 < 80
40 >= 40 #40 es mayor o igual a 40
50 >= 40
7 <= 5

5 > 3 & 5 < 10 # 5 es mayor que 3 y menor que 10
!(5 > 3) # lo contrario de "5 es mayor que 3"
5 > 10 | 5 == 5 # 5 es mayor que 10 o es igual a 5
  
# ASIGNACIONES Y OBJETOS
frodo <- "Señor de los Anillos"
print(frodo)
frodo <- "Anillos"
print(frodo)
pelicula <- "Señor de los Anillos"
pelicula
pelicula_1<-"Harry Potter"
pelicual_2<-"Los juegos del hambre"
año <- 1996
año +10 
edad <- 2027-año
edad
edad_v2 <- año*10
edad_v2

# EJERCICIO 1

# VECTORES
edades <- c(25, 27, 30, 45, 37, 28, 46, 54)
sexo <- c("M","H","H","M","M","H","H","M")

1:10 # números de 1 al 10
1990:2010 # años del 1990 al 201
"a":"d" # Esto va a dar ERROR

c(1, 2, 3, 4, 5, 6, 7, 8) + 100
c(3, 3, 4, 5, 4, 3) > 3
c("sí", "no", "sí", "sí") == "no"

# REVISAR EDADES
edades > 30
edades[3]
edades[1:3]

filtro_edades <- edades > 30
edades[filtro_edades]
c(1, 2, 3, 4, "cinco")
c(1,2,3,4,5)
c("uno","dos","tres","cuatro","cinco")
c(1.5,1,5)
c(1, "a", TRUE) # todo pasa a ser texto

# FUNCIONES
mean(c(10, 20, 39))
mean(edades)
mean(sexo)
años <- c(1992, 1997, 1986, 1980, 1999, 2010, 1993, 1976)
edades <- 2027 - años
edades
mean(edades) # promedio
min(edades) # mínimo
max(edades) # máximo
median(edades) # mediana
sum(edades) # suma
length(edades)
class(edades)
typeof(edades) # error común en algunas funciones es el typeof
is.numeric(edades)
is.character(edades)
is.logical(edades)

# CONVERTIR
numeros <- c("1", "2", "3", "4")
numeros_2 <- as.numeric(numeros) # convertir a números
numeros_2
sexo 
sexo_2 <- as.numeric(sexo)
sexo_2
sexo_2 <- as.factor(sexo)
sexo_2
?levels() # Con ? podemos consultar una función

promedio <- mean(edades)
datos <- c(20,40,67,37,12)
promedio_2 <- mean(datos)
paste("Entre las", length(datos), "edades analizadas,",
      "el promedio fue de", promedio_2,
      "y la edad máxima fue de", max(datos), "años.")

# Redondear números
round(promedio, digits = 3)
round(mean(edades), digits = 3)
