# WriteUp Reto Unai

1. **Acceso Inicial:** Nos conectamos por SSH a la máquina usando `user1:user1`.
2. **Flag de Usuario:** Al hacer `curl http://127.0.0.1` desde la sesión SSH, vemos el HTML que nos entrega la flag de usuario directamente (`unai{Fl4g_usu4r10_l0c4l}`), ya que nuestra IP de origen es localhost.
3. **Descubrimiento (SSRF):** El código HTML revela la existencia de un parámetro `?url=`. Esto nos indica una vulnerabilidad de Server-Side Request Forgery.
4. **Enumeración del Backend:** Haciendo uso de `arp -a` o revisando la IP de nuestra máquina (`ip a`), deducimos que estamos en la red `10.42.7.0/24`. Al escanear o probar IPs (ej. `10.42.7.20`), descubrimos la máquina interna.
5. **Flag de Root:** Ejecutamos el SSRF para apuntar al backend (que corre un servidor python en el puerto 5000):
   `curl "http://127.0.0.1/?url=http://10.42.7.20:5000/flag/flag.txt"`
   Esto nos devuelve el contenido del archivo alojado en la máquina interna.