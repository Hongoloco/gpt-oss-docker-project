#!/bin/bash

# Script de utilidades para Docker de gpt-oss

set -e

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Función para mostrar ayuda
show_help() {
    echo "Uso: $0 {build|start|stop|restart|logs|shell|clean}"
    echo ""
    echo "Comandos disponibles:"
    echo "  build    - Construir las imágenes Docker"
    echo "  start    - Iniciar los servicios"
    echo "  stop     - Detener los servicios"
    echo "  restart  - Reiniciar los servicios"
    echo "  logs     - Mostrar logs de los servicios"
    echo "  shell    - Abrir shell en el contenedor principal"
    echo "  clean    - Limpiar imágenes y contenedores no utilizados"
    echo "  test     - Ejecutar tests en contenedor"
}

# Función para logging
log() {
    echo -e "${GREEN}[$(date +'%Y-%m-%d %H:%M:%S')] $1${NC}"
}

warn() {
    echo -e "${YELLOW}[$(date +'%Y-%m-%d %H:%M:%S')] WARNING: $1${NC}"
}

error() {
    echo -e "${RED}[$(date +'%Y-%m-%d %H:%M:%S')] ERROR: $1${NC}"
}

# Verificar que Docker está disponible
check_docker() {
    if ! command -v docker &> /dev/null; then
        error "Docker no está instalado o no está disponible"
        exit 1
    fi
    
    if ! command -v docker-compose &> /dev/null; then
        warn "docker-compose no encontrado, usando 'docker compose'"
        COMPOSE_CMD="docker compose"
    else
        COMPOSE_CMD="docker-compose"
    fi
}

# Construir imágenes
build() {
    log "Construyendo imágenes Docker..."
    $COMPOSE_CMD build --no-cache
    log "Construcción completada"
}

# Iniciar servicios
start() {
    log "Iniciando servicios..."
    $COMPOSE_CMD up -d
    log "Servicios iniciados"
    log "API disponible en: http://localhost:8000"
    log "MCP Python en: http://localhost:8001"
    log "MCP Browser en: http://localhost:8002"
}

# Detener servicios
stop() {
    log "Deteniendo servicios..."
    $COMPOSE_CMD down
    log "Servicios detenidos"
}

# Reiniciar servicios
restart() {
    log "Reiniciando servicios..."
    stop
    start
}

# Mostrar logs
logs() {
    if [ -n "$2" ]; then
        $COMPOSE_CMD logs -f "$2"
    else
        $COMPOSE_CMD logs -f
    fi
}

# Abrir shell
shell() {
    log "Abriendo shell en el contenedor..."
    $COMPOSE_CMD exec gpt-oss-api /bin/bash
}

# Limpiar Docker
clean() {
    log "Limpiando recursos Docker no utilizados..."
    docker system prune -f
    docker volume prune -f
    log "Limpieza completada"
}

# Ejecutar tests
test() {
    log "Ejecutando tests en contenedor..."
    $COMPOSE_CMD run --rm gpt-oss-api python -m pytest tests/ -v
}

# Main
check_docker

case "${1:-}" in
    build)
        build
        ;;
    start)
        start
        ;;
    stop)
        stop
        ;;
    restart)
        restart
        ;;
    logs)
        logs "$@"
        ;;
    shell)
        shell
        ;;
    clean)
        clean
        ;;
    test)
        test
        ;;
    help|--help|-h)
        show_help
        ;;
    *)
        echo "Comando desconocido: ${1:-}"
        echo ""
        show_help
        exit 1
        ;;
esac
