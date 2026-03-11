# WriteUp Reto Unai

1. **Acceso Inicial y Flag de Usuario:** Nos conectamos por SSH a la máquina (Gateway) usando `user1:user1` en el puerto 2222. Al hacer `curl http://127.0.0.1` desde la sesión SSH, vemos el HTML que nos entrega la primera flag (`unai{l0c4l_byp4ss_m4st3r}`), ya que nuestra IP de origen es localhost y evita el bloqueo externo.
2. **Descubrimiento y Evasión de WAF (SSRF):** El código HTML revela la existencia de un parámetro `?url=`. Al intentar acceder a la IP del backend (`10.42.7.20`), el firewall de la aplicación (WAF) nos bloquea. Para evadir esta restricción, convertimos la IP a su formato decimal: `170526484`.
3. **Enumeración del Backend:** Escaneando o probando puertos a través del SSRF con la IP en decimal, descubrimos un servicio oculto en el puerto 8888:
   `curl "http://127.0.0.1/?url=http://170526484:8888"`
   El servidor nos devuelve un mensaje chivándonos que el servicio SSH está activo y nos filtra un pequeño diccionario de posibles contraseñas.
4. **Fuerza Bruta y Pivoting (Flag 2):** Guardamos las contraseñas filtradas en un archivo `pass.txt`. Desde nuestra sesión en el Gateway, usamos la herramienta Hydra para atacar el SSH del backend:
   `hydra -l admin -P pass.txt ssh://10.42.7.20`
   Esto nos revela la contraseña `superman123`. Hacemos un salto (pivoting) conectándonos con `ssh admin@10.42.7.20` y obtenemos la segunda flag leyendo `flag_user2.txt` (`unai{p1v0t1ng_m4st3r_ssh}`).
5. **Escalada de Privilegios (Flag de Root):** Una vez dentro del backend, ejecutamos `sudo -l` y descubrimos que el usuario admin puede ejecutar el binario `find` sin contraseña. Abusamos de este binario (técnica de GTFOBins) para ejecutar comandos como root:
   `sudo find . -exec cat /root_flag/flag_root.txt \; -quit`
   Esto nos devuelve el contenido del archivo protegido y nos entrega la última flag (`unai{r00t_pr1v3sc_0wn3d}`).