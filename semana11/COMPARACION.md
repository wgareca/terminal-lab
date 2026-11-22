# Comparacion: Bash vs PowerShell 7 (consultas)

## 1. Cuantas lineas tiene cada version?
- `consultas.ps1`(PowerShell 7): 54 lineas para las seis consultas.
- En Bash se necesitarian seis tuberias distintas con `find`, `awk`y `sort`

## 2. Que resulto mas simple en PowerShell y porque?
Agrupar y sumar dentro de cada grupo (`Group-Object`+ `$_.Group | Measure-Object Length -Sum`) y crear columnas calculadas con `@{Name=...; Expression=...}`sin escribir programas complejos en `awk`.

## 3. Que resulto mas simple en Bash y por que?
Buscar archivos por nombre y tamano en una sola linea con `find /var/log -name "*.log" -size +1k`, porque `find`combina filtros en menos texto que encadenar cmdlets. 

## 4. si hubiera que mantener este script durante tres anos, cual se eligiria
Elegiria **PowerShell** si las consultas van a crecer o cambiar de formato porque las propiedades nombradas (`Length`, `Extension`, `LastWriteTime`) hacen el codigo legible; elegiria **Bash** si solo se ejecutan busquedas rapidas en servidores Linux minimos sin PowerShell instalado.
