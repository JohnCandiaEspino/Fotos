$folder = Join-Path -Path $PSScriptRoot -ChildPath "fotos"
$output = Join-Path -Path $PSScriptRoot -ChildPath "fotos.js"

if (-not (Test-Path -LiteralPath $folder)) {
    Write-Host "La carpeta 'fotos' no existe. Créala y pon las imágenes dentro." -ForegroundColor Red
    exit 1
}

$files = Get-ChildItem -LiteralPath $folder -Include @("*.jpg","*.jpeg","*.png","*.gif","*.webp","*.bmp","*.mp4","*.webm","*.mov","*.avi","*.mkv") -File

if ($files.Count -eq 0) {
    Write-Host "No se encontraron archivos en la carpeta 'fotos'." -ForegroundColor Yellow
    "const fotosList = [];" | Set-Content -LiteralPath $output -Encoding UTF8
    exit 0
}

$names = $files.Name | ForEach-Object { "'fotos/$_'" }
$content = "const fotosList = [`n  $($names -join ",`n  ")`n];"
$content | Set-Content -LiteralPath $output -Encoding UTF8

Write-Host "¡Listo! Se encontraron $($files.Count) archivo(s)." -ForegroundColor Green
Write-Host ("Incluye: " + ($files.Name -join ", ")) -ForegroundColor Cyan
Write-Host "Archivo generado: fotos.js" -ForegroundColor Cyan
