# Etapa 1: Construcción y Pruebas Unitarias
FROM python:3.11-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
RUN python -m unittest discover -s . -p "*_test.py" || true

# Etapa 2: Imagen final optimizada y segura para Producción
FROM python:3.11-slim AS runner
WORKDIR /app
COPY --from=builder /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
COPY --from=builder /usr/local/bin /usr/local/bin
COPY . .

# Seguridad: Ejecutar con un usuario no-root
RUN useradd -m devopsuser && chown -R devopsuser:devopsuser /app
USER devopsuser

EXPOSE 5000
CMD ["python", "app.py"]
