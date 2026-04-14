# Script de Despliegue para Windows (PowerShell)

Write-Host "🚀 Sistema ERP - Despliegue en Clever Cloud" -ForegroundColor Cyan

# Verificar que Git esté instalado
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Git no está instalado. Por favor, instálalo primero." -ForegroundColor Red
    Exit 1
}

Write-Host ""
Write-Host "📋 Pasos:" -ForegroundColor Yellow
Write-Host "1. Desplegar Backend"
Write-Host "2. Desplegar Frontend"
Write-Host "3. Verificar estado"
Write-Host ""

# Backend
Write-Host "📦 Desplegando Backend..." -ForegroundColor Green
cd sistema-inventario-api

if (-not (Test-Path .git)) {
    Write-Host "Inicializando git en backend..."
    git init
}

git add .
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
git commit -m "Deploy: $timestamp"

if (git remote) {
    Write-Host "Haciendo push a Clever Cloud..."
    git push -u origin master
} else {
    Write-Host "⚠️  IMPORTANTE: Debes agregar el remote de Clever Cloud:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "git remote add origin <URL_DE_TU_APP_EN_CLEVER_CLOUD>" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "La URL la obtienes de https://console.clever-cloud.com/" -ForegroundColor Yellow
}

cd ../

# Frontend
Write-Host ""
Write-Host "🎨 Desplegando Frontend..." -ForegroundColor Green
cd sistema-frontend

# Editar api.js
Write-Host ""
Write-Host "⚠️  IMPORTANTE: Antes de continuar..." -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Abre: src/services/api.js" -ForegroundColor Cyan
Write-Host "2. Actualiza baseURL con tu URL de producción:" -ForegroundColor Cyan
Write-Host "   baseURL: 'https://TU-BACKEND-PRODUCCION.cleverapps.io/api'" -ForegroundColor Yellow
Write-Host ""
$response = Read-Host "¿Ya actualizaste el archivo? (s/n)"

if ($response -ne "s") {
    Write-Host "Por favor, actualiza el archivo y vuelve a ejecutar el script."
    Exit 1
}

if (-not (Test-Path .git)) {
    Write-Host "Inicializando git en frontend..."
    git init
}

git add .
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
git commit -m "Deploy: $timestamp"

if (git remote) {
    Write-Host "Haciendo push a Clever Cloud..."
    git push -u origin master
} else {
    Write-Host "⚠️  IMPORTANTE: Debes agregar el remote de Clever Cloud:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "git remote add origin <URL_DE_TU_APP_EN_CLEVER_CLOUD>" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "✅ ¡Despliegue completado!" -ForegroundColor Green
Write-Host ""
Write-Host "Próximos pasos:" -ForegroundColor Yellow
Write-Host "1. Accede a https://console.clever-cloud.com/" -ForegroundColor Cyan
Write-Host "2. Verifica que ambas apps estén en estado 'Running'" -ForegroundColor Cyan
Write-Host "3. Abre tu frontend en: https://tu-app-frontend.cleverapps.io" -ForegroundColor Cyan
Write-Host ""
Write-Host "¡Listo para producción! 🎉" -ForegroundColor Green
