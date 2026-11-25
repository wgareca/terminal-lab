# monitor-procesos.ps1 - Monitor de procesos con objetos y jobs
# uso: pwsh ./monitor-procesos.ps1

# paso 2: Listado con propiedad calculada MemoriaMB
$Procesos = Get-Process |
    Sort-Object -Property CPU -Descending |
    Select-Object -First 10 Name, Id,
        @{Name="MemoriaMB"; Expression={[math]::Round($_.WorKingSet / 1MB, 1)}},
        @{Name="CPU"; Expression={[math]::Round($_.CPU, 2)}}

#paso 3: proceso de mayor consumo
$Mayor = $Procesos | Select-Object -First 1
Write-Output "=== PROCESO DE MAYOR CONSUMO ==="
Write-Output "PID: $($Mayor.Id) | Nombre: $($Mayor.Name) | CPU: $($Mayor.CPU) | Memoria: $($Mayor.MemoriaMB) MB"

# paso 4: Agrupacion por nombre con Group-Object
Write-Output ""
Write-Output "=== INSTANCIAS POR PROGRAMA ==="
Get-Process |
    Group-Object -Property Name |
    Sort-Object -Property Count -Descending |
    Select-Object -First 5 Name, Count

# paso 5: trabajo en segundo plano con Start-Job y Receive-Job
Write-Output ""
Write-Output "=== TRABAJO EN SEGUNDO PLANO (JOB ===)"
$job = Start-Job -ScriptBlock { Start-Sleep -Seconds 1; (Get-Process).Count }
Wait-Job -Job $job | Out-Null
$totalProcesos = Receive-Job -Job $job
Remove-Job -Job $job
Write-Output "Total de procesos contados en segundo plano: $totalProcesos"

# paso 6: separar datos de presentacion (CSV sin Format-* vs pantalla con Format-Table)
$Procesos | Export-Csv -Path "procesos.csv" -NoTypeInformation

Write-Output ""
Write-Output "=== TOP 10 PROCESOS POR CONSUMO ==="
$Procesos | Format-Table -AutoSize


