# Analisis final del curso: Bash vs PowerShell 7
## Tres tareas del curso y que modelo conviene

1. **Analizar archivos de log grandes (semana 3 y 10):**
   conviene **Bash**, porque lee texto plano linea por linea con `cut`, `sort` y `uniq`sin gastar memoria creando objetos por cada linea.

2. **Consultar servicios y el registro de Windows (semana 15):**
   conviene **PowerShell**, porque los servicios y el registro (`HKCU:`) tienen propiedades y tipos propios que se filtran directo sin cortar texto.

3. **Agrupar archivos por extension y sacar totales (Semana 12): **
   conviene **PowerShell**, porque `Group-Object` y `Measure-Object` agrupan y exportan directo a CSV sin escribir scripts largos en `awk`.

## Las cuatro preguntas fijas sobre todo el curso

- **cantidad de lineas:** Bash suele ser mas corto para texto plano (20 a 30 lineas); PowerShell lleva un poco mas de lineas al declarar parametros y bloques `try/catch`.
- **Mas simple en PowerShell:** Filtrar por propiedades con nombre (`$_.Status`, `$_.Length`), manejar CSV con `import-Csv` y navegar el registro con `Get-ChildItem`.
- **Mas simple en Bash:** BUscar archivos con `find`, encadenar filtros de texto con tuberias y manejar permisos POSIX con `chmod`.
- **Mantenimiento a tres anos:** Para scripts grandes con parametros y validaciones elegiria **PowerShell**; para tareas rapidas en servidores Linux elegiria **Bash**.

## cierre personal

Para un trabajo real me llevaria la capacidad de usar cada herramienta donde mejor rinde: **Bash** para automatizar servidores Linux y procesar texto rapido, y **PowerShell** para administrar Windows y trabajar con datos estructurados.

