# 1) Imagen base oficial con Python 3.11, variante "slim" (más liviana)
FROM python:3.11-slim

# 2) Variables de entorno para comportamientos útiles de Python en contenedores
ENV PYTHONDONTWRITEBYTECODE=1 \ 
    PYTHONUNBUFFERED=1

# 3) Directorio de trabajo dentro del contenedor: todo ocurrirá en /app
WORKDIR /app

# 4) Copiamos primero requirements para "cachear" la capa de dependencias si el código cambia
COPY requirements.txt .

# 5) Instalamos dependencias de Python sin cache para reducir tamaño final
RUN pip install --no-cache-dir -r requirements.txt

# 6) Ahora sí, copiamos el resto del código de la app
COPY . .

# 7) Metadato: indicamos que el contenedor escucha el puerto 5000
EXPOSE 5000

# 8) Comando por defecto: cómo arrancar la app
CMD ["python", "app.py"]
