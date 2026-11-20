# analizar-datos.ps1 - analisis de registros web usando objetos de PowerShell
# Uso: pwsh ./analizar-datos.ps1 ../recursos/acceso.log

$Archivo = $args[0]

$Registros = Get-Content -Path $Archivo | ForEach-Object {
    $linea = $_
    if ($linea -match '^(\s+)\s+\S+\s+\[([^\]]+)\]\s+"([^"]+)"\s+(\d+)\s+(\d+)') {
        [PSCustomObject]@{
            IP      = $Matches[1]
            Fecha   = $Matches[2]
            Recurso = $Matches[3]
            Estado  = [int]$Matches[4]
            Bytes   = [int]$Matches[5]
            Linea   = $linea
}
