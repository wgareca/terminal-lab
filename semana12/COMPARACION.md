# Comparacion: Bash vs PowerShell 7 (organizador de archivos)

## 1. cuantas lineas tiene cada version?
- `organizar-archivos.sh` (Bash): 21 lineas.
- `organizar-archivos.ps1` (PowerShell 7): 56 lineas.

## 2. que resulto mas simple en PowerShell y porque?
agrupar los archivos por extension con `Group-Object -Property Extension`, sumar tamanos con `Measure-Object -Property Length -Sum` y exportar directo a CSV con `Export-Csv`, ademas de contar con `-WhatIF` nativo para simular cambios sin escribir nada.

## 3. que resulto mas simple en Bash y por que?
Mover grupos de archivos por comodines (`mv *.sh scripts/`) y asignar permisos POSIX con `chmod 755`en lineas muy cortas, porque Bash trabaja directo sobre el sistema de archivos de linux.

## 4. si hubiera que mantener este script durante tres anos, cual se elegiria
Elegiria **PowerShell** si el script debe correr tanto en windows como en linux o si se agregaran reportes estructurados en CSV/JSON; elegiria **Bash** si solo se ejecutara en servidores linux por su brevedad.
