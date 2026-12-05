# ==============================================================================
# SCRIPT DE ANÁLISIS ESTADÍSTICO: CONSUMO DE CAFEÍNA EN ESTUDIANTES DE MEDICINA
# ==============================================================================

# 1. Carga de datos
datos <- read.csv("consumo_cafeina_medicina.csv", stringsAsFactors = TRUE)

# 2. Tabla 1: Estadística Descriptiva de Variables Cuantitativas
vars_cuanti <- datos[, c("Edad", "Guardias_Semana", "Tazas_Cafe_Dia", 
                         "Latas_Energizante_Semana", "Cafeina_Total_mg_Dia", 
                         "Horas_Sueno_Promedio", "Frecuencia_Cardiaca_Reposo", 
                         "Presion_Sistolica")]

tabla_descriptiva <- data.frame(
  Variable = names(vars_cuanti),
  Media = round(sapply(vars_cuanti, mean, na.rm = TRUE), 2),
  DE = round(sapply(vars_cuanti, sd, na.rm = TRUE), 2),
  Mediana = round(sapply(vars_cuanti, median, na.rm = TRUE), 2),
  RIC = round(sapply(vars_cuanti, IQR, na.rm = TRUE), 2),
  Min = round(sapply(vars_cuanti, min, na.rm = TRUE), 2),
  Max = round(sapply(vars_cuanti, max, na.rm = TRUE), 2),
  p_Shapiro = round(sapply(vars_cuanti, function(x) shapiro.test(x)$p.value), 4)
)

# 3. Tabla 2: Consumo de Cafeína (mg/día) según Calidad del Sueño
tabla_sueno <- aggregate(
  cbind(Cafeina_Total_mg_Dia, Horas_Sueno_Promedio, Frecuencia_Cardiaca_Reposo) ~ Calidad_Sueno, 
  data = datos, 
  FUN = function(x) round(mean(x, na.rm = TRUE), 2)
)

# 4. Tabla 3: Prueba de Asociación Chi-Cuadrado (Consumo de Cafeína vs Palpitaciones)
tabla_contingencia <- table(datos$Consume_Cafeina, datos$Palpitaciones)
prueba_chi2 <- chisq.test(tabla_contingencia)

tabla_asociacion <- as.data.frame.matrix(tabla_contingencia)
tabla_asociacion$Consume_Cafeina <- rownames(tabla_asociacion)
tabla_asociacion$Chi2_Estadistico <- round(prueba_chi2$statistic, 4)
tabla_asociacion$Valor_p <- round(prueba_chi2$p.value, 4)

# 5. Exportar tablas en formato CSV para la carpeta resultados/tablas
write.csv(tabla_descriptiva, "tabla1_estadistica_descriptiva.csv", row.names = FALSE)
write.csv(tabla_sueno, "tabla2_consumo_por_calidad_sueno.csv", row.names = FALSE)
write.csv(tabla_asociacion, "tabla3_asociacion_palpitaciones_chi2.csv", row.names = FALSE)
