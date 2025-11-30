# Dockerfile pour le projet codex_demo (en dev)
FROM python:3.12-slim

# Variables d'environnement Python
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Dossier de travail dans le conteneur
WORKDIR /app

# Dépendances système minimales
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Installer les dépendances Python
COPY requirements.txt .
RUN pip install --upgrade pip && pip install -r requirements.txt

# Copier le code du projet (qu'on va créer après)
COPY . .

# Commande par défaut : serveur de dev Django
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]