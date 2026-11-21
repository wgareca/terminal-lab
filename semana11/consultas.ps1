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
