library(dplyr)
library(stringr)
library(readxl)   
library(writexl)  


ruta_entregas <- "C:/Users/justb/Desktop/T.D/Ej/CorrigeDataCamp"

archivos_puntos <- list.files(path = ruta_entregas, 
                              pattern = "(?i)puntos.*\\.txt$", 
                              recursive = TRUE, 
                              full.names = TRUE)

nombres_ficheros_puntos <- basename(archivos_puntos)
table(nombres_ficheros_puntos)

archivos_cert <- list.files(path = ruta_entregas, 
                            pattern = "(?i)certificate.*\\.pdf$", 
                            recursive = TRUE, 
                            full.names = TRUE)

length(archivos_cert)



Apellidos <- sapply(archivos_puntos, function(ruta) {
  partes <- strsplit(ruta, "/")[[1]]
  carpeta_alumno <- partes[length(partes) - 1]
  apellidos <- strsplit(carpeta_alumno, ",")[[1]][1]
  return(apellidos)
})

Puntos_texto <- sapply(archivos_puntos, function(ruta) {
  readLines(ruta, warn = FALSE)[1]
})

names(Apellidos) <- NULL
names(Puntos_texto) <- NULL

NomFile <- basename(archivos_puntos)


puntos_num <- as.numeric(str_extract(Puntos_texto, "\\d+"))

evalua_df <- data.frame(
  apellidos = Apellidos,
  puntos = puntos_num,
  NomFile = NomFile,
  Puntos = Puntos_texto,
  stringsAsFactors = FALSE
)

evalua_df <- evalua_df %>% arrange(apellidos)
write_xlsx(evalua_df, "NotasRIntermedio.xlsx")

View(evalua_df)


alumnos_df <- read_excel("AlumnosTD25_26 (1).xlsx")


AlumnosNotas <- alumnos_df %>%
  left_join(evalua_df, by = c("Apellido(s)" = "apellidos"))

write_xlsx(AlumnosNotas, "AlumnosNotas.xlsx")