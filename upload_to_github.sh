#!/bin/bash

# Script para subir el proyecto a un nuevo repositorio de GitHub
# Uso: ./upload_to_github.sh <tu-usuario> <nombre-del-repo>

if [ $# -ne 2 ]; then
    echo "Uso: $0 <usuario-github> <nombre-del-repo>"
    echo "Ejemplo: $0 Hongoloco my-gpt-oss-project"
    exit 1
fi

GITHUB_USER=$1
REPO_NAME=$2

echo "🚀 Configurando repositorio remoto..."
git remote add origin https://github.com/${GITHUB_USER}/${REPO_NAME}.git

echo "📤 Subiendo archivos al repositorio..."
git branch -M main
git push -u origin main

echo "✅ ¡Listo! Tu repositorio está disponible en:"
echo "   https://github.com/${GITHUB_USER}/${REPO_NAME}"
echo ""
echo "📋 Resumen de lo que se subió:"
echo "   - Proyecto GPT-OSS completo"
echo "   - Dockerfile optimizado"
echo "   - docker-compose.yml para múltiples servicios"
echo "   - Script de utilidades Docker (docker.sh)"
echo "   - Archivo .dockerignore para build eficiente"
echo ""
echo "🐳 Para probar Docker localmente:"
echo "   ./docker.sh build"
echo "   ./docker.sh start"
