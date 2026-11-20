# analizar-datos.ps1 - analisis de registros web usando objetos de PowerShell
# Uso: pwsh ./analizar-datos.ps1 ../recursos/acceso.log

$Archivo = $args[0]

$Registros = Get-Content -Path $Archivo | ForEach-Object {
    $linea = $_
    if ($linea -match '^(\S+)\s+\S+\s+\[([^\]]+)\]\s+"([^"]+)"\s+(\d+)\s+(\d+)') {
        [PSCustomObject]@{
            IP      = $Matches[1]
            Fecha   = $Matches[2]
            Recurso = $Matches[3]
            Estado  = [int]$Matches[4]
            Bytes   = [int]$Matches[5]
            Linea   = $linea
}

# Bash: cut -d' ' -f1 "$ARCHIVO" | sort | uniq -c | sort -nr| |head -n 5
Write-Output "=== TOP 5 DIRECCIONES IP ==="
$Registros | Group-Object -Property IP | Sort-Object -Property count -Descending | Select-Object -first 5 | ForEach-Object {
    Write-Output ("{0,7} {1}" -f $_.Count, $_.Name)
} 

# Bash: grep -oE '" [0-9]{3} ' "$ARCHIVO" | tr -d '" ' | sort | uniq -c
Write-Output ""
Write-Output "=== CONTEO POR CODIGO  DE ESTADO ==="
$Registros | Group-Object -Property Estado | Sort-Object -Property Name | ForEach-Object {
    Write-Output ("{0,7} {1}" -f $_.Count, $_.Name)
}
  

