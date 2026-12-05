# Bases de datos

Esta carpeta contiene la base de datos simulada utilizada para el análisis estadístico sobre el consumo de cafeína y bebidas energéticas en estudiantes de Medicina Humana.

## Archivo principal
- **`data_cafeina_energeticos_medicina.csv`**: Matriz de datos con **500 observaciones** (participantes `EST-001` a `EST-500`) y **68 variables** organizadas por bloques temáticos (`SD_`, `AN_`, `EV_`, `CA_`, `SX_`, `AC_`).
- **Formato y codificación:** CSV separado por comas, codificación UTF-8.

## Formatos compatibles en el proyecto
- Valores separados por comas (`.csv`)
- Microsoft Excel (`.xlsx`)
- IBM SPSS Statistics (`.sav`)

## Consideraciones metodológicas
Los registros de este archivo fueron generados mediante simulación estadística en **R** con semilla reproducible (`set.seed(2026)`). Las relaciones entre variables (como el impacto de la cafeína y bebidas energéticas sobre las horas de sueño y síntomas adversos) responden a parámetros epidemiológicos simulados con fines estrictamente académicos y demostrativos.
