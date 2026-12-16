# projet-devsecops-flask

Application Flask livrée en continu sur Kubernetes (EKS) avec GitHub Actions et Argo CD.

## Lancer en local

    pip install -r app/requirements-dev.txt
    pytest app --cov=app --cov-report=term
    ruff check app
    flask --app app/app run

Endpoints : `/`, `/healthz`, `/hello/<nom>`.

## Image Docker

    docker build -t flask-demo --build-arg APP_VERSION=local .
    docker run --rm -p 8081:8080 flask-demo

- Build multi-stage : `python:3.11-slim` (builder) puis `gcr.io/distroless/python3-debian12:nonroot` (image finale).
- Serveur gunicorn sur le port 8080, utilisateur `nonroot`.

| Image | Taille |
|---|---|
| flask-demo (distroless) | 90,5 Mo |
| python:3.11-slim | 189 Mo |
