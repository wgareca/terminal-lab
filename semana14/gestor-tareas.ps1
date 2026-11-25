<#
.SYNOPSIS
Gestor de tareas interactivoen PowerShell 7.
.DESCRIPTION
Permite agregar, listar, completar y eliminar tareas guardadas en CSV.
.PARAMETER ArchivoDatos
Ruta al archivo CSV de tareas. por defecto datos/tareas.csv.
.EXAMPLE
pwsh ./gestor-tareas.ps1
#>
[CmdletBinding()]
param(
    [string]$ArchivoDatos = "datos/tareas.csv"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Import-Module ./lib/Tareas.psm1 -Force

$salir = $false
While (-not $salir) {
    Write-Output ""
    Write-Output "=== GESTOR DE TAREAS ==="
    Write-Output "1. Agregar tarea"
    Write-Output "2. Listar tareas"
    Write-Output "3. Completar tarea"
    Write-Output "4. Eliminar tarea"
    Write-Output "5. Salir"
    $opcion = Read-Host "Elige una opcion"

switch ($opcion) {
    "1" { Add-Tarea -Ruta $ArchivoDatos; break }
    "2" { Get-Tareas -Ruta $ArchivoDatos; break }
    "3" { Set-TareaEstado -Ruta $ArchivoDatos -Estado "completada"; break }
    "4" { Remove-Tarea -Ruta $ArchivoDatos; break }
    "5" { $salir = $true; Write-Output "Saliendo..."; break }
    default { Write-Output "Opcion invalida." }
 }
}
