# 🐳 Docker Setup para GPT-OSS

Este repositorio incluye una configuración completa de Docker para el proyecto GPT-OSS de OpenAI, con todas las herramientas y utilidades necesarias para desarrollar y desplegar la aplicación.

## 📦 Archivos de Docker incluidos

- **`Dockerfile`**: Imagen optimizada basada en Python 3.12-slim
- **`docker-compose.yml`**: Configuración multi-servicio
- **`docker.sh`**: Script de utilidades para gestión fácil
- **`.dockerignore`**: Optimización del contexto de build

## 🚀 Inicio rápido

### 1. Construir y ejecutar

```bash
# Construir las imágenes
./docker.sh build

# Iniciar todos los servicios
./docker.sh start
```

### 2. Servicios disponibles

Una vez iniciado, tendrás acceso a:

- **API Principal**: http://localhost:8000
- **MCP Python Server**: http://localhost:8001
- **MCP Browser Server**: http://localhost:8002

### 3. Comandos útiles

```bash
# Ver logs en tiempo real
./docker.sh logs

# Abrir shell en el contenedor
./docker.sh shell

# Ejecutar tests
./docker.sh test

# Reiniciar servicios
./docker.sh restart

# Detener servicios
./docker.sh stop

# Limpiar recursos Docker
./docker.sh clean
```

## 🔧 Configuración

### Variables de entorno

El proyecto incluye las siguientes variables de entorno configuradas:

```bash
PYTHONPATH=/app
PYTHONUNBUFFERED=1
```

### Volúmenes

- `./models:/app/models` - Para almacenar modelos
- `./logs:/app/logs` - Para logs de la aplicación

### Puertos expuestos

- `8000` - API principal (FastAPI)
- `8001` - MCP Python Server
- `8002` - MCP Browser Server

## 📋 Dependencias incluidas

La imagen Docker incluye todas las dependencias necesarias:

- **Base**: Python 3.12-slim
- **Sistema**: build-essential, cmake, git, curl, wget
- **Python**: torch, triton, eval, test y todas las dependencias del proyecto

## 🛠️ Desarrollo

### Ejecutar en modo desarrollo

```bash
# Montar código local para desarrollo
docker-compose -f docker-compose.yml -f docker-compose.dev.yml up
```

### Debugging

```bash
# Acceder al contenedor para debugging
./docker.sh shell

# Ver logs específicos de un servicio
./docker.sh logs gpt-oss-api
```

## 📝 Notas importantes

1. **GPU Support**: Para usar GPU, necesitarás modificar el docker-compose.yml para incluir soporte NVIDIA
2. **Modelos**: Los modelos no están incluidos en la imagen. Descárgalos por separado
3. **Memoria**: El contenedor puede usar mucha RAM dependiendo del modelo utilizado

## 🔗 Enlaces útiles

- [Proyecto original GPT-OSS](https://github.com/openai/gpt-oss)
- [Documentación de Docker](https://docs.docker.com/)
- [Docker Compose](https://docs.docker.com/compose/)

## 📄 Licencia

Este proyecto mantiene la licencia Apache 2.0 del proyecto original GPT-OSS.
