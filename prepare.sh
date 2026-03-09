#! /bin/bash

# Valores por defecto si no se pasan argumentos
IMAGE=${1:-imagen-template}
PORTIN=${2:-80}
PORTOUT=${3:-8080}

# Generación del archivo .env para docker-compose
echo "IMAGE: $IMAGE" > .env;
echo "PORTIN: $PORTIN" >> .env;
echo "PORTOUT: $PORTOUT" >> .env;

# Generación del txt
echo "$IMAGE-system" > dockername.txt;

echo "[+] Entorno preparado correctamente."
