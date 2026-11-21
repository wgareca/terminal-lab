# consultas.ps1 - Seis consultas encadenadas sobre sistema y registros
# Uso: pwsh ./consultas.ps1

# Consulta 1: Filtrar archivos .log mayores a 1KB
# Bash: find /var/log -name "*.log" -size +1k
function Get-LogsGrandes {
    Write-Output "=== 1. LOGS MAYORES A 1KB ==="
    Get-ChildItem -Path /var/log -Recurse -File -ErrorAction SilentlyContinue |
        Where-Object { $_.Extension -eq ".log" -and $_.Length -gt 1KB } |
        Select-Object -First 5 Name, Length
}

# Consulta 2: Top 5 archivos mas grandes de /var/log en KB (propiedad calculada)
# Bash: find /var/log -type f -exec du -k {} + | sort -nr | head -n 5
function Get-TopArchivosKB {
    Write-Output "=== 2. TOP 5 ARCHIVOS EN KB ==="
    Get-ChildItem -Path /var/log -Recurse -File -ErrorAction SilentlyContinue |
        sort-Object -Property Length -Descending |
        select-Object -First 5 Name, @{Name="KB"; Expression={[math]::Round($_.Length / 1KB, 2)}}
}

# Consulta 3: Espacio ocupado por extension en el repo (agrupar y sumar por grupo)
# Bash: sin equivalente directo en una pasada (requiere awk con array asociativo)
function Get-EspacioPorExtension {
    Write-Output "=== 3. ESPACIO POR EXTENSION ==="
    Get-ChildItem -Path .. -Recurse -File | 
        Group-Object -Property Extension |
        Select-Object Name, Count, @{Name="KB"; Expression={[math]::Round(($_.Group | Measure-Object Length -Sum).Sum / 1KB, 2)}} |
        Sort-Object -Property KB -Descending |
        Select-Object -First 5
}

# Consulta 4: Script .sh o .ps1 modificados en los ultimos 7 dias (dos cond)
# Bash: find .. \( -name "*.sh" -o -name "*.ps1" \) -mtime -7
function Get-ScriptsRecientes {
    Write-Output "=== 4. SCRIPTS MODIFICADOS ULTIMOS 7 DIAS ==="
    Get-ChildItem -Path .. -Recurse -File |
        Where-Object { ($_.Extension -eq ".sh" -or $_.Extension -eq ".ps1") -and $_.lastWriteTime -gt (Get-Date).AddDays(-7) } |
        Select-Object -First 5 Name, LastWriteTime
}

# Consulta 5: Nombres unicos de procesos activos ordenados alfabeticamente
# Bash: ps -eo comm= | sort -u | head -n 5
function Get-ProcesosUnicos {
    Write-Output "=== 5. PROCESOS UNICOS ORDENADOS ==="
    Get-process |
        Select-Object -Property Name -Unique |
        Sort-Object -Property Name |
        Select-Object -First 5

# Consulta 6: Conteo, suma, promedio y maximo de tamano de archivos en el repo
# Bash: find .. -type f -printf "%s\n" | awk '{s+=$1; c++} END {print c, s, s/c}'
function Get-TotalesRepositorio {
    Write-Output "=== 6. TOTALES DEL REPOSITORIO ==="
    Get-ChildItem -Path .. -Recurse -File |
        Measure-Object -Property Length -Sum -Average -Maximum |
        Select-Object Count, sum, Average, Maximum
}

Get-LogsGrandes
Get-TopArchivosKB
Get-EspacioPorExtension
Get-ScriptsRecientes
Get-ProcesosUnicos
Get-TotalesRepositorio














