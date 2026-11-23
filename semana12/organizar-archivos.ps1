# organizar-archivos.ps1 - Descomprime, clasifica con Group-object y aplica permisos
[CmdletBinding(SupportsShouldProcess)]
param()

$TempDir = "/tmp/trabajo_s12"
$Destino = "organized"
$Categorias = @("scripts", "documentos", "imagenes", "registros", "otros")

# paso 2: Descompresion y creacion idempotente
if (Test-Path -Path $TempDir) { Remove-Item -Path $TempDir -Recurse -Force -WhatIf:$false }
New-Item -Path $TempDir -ItemType Directory -Force -WhatIf:$false | Out-Null
tar -xzf ../recursos/archivos-mezclados.tar.gz -C $TempDir

if (-not (Test-Path -Path $Destino)) {
    New-Item -Path $Destino -ItemType Directory -Force | Out-Null
}
foreach ($cat in $Categorias) {
    $rutacat = Join-Path -Path $Destino -ChildPath $cat
    if (-not (Test-Path -Path $rutaCat)) {
        New-Item -Path $rutaCat -ItemType Directory -Force | Out-Null
    }
}

# paso 3: clasificacion con Group-Object por extension
$grupos = Get-ChildItem -Path $TempDir -File | Group-Object -Property Extension
foreach ($grupo in $grupos) {
    $carpeta = switch ($grupo.Name) {
        ".sh"  { "scripts" }
        ".txt" { "documentos" }
        ".png" { "imagenes" }
        ".log" { "registros" }
        default { "otros" }
    }
    $rutaDestino = Join-Path -Path $Destino -ChildPath $carpeta
    foreach ($archivo in $grupo.Group) {
        $final = Join-Path -Path $rutaDestino -ChildPath $archivo.Name
        if (Test-Path -Path $final) { Remove-Item -Path $final -Force }
        Move-Item -Path $archivo.FullName -Destination $rutaDestino
    }
}
Remove-Item -Path $TempDir -Recurse -Force -WhatIf:$false

# paso 4: permisos por categoria
if ($IsLinux -and $PSCmdlet.ShouldProcess($Destino, "Aplicar permisos")) {
    chmod 755 "$Destino"/*
    chmod 755 "$Destino"/scripts/* 2>$null
    chmod 644 "$Destino"/documentos/* "$Destino"/imagenes/* 2>$null
    chmod 444 "$Destino"/registros/* "$Destino"/otros/* 2>$null
}

# paso 5: resumen con Measure-Object y exportacion a CSV
if (Test-Path $Destino) { $resumen = foreach ($cat in $Categorias) {
    $medida = Get-ChildItem -Path (Join-Path -Path $Destino -ChildPath $cat) -File |
        Measure-Object -Property Length -Sum        
    [PSCustomObject]@{
        Categoria = $cat
        Archivos  = $medida.Count
        bytes     = [int]$medida.Sum
    }
}
$resumen | Export-Csv -Path "resumen.Csv" -NoTypeInformation }

















