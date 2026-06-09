# 1. Litghweight Python base image
# Versión que se utiliza de Python. En este caso es la versión: 3.13.9
FROM python:3.13-slim

# 2. Set envionment variables to optimize Python inside Docker
# - ENV PYTHONDONTWRITEBYTECODE=1: Prevents PYthon from writing .pyc (compiled bytecode) files to disk.
#       This keeps the image clean and saves spaces.
# - ENV PYTHONUNBUFFERED=1: Prevents Python from buffering stdout and stderr.
#       This ensures that application logs (e.g., when a request comes in) are printed immediately
#       to do the terminal, allowing students to see live container logs using docker logs.

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
 
# 3. Set the working directory inside the container 
# (Se va a trabajar dentro de una carpeta "/tarea01-django-docker" que hay dentro del contenedor Docker. 
# Si no existe, se va a crear. En este caso, se creará la carpeta "tarea01-django-docker")
WORKDIR /tarea01-django-docker/

# 4. Copy ONLY requirements.txt first to leverage Docker layer caching.
# (Se va a copiar el fichero "requirements.txt" a la carpeta "app")
COPY requirements.txt /tarea01-django-docker/

# 5. Install Python dependencies without caching the download files
RUN pip install --no-cache-dir -r requirements.txt

# 6. Copy the rest of the application code.
COPY . /tarea01-django-docker/

# --- Se redirigue a la carpeta "tarea01-django-docker/backend" que es donde tiene el "manage.py" para ejecutar la aplicación.
WORKDIR /tarea01-django-docker/backend

# 7. Expose the port that Django runs on
EXPOSE 8000

# Start the Django development server
CMD ["sh", "-c", "python manage.py migrate && python manage.py runserver 0.0.0.0:8000"]


#
#   /tarea01-django-docker
#   │
#   ├── requirements.txt
#   ├── README.md
#   └── backend
#       ├── manage.py
#       ├── api_server
#       └── ...
#
