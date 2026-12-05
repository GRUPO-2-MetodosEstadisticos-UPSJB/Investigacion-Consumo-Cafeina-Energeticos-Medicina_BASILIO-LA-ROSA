# Carpeta de Datos (`datos/`)

Esta carpeta contiene los conjuntos de datos utilizados para el análisis estadístico del estudio sobre consumo de cafeína y bebidas energizantes en estudiantes de Medicina Humana.

## Archivos incluidos
* **`consumo_cafeina_medicina.csv`**: Base de datos limpia en formato CSV (delimitado por comas) con 20 variables demográficas, hábitos de consumo, sueño y parámetros clínicos.

## Criterios de Cálculo (Estandarización)
Para estimar la variable `Cafeina_Total_mg_Dia`, se tomaron como referencia las siguientes concentraciones estándar:
* **Café pasado (1 taza / 240 ml):** ~95 mg de cafeína.
* **Café instantáneo (1 taza / 240 ml):** ~65 mg de cafeína.
* **Bebidas energizantes (1 lata / 250–355 ml):** ~80 mg a 115 mg según la marca (`RedBull`, `Monster`, `Volt`).
* **Té / Mate (1 taza):** ~45 mg de cafeína.
* **Gaseosa de cola (1 vaso / 250 ml):** ~35 mg de cafeína.

## Notas Técnicas
* **Codificación:** UTF-8 sin caracteres especiales ni tildes en los encabezados para facilitar su lectura directa en **RStudio**, **Python** o **SPSS**.
* **Valores faltantes:** No aplica (`No_Aplica` se emplea explícitamente para no consumidores).
