FROM debian:bullseye-slim

# Copiamos los scripts y el código fuente
COPY src /src
COPY html /var/www/html

# Damos permisos y ejecutamos el script de preparación
RUN chmod +x /src/prepare.sh /src/execute.sh && \
    /src/prepare.sh

# El script execute mantendrá el contenedor vivo
CMD ["/src/execute.sh"]