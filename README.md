# Proyecto B · Vida útil remanente de motores turbofán

Proyecto de Data Science de la Universidad Tecnológica de San Juan del Río. Estima la vida útil en vuelos, valida el pronóstico por motor y utiliza la incertidumbre para programar ocho semanas de mantenimiento en PuLP.

**English summary.** Predicts how many flights a turbofan engine has left and turns the uncertainty of that prediction into an eight-week maintenance schedule. Tested on 648 flights from nine simulated engines (N-CMAPSS DS02), always predicting engines left out of training. The error drops from 21.9 to 7.7 flights against the baseline.

## Resultados

| Pronóstico fuera de muestra | Línea base | Modelo |
| --- | ---: | ---: |
| RMSE (vuelos) | 21.89 | **7.69** |
| Puntuación NASA (menor es mejor) | 7.74 | **0.87** |
| Cobertura del intervalo nominal de 90 % | | 89.4 % |

![Vida útil real, predicción e intervalo para los nueve motores](docs/prediccion_rul.png)

| Programa de taller (2 lugares por semana, 5 vuelos por semana) | Costo esperado (USD) | Fallas esperadas |
| --- | ---: | ---: |
| **Óptimo con intervalo** | **705,340** | 0.14 |
| Heurística por vida útil restante | 1,173,262 | 0.10 |
| Óptimo que ignora la incertidumbre | 5,324,797 | 2.60 |

Considerar la incertidumbre baja el costo esperado 40 % frente a la heurística, a cambio de un poco más de fallas esperadas (0.14 contra 0.10).

**Alcance.** Son solo nueve motores simulados, y los costos son supuestos del ejercicio. El intervalo es menos confiable al inicio de la vida del motor: en vuelos sanos su cobertura baja a 69 %.

## Archivos

| Archivo | Contenido |
| --- | --- |
| [proyecto.ipynb](entrega_B/proyecto.ipynb) | Auditoría de datos, modelos, intervalos, optimización y prueba en vivo. Incluye los resultados de la ejecución verificada. |
| [consulta.sql](entrega_B/consulta.sql) | Agregación por motor y vuelo en BigQuery. |
| [informe.pdf](entrega_B/informe.pdf) | Informe técnico de seis páginas. |
| [presentacion.pdf](entrega_B/presentacion.pdf) | Trece diapositivas para la exposición. |
| [requirements.txt](requirements.txt) | Dependencias para la ejecución local. |

## Datos

El cuaderno utiliza el kit docente `kit_B_turbofan`, basado en N-CMAPSS DS02. Conserva la estructura original del kit, incluidos `cargar_datos.py`, los CSV y los nueve Parquet por frecuencia. La carpeta se ignora en Git. La fuente del conjunto se documenta en el artículo de [Arias Chao et al. (2021)](https://doi.org/10.3390/data6010005).

## Ejecución en Colab

1. Abre el [cuaderno del repositorio en Colab](https://colab.research.google.com/github/IrvanBola/turbofan-proyecto-b/blob/main/entrega_B/proyecto.ipynb) y autoriza GitHub con tu cuenta si se solicita. También puedes usar **Archivo → Subir cuaderno** con `entrega_B/proyecto.ipynb`.
2. Coloca el kit en **Mi unidad** o usa la carpeta del curso si tu cuenta tiene acceso. El cuaderno busca el kit al iniciar.
3. Elige **Entorno de ejecución → Ejecutar todas** y autoriza Drive si aparece el diálogo.
4. Para ensayar la exposición, modifica `CAPACIDAD_TALLER` en la celda **Prueba en vivo**. Ejecutar esa celda basta para comparar el calendario con el escenario de referencia.

## Ejecución local

Usa Python 3.11 o posterior y selecciona como kernel el entorno donde instales las dependencias.

```sh
python -m venv .venv
```

Activa el entorno con `.venv\Scripts\Activate.ps1` en PowerShell o con `source .venv/bin/activate` en macOS o Linux. Luego instala las dependencias.

```sh
python -m pip install -r requirements.txt
```

Coloca `kit_B_turbofan` en la raíz del repositorio o define `KIT_B_RUTA` con la ruta del kit. Abre el cuaderno en el editor con el kernel de `.venv`. También puedes ejecutar todas sus celdas desde la raíz y guardar una copia ejecutada en `entrega_B/proyecto.ejecutado.ipynb`.

```sh
jupyter execute entrega_B/proyecto.ipynb --timeout=600 --output=proyecto.ejecutado
```

## BigQuery

La consulta apunta a la tabla verificada en el proyecto de prácticas. Para usar otro proyecto, configura `PROYECTO_BIGQUERY` en el cuaderno o `TURBOFAN_B_BIGQUERY_PROJECT` en el entorno y cambia el proyecto en `consulta.sql`. La fase local compara los mismos agregados entre pandas y DuckDB. Las credenciales de Google se gestionan fuera del repositorio.
