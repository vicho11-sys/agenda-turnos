# Agenda Turnos - Portal Web CI/CD (DevOps Unidad 3)

Portal web estático de información y solicitud de horas médicas servido con Nginx mediante Docker y automatizado con GitHub Actions.

## Requisitos previos
- Git
- Docker y Docker Compose (o GitHub Codespaces con Docker habilitado)
- Navegador web o `curl`

## Estructura del proyecto
- `src/`: archivos estáticos (`index.html`, `styles.css`, `verificacion.html`).
- `Dockerfile`: imagen basada en `nginx:alpine`.
- `docker-compose.yml`: configuración local del contenedor `agenda-turnos-nginx` en el puerto `8080`.
- `.github/workflows/ci-cd.yml`: pipeline en GitHub Actions con los jobs `build`, `test` y `deploy`.
- `evidencias/`: carpeta para capturas y registros.
- `.gitignore`: archivos excluidos del repositorio.

## Ejecución local
```bash
docker compose up -d --build
docker compose ps
```

Luego abre en el navegador:
- Página principal: http://localhost:8080
- Ruta de verificación: http://localhost:8080/verificacion.html


## Verificación y monitoreo básico
```bash
curl -i http://localhost:8080/verificacion.html
docker logs agenda-turnos-nginx
docker stats --no-stream agenda-turnos-nginx
```

## Detener el servicio
```bash
docker compose down
```

## Pipeline CI/CD
El flujo en `.github/workflows/ci-cd.yml` se activa con `push` o `pull_request` hacia `main`:
1. **build:** revisa que estén los archivos base y construye la imagen Docker.
2. **test:** levanta el contenedor, comprueba que `/` y `/verificacion.html` respondan HTTP `200` con el texto esperado y lo apaga al terminar.
3. **deploy:** corre solo en `push` a `main`, simula el despliegue con Docker Compose, revisa el estado y `/verificacion.html`, muestra los logs y apaga el contenedor limpiamente.<!-- validacion PR -->
