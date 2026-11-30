$ErrorActionPreference = 'Stop'

if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    throw 'Flutter no está instalado o no está disponible en PATH.'
}

flutter create --project-name adrans --org com.adrans --platforms=android,web .
flutter pub get
flutter analyze

Write-Host 'Proyecto ADRANS preparado. Ejecuta: flutter run' -ForegroundColor Green
