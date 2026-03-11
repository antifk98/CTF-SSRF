# Reto Unai: SSRF Avanzado, Pivoting y Escalada

## Descripción general
[cite_start]En esta práctica se pretende que el estudiantado profundice en técnicas de pivoting, scripting para automatización de ataques y explotación de servicios internos. Tendrá acceso inicial a una máquina expuesta (Gateway) mediante **SSH** (`user1:user1`).

### Objetivos
1. **Flag de Usuario 1:** Identificar y acceder a un panel administrativo local en el Gateway que restringe el acceso externo.
2. **Enumeración y Bypass:** El Gateway dispone de una herramienta de diagnóstico web protegida por un WAF (Web Application Firewall). Deberá encontrar la forma de evadir las restricciones de red para alcanzar la infraestructura interna (`10.42.7.0/24`).
3. **Escaneo y Fuerza Bruta:** Existe un servidor Backend (`10.42.7.20`) ejecutando un servicio en un puerto no estándar. [cite_start]Deberá localizarlo y obtener credenciales de acceso mediante el uso de diccionarios[cite: 33]. [cite_start]Se recomienda el uso de herramientas como `hydra` o `ncat`[cite: 85, 94].
4. **Flag de Usuario 2:** Acceder mediante SSH al Backend tras obtener las credenciales válidas.
5. **Flag de Root:** Una vez dentro del Backend, deberá realizar una escalada de privilegios analizando configuraciones de `sudo` mal configuradas.

## Restricciones y Notas
* [cite_start]Al igual que en prácticas anteriores, no es necesario utilizar diccionarios externos; la información necesaria se encuentra dentro del entorno[cite: 99].
* [cite_start]El uso de `sshpass` puede facilitar la automatización de sus scripts[cite: 91].