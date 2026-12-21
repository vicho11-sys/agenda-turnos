# Agenda Turnos - Portal Web CI/CD (DevOps Unidad 3)

Portal web estático de información y solicitud de horas médicas servido con Nginx mediante Docker y automatizado con GitHub Actions.

## Estructura del proyecto
- `src/`: archivos estáticos (`index.html`, `styles.css`, `verificacion.html`).
- `Dockerfile`: imagen basada en `nginx:alpine`.
- `docker-compose.yml`: orquestación local en el puerto `8080`.
- `.github/workflows/ci-cd.yml`: pipeline con jobs `build`, `test` y `deploy`.
- `evidencias/`: capturas y registros de ejecución.

## Ejecución local
```bash
docker compose up -d --build
docker compose ps