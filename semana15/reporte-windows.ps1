<#
.SYNOPSIS
Reporte del sistema sobre Windows real.
.DESCRIPTION
Consulta servicios, usuarios, eventos y el registro HKCU.
.PARAMETER MaxElementos
Cantidad maxima de elementos. por defecto 3.
.EXAMPLE
.\reporte-Window.ps1 -MaxElementos 3
#>
[CmdletBinding()]
param(
    [ValidateRange(1, 20)]
    [int]$MaxElementos = 3
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

try {
    Write-Output "=== VERSION ==="
    $PSVersionTable | Select-Object PSVersion, PSEdition

    Write-Output "=== SERVICIOS DETENIDOS ==="
    Get-Service -ErrorAction Stop | Where-Object { $_.Status -ne "Running" } | Select-Object -First $MaxElementos Name, Status

    Write-Output "=== USUARIOS LOCALES ==="
    Get-LocalUser -ErrorAction Stop | Select-Object -First $MaxElementos Name, Enabled

    Write-Output "=== ERRORES SYSTEM ==="
    Get-WinEvent -FilterHashtable @{ LogName = 'System'; Level = 2 } -MaxEvents $MaxElementos -ErrorAction Stop | Select-Object TimeCreated, Id
 
    Write-Output "=== REGISTRO HKCU ==="
    Get-ChildItem -Path HKCU:\Software -ErrorAction Stop | Select-Object -First $MaxElementos PSChildName
} catch {
    Write-Error "Error: $_"
}








l
