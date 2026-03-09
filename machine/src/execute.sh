#!/bin/bash
# Iniciamos el servicio SSH
/usr/sbin/sshd

# Levantamos el servidor PHP en segundo plano en el puerto 80
cd /var/www/html
php -S 0.0.0.0:80 > /dev/null 2>&1 &

# Bucle infinito para mantener el contenedor activo
tail -f /dev/null