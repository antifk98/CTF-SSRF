#!/bin/bash
# Actualizamos e instalamos SSH, PHP y cURL
apt-get update
apt-get install -y openssh-server php-cli curl iproute2

# Configuramos SSH y el usuario
mkdir /var/run/sshd
useradd -m -s /bin/bash user1
echo 'user1:user1' | chpasswd

# Ajustamos permisos web
chown -R www-data:www-data /var/www/html