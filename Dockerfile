# ---------- Etape 1 : builder (a pip, sert seulement a installer) ----------
# Python 3.11 car l'image finale distroless Debian 12 contient Python 3.11
FROM python:3.11-slim AS builder
WORKDIR /build
COPY app/requirements.txt .
# --target : installe flask + gunicorn dans un simple dossier qu'on copiera
RUN pip install --no-cache-dir --target=/build/deps -r requirements.txt

# ---------- Etape 2 : image finale (pas de shell, pas de pip, pas root) ----------
FROM gcr.io/distroless/python3-debian12:nonroot
# Version passee au build (docker build --build-arg APP_VERSION=...)
ARG APP_VERSION=dev
# PYTHONPATH : sinon Python ne trouve pas les paquets installes avec --target
ENV APP_VERSION=${APP_VERSION} \
    PYTHONPATH=/app/deps \
    PYTHONUNBUFFERED=1
WORKDIR /app
# On ne recupere du builder que les dependances, rien d'autre
COPY --from=builder /build/deps /app/deps
COPY app/app.py /app/
USER nonroot
EXPOSE 8080
# Forme JSON (exec form) obligatoire : distroless n'a pas de shell
ENTRYPOINT ["/usr/bin/python3", "-m", "gunicorn", "--bind", "0.0.0.0:8080", "app:app"]
