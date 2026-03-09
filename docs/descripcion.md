# Reto Unai: SSRF y Pivoting Interno

## Descripción general
En este CTF pondrás a prueba tus habilidades de enumeración local y explotación web. Tienes acceso a una máquina expuesta (Gateway) mediante **SSH** usando las credenciales `user1:user1`.

Una vez dentro, encontrarás un servicio web corriendo localmente. Tu objetivo consta de dos partes:

1. **Flag de Usuario:** El servicio web local deniega el acceso, exigiendo que la petición parezca venir desde una interfaz de confianza. Deberás interactuar con este servicio desde dentro de la máquina SSH para obtener la primera flag.
2. **Flag de Root:** Dentro de la red interna del sistema (`10.42.7.0/24`) existe una máquina oculta (Backend) que aloja el archivo `flag.txt`. Utiliza una funcionalidad de diagnóstico en la web del Gateway para forzar al servidor a realizar una petición en tu nombre (SSRF) hacia la máquina oculta por el puerto 5000 y recuperar el archivo `/flag/flag.txt`.

## Entrega
Se deben entregar la **flag de usuario** (obtenida en el HTML) y la **flag de root** (contenida en el archivo `flag.txt` del backend).