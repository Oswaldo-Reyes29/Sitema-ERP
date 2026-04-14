#!/bin/bash
# Script de despliegue automático para Clever Cloud

echo "🚀 Iniciando despliegue del Sistema ERP..."

# Backend
echo "📦 Desplegando Backend..."
cd sistema-inventario-api

if [ ! -d ".git" ]; then
  echo "Inicializando git en backend..."
  git init
fi

git add .
git commit -m "Deploy: $(date +%Y-%m-%d\ %H:%M:%S)"

# Agregar remote si no existe
if ! git remote | grep -q origin; then
  echo "⚠️  Debes agregar el remote de Clever Cloud:"
  echo "git remote add origin <URL_DE_CLEVER_CLOUD>"
else
  echo "Haciendo push a Clever Cloud..."
  git push origin master
fi

cd ../

# Frontend
echo "🎨 Desplegando Frontend..."
cd sistema-frontend

if [ ! -d ".git" ]; then
  echo "Inicializando git en frontend..."
  git init
fi

git add .
git commit -m "Deploy: $(date +%Y-%m-%d\ %H:%M:%S)"

if ! git remote | grep -q origin; then
  echo "⚠️  Debes agregar el remote de Clever Cloud:"
  echo "git remote add origin <URL_DE_CLEVER_CLOUD>"
else
  echo "Haciendo push a Clever Cloud..."
  git push origin master
fi

echo "✅ ¡Despliegue completado!"
echo ""
echo "Próximos pasos:"
echo "1. Accede a https://console.clever-cloud.com/"
echo "2. Verifica que ambas aplicaciones estén en estado 'Running'"
echo "3. Abre tu frontend en el navegador"
echo ""
echo "¡Listo para producción! 🎉"
