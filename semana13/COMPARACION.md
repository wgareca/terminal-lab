# comparacion: Bash vs PowerShell 7 (Monitor de procesos)

## 1. cuantas lineas tiene cada version?
- `monitor-procesos.sh` (Bash): 68 lineas.
- `monitor-procesos.ps1` (PowerShell 7): 36 lineas.

## 2. Que resulto mas simple en PowerShell y por que?
convertir la memoria a megabytes con una propiedad calculada (`@{Name="MemoriaMB"; Expression={[math]::Round($_.WorKingSet / 1MB, 1)}}`), agrupar instancias por nombre con `Group-Object`y exportar los objetos limpios a csv con Èxport-Csv`sin contar columnas de texto.
 
## 3. Que resulsulto mas simple en Bash y porque?
Enviar senales especificas como `SIGTERM` (`kill -15`) antes de `SIGKILL` (`kill -9`) y verificar el estado delproceso con `kill -0`, porque `Stop-Process` en PowerShell no expone esa distincion de senales POSIX.

## 4. si hubiera que mantener este script durante tres anos, cual se elegiria
Elegiria **PowerShell** si el monitor debe alimentar planillas o reportes recurrentes en CSV/JSON con datos tipados; elegiria **Bash** para diagnosticos interactivos rapidos en servidores Linux donde importa el control fino de senales POSIX.

