function Add-Tarea {
    param([Parameter(Mandatory)][string]$Ruta)
    $desc = Read-Host "Descripcion de la tarea"
    if ([string]::IsNullOrWhiteSpace($desc)) { Write-Output "No puede estar vacio."; return }
    try {
        $tareas = @(Import-Csv -Path $Ruta -ErrorAction Stop)
        $maxId = 0
        foreach ($t in $tareas) { if ([int]$t.Id -gt $maxId) { $maxId = [int]$t.Id } }
        $nueva = [PSCustomObject]@{
            Id          = $maxId + 1
            Descripcion = $desc.Trim()
            Estado      = "pendiente"
            Fecha       = (Get-Date -Format "yyyy-MM-dd")
        }
        $tareas += $nueva
        $tareas | Export-Csv -Path $Ruta -NoTypeInformation -ErrorAction Stop
        Write-Output "Tarea #$($nueva.Id) agregada."
    } catch { Write-Error "Error al agregar tarea: $_" }
}

function Get-Tareas {
    param([Parameter(Mandatory)][string]$Ruta)
    try {
        $tareas = @(Import-Csv -Path $Ruta -ErrorAction Stop)
        if ($tareas.Count -eq 0) { Write-Output "No hay tareas."; return }
        foreach ($t in $tareas) {
            Write-Output "$($t.Id) | $($t.Estado) | $($t.Fecha) | $($t.Descripcion)"
        }
    } catch { Write-Error "Error al listar tareas: $_"}
}


function Set-TareaEstado {
    param(
        [Parameter(Mandatory)][string]$Ruta,
        [ValidateSet("pendiente", "completada")][string]$Estado = "completada"
    )
    $id = Read-Host "ID de la tarea a completar"
    try {
        $tareas = @(Import-Csv -Path $Ruta -ErrorAction Stop)
        $encontrada = $false
        foreach ($t in $tareas) {
            if ($t.Id -eq $id) { $t.Estado = $Estado; $encontrada = $true }
        }
        if (-not $encontrada) { Write-Output "ID no encontrado."; return }
        $tareas | Export-Csv -Path $Ruta -NoTypeInformation -ErrorAction Stop
        Write-Output "Tarea #$id marcada como $Estado."
    } catch { Write-Error "Error al actualizar tarea: $_" }
}

function Remove-Tarea {
    param([Parameter(Mandatory)][string]$Ruta)
    $id = Read-Host "ID de la tarea a eliminar"
    try {
        $tareas = @(Import-Csv -Path $Ruta -ErrorAction Stop)
        $filtradas = @($tareas | Where-Object { $_.Id -ne $id })
        if ($filtradas.Count -eq $tareas.Count) { Write-Output "ID no encontrado."; return }
        $filtradas | Export-Csv -Path $Ruta -NoTypeInformation -ErrorAction Stop
        Write-Output "Tarea #$id eliminada."
    } catch { Write-Error "Error al eliminar tarea: $_" }
}

Export-ModuleMember -Function Add-Tarea, Get-Tareas, Set-TareaEstado, Remove-Tarea 




























