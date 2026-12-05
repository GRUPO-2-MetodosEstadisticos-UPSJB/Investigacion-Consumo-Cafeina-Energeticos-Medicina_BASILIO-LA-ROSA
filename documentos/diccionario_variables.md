# Diccionario de Variables: Consumo de Cafeína y Energizantes en Estudiantes de Medicina

Este documento describe la estructura, definición operativa, tipo estadístico y codificación de las **20 variables** incluidas en la base de datos `datos/consumo_cafeina_medicina.csv` ($n = 400$).

## 1. Variables Sociodemográficas y Académicas

| Variable | Descripción Operativa | Tipo Estadístico | Escala / Valores Permitidos |
| :--- | :--- | :--- | :--- |
| **`ID`** | Código identificador único del estudiante encuestado. | Cualitativa nominal (ID) | Texto (`EST001` a `EST400`) |
| **`Edad`** | Edad biológica cumplida al momento de la encuesta. | Cuantitativa discreta | Años (`17` a `30`) |
| **`Sexo`** | Sexo biológico registrado. | Cualitativa nominal dicotómica | `F` (Femenino), `M` (Masculino) |
| **`Ciclo_Academico`** | Semestre académico cursado en la carrera de Medicina Humana. | Cuantitativa discreta / Ordinal | `1` a `14` |
| **`Turno_Estudio`** | Horario predominante de clases o rotaciones hospitalarias. | Cualitativa nominal | `Manana`, `Tarde`, `Noche`, `Rotativo` |
| **`Guardias_Semana`** | Número de amanecidas académicas o guardias clínicas por semana. | Cuantitativa discreta | `0` a `4` veces/semana |

## 2. Variables de Consumo de Cafeína y Energizantes

| Variable | Descripción Operativa | Tipo Estadístico | Escala / Valores Permitidos |
| :--- | :--- | :--- | :--- |
| **`Consume_Cafeina`** | Consumo habitual de al menos una fuente de cafeína en el último mes. | Cualitativa nominal dicotómica | `Si`, `No` |
| **`Bebida_Principal`** | Fuente primaria de cafeína reportada por el estudiante. | Cualitativa nominal | `Cafe_Pasado`, `Cafe_Instantaneo`, `Energizante`, `Te_Mate`, `Gaseosa_Cola`, `Ninguna` |
| **`Marca_Energizante`** | Marca comercial de bebida energizante consumida con mayor frecuencia. | Cualitativa nominal | `RedBull`, `Monster`, `Volt`, `Sporade_Energetico`, `Otro`, `No_Aplica` |
| **`Tazas_Cafe_Dia`** | Número promedio de tazas de café (estándar 240 ml) ingeridas al día. | Cuantitativa discreta | `0` a `8` tazas/día |
| **`Latas_Energizante_Semana`** | Número promedio de latas de bebida energizante consumidas por semana. | Cuantitativa discreta | `0` a `15` latas/semana |
| **`Cafeina_Total_mg_Dia`** | Ingesta diaria total estimada de cafeína proveniente de todas las fuentes. | Cuantitativa continua | Miligramos/día (`0.0` a `650.0` mg) |
| **`Motivo_Consumo`** | Razón principal declarada para el consumo de cafeína o energizantes. | Cualitativa nominal | `Estudiar_Examenes`, `Evitar_Sueno_Guardia`, `Habito_Gusto`, `Rendimiento_Fisico`, `No_Aplica` |

## 3. Variables de Sueño y Manifestaciones Clínicas

| Variable | Descripción Operativa | Tipo Estadístico | Escala / Valores Permitidos |
| :--- | :--- | :--- | :--- |
| **`Horas_Sueno_Promedio`** | Promedio de horas efectivas de sueño nocturno durante días de estudio. | Cuantitativa continua | Horas (`3.5` a `8.5` h) |
| **`Calidad_Sueno`** | Percepción subjetiva de la calidad del descanso nocturno. | Cualitativa ordinal | `Buena` ($\ge 7$ h), `Regular` ($5.5 - 6.9$ h), `Mala` ($< 5.5$ h) |
| **`Frecuencia_Cardiaca_Reposo`** | Frecuencia cardíaca medida tras 5 minutos de reposo. | Cuantitativa discreta | Latidos por minuto - lpm (`58` a `118`) |
| **`Presion_Sistolica`** | Presión arterial sistólica registrada en reposo. | Cuantitativa discreta | mmHg (`95` a `145`) |
| **`Palpitaciones`** | Percepción de latidos cardíacos rápidos o fuertes tras el consumo. | Cualitativa nominal dicotómica | `Si`, `No` |
| **`Ansiedad_Percibida`** | Nivel de sintomatología ansiosa o nerviosismo autorreportado. | Cualitativa ordinal | `Leve`, `Moderada`, `Severa` |
| **`Sintomas_Gastricos`** | Presencia de pirosis, epigastralgia o reflujo gastroesofágico frecuente. | Cualitativa nominal dicotómica | `Si`, `No` |
