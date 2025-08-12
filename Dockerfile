# Dockerfile para gpt-oss
FROM python:3.12-slim

# Instalar dependencias del sistema
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    git \
    curl \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Establecer directorio de trabajo
WORKDIR /app

# Copiar archivos de configuración
COPY pyproject.toml .
COPY MANIFEST.in .
COPY CMakeLists.txt .
COPY _build/ ./_build/

# Instalar dependencias de Python
RUN pip install --upgrade pip setuptools wheel
RUN pip install -e ".[torch,triton,eval,test]"

# Copiar el código fuente
COPY gpt_oss/ ./gpt_oss/
COPY gpt-oss-mcp-server/ ./gpt-oss-mcp-server/
COPY examples/ ./examples/
COPY tests/ ./tests/
COPY tests-data/ ./tests-data/

# Copiar documentación y archivos de configuración adicionales
COPY README.md .
COPY LICENSE .
COPY USAGE_POLICY .
COPY awesome-gpt-oss.md .

# Exponer puertos para los servicios
EXPOSE 8000 8001 8080

# Variables de entorno
ENV PYTHONPATH=/app
ENV PYTHONUNBUFFERED=1

# Comando por defecto para ejecutar el servidor API
CMD ["python", "-m", "gpt_oss.responses_api.serve", "--host", "0.0.0.0", "--port", "8000"]
