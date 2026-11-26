# Comparacion: Bash vs PowerShell 7 (Gestor de tareas)

## 1. Cuantas lineas tiene cada version?
- Version en Bash (`../semana07/gestor-tareas.sh` y `../semana07/lib/*.sh`): 72 lineas.
- Version en PowerShell (`gestor-tareas.ps1` y `lib/Tareas.psm1`): 94 lineas.

## 2. Que resulto mas simple en PowerShell y por que?
leer y guardar el CSV con `Import-Csv` y `Export-Csv`, porque cada fila ya es un objeto con propiedades (`$t.Id`, `$t.Estado`) y no tuve que separar comas a mano con `IFS=',' read`.

## 3. Que resulto mas simple en Bash y por que?
Cargar los archivos auxiliares con `source lib/*.sh` y contar lineas con `wc -l`, porque son comandos muy cortos y directos.

## 4. si hubiera que mantener este script durante tres anos, cual se elegiria
Elegiria **PowerShell**, porque tiene `param()`, tipos declarados y `try/catch`, lo que hace mas facil agregar campos nuevos sin romper el CSV.
