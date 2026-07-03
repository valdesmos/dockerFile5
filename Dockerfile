FROM python:3.11-slim

# Crear grupo y usuario
RUN groupadd -r appgroup && \
    useradd -r -g appgroup appuser

# Crear directorio de trabajo
WORKDIR /app

# Copiar archivos
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Cambiar propietario de los archivos
RUN chown -R appuser:appgroup /app

# Cambiar al usuario no root
USER appuser

EXPOSE 5001

CMD ["python", "app.py"]