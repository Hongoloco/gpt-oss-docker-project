#!/bin/bash

# COMANDOS PARA SUBIR EL REPOSITORIO
# Ejecuta estos comandos después de crear el repositorio en GitHub

echo "🔗 Configurando repositorio remoto..."
git remote add origin https://github.com/Hongoloco/gpt-oss-docker-project.git

echo "📤 Subiendo código al repositorio..."
git branch -M main
git push -u origin main

echo "✅ ¡LISTO! Tu repositorio está disponible en:"
echo "https://github.com/Hongoloco/gpt-oss-docker-project"

echo ""
echo "📋 Lo que se subió:"
echo "  ✅ Proyecto GPT-OSS completo"
echo "  ✅ Dockerfile optimizado"
echo "  ✅ docker-compose.yml"
echo "  ✅ Script docker.sh con utilidades"
echo "  ✅ Documentación completa"
echo ""
echo "🐳 Para probar Docker:"
echo "  ./docker.sh build"
echo "  ./docker.sh start"
echo "  ./docker.sh logs"
