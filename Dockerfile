# Imagen base ligera y oficial de Nginx
FROM nginx:alpine

# Etiqueta descriptiva del proyecto
LABEL maintainer="Vicente Pizarro" \
      project="Agenda Turnos - DevOps Unidad 3"

# Copiamos los archivos estáticos al directorio público de Nginx
COPY src/ /usr/share/nginx/html/

# Exponemos el puerto interno estándar HTTP
EXPOSE 80

# Nginx se inicia en primer plano (comportamiento por defecto de la imagen)
CMD ["nginx", "-g", "daemon off;"]