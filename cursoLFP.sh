#!/usr/bin/env bash
# =============================================================================
#  QUIZ LINUX — Curso interactivo Verdadero / Falso
# -----------------------------------------------------------------------------
#  Examen interactivo de 100 preguntas (V/F) sobre los comandos Linux más
#  utilizados, incluidos los de red.
#
#  - Cada acierto suma punto.
#  - Cuando fallás una pregunta, se muestra la respuesta correcta y la
#    "tarjeta" del comando: qué hace, sintaxis y ejemplos prácticos.
#  - Menú con referencia rápida de 100 comandos, búsqueda por palabra y
#    historial de resultados.
#
#  Uso:
#    chmod +x quiz-linux-verdadero-falso.sh
#    ./quiz-linux-verdadero-falso.sh
#    bash quiz-linux-verdadero-falso.sh          (sin chmod)
#    ./quiz-linux-verdadero-falso.sh --check    (verifica el contenido)
# =============================================================================

set -u

# -----------------------------------------------------------------------------
# Colores (se desactivan si la salida no es una terminal)
# -----------------------------------------------------------------------------
if [ -t 1 ]; then
  C_RED=$'\033[1;31m';  C_GREEN=$'\033[1;32m'; C_YELLOW=$'\033[1;33m'
  C_BLUE=$'\033[1;34m'; C_CYAN=$'\033[1;36m';  C_BOLD=$'\033[1m'
  C_DIM=$'\033[2m';     C_RESET=$'\033[0m'
else
  C_RED=; C_GREEN=; C_YELLOW=; C_BLUE=; C_CYAN=; C_BOLD=; C_DIM=; C_RESET=
fi

# -----------------------------------------------------------------------------
# Datos: preguntas  ->  RESPUESTA|COMANDO|ENUNCIADO
# (RESPUESTA: V = Verdadero, F = Falso)
# -----------------------------------------------------------------------------
mapfile -t QLINES <<'QEOF'
V|pwd|`pwd` muestra la ruta absoluta de la carpeta donde estás parado.
F|cd|`cd` cuánto tiempo lleva encendido el equipo y la carga promedio.
V|ls|`ls` lista el contenido de la carpeta actual.
F|mkdir|`mkdir` nombre del equipo en la red; con -I muestra sus direcciones IP.
V|rmdir|`rmdir` elimina carpetas vacías solamente.
F|rm|`rm` muestra el calendario del mes o del año.
V|cp|`cp` copia archivos y carpetas.
F|mv|`mv` lee los registros (logs) del sistema guardados por systemd.
V|touch|`touch` crea un archivo vacío nuevo o actualiza su fecha.
F|ln|`ln` forma heredada de arrancar o reiniciar servicios del sistema.
V|find|`find` busca archivos por nombre, tamaño o fecha dentro de una carpeta.
F|locate|`locate` apaga el equipo ahora o dentro de unos minutos.
V|tree|`tree` muestra las carpetas en forma de árbol.
F|du|`du` indica la ruta del programa que se ejecutará con ese nombre.
V|df|`df` cuánto espacio libre queda en los discos y particiones.
F|stat|`stat` lista los dispositivos USB conectados (pendrives, teclados, cámaras).
V|file|`file` dice el tipo real de un archivo aunque el nombre no lo indique.
F|basename|`basename` ayuda de los comandos internos de la shell Bash.
V|dirname|`dirname` devuelve la parte de carpetas de una ruta, sin el archivo final.
F|realpath|`realpath` busca comandos por palabra clave cuando no recordás el nombre.
V|lsblk|`lsblk` lista discos, particiones y dónde está montado cada uno.
F|mount|`mount` gestor clásico de paquetes .deb, usado en scripts.
V|umount|`umount` desconecta de forma segura un disco o pendrive montado.
F|cat|`cat` paquetes universales y aislados que funcionan en muchas distros.
V|less|`less` lee archivos largos página por página; con / buscás una palabra.
F|more|`more` control de versiones para guardar historial de archivos y proyectos.
V|head|`head` muestra las primeras líneas de un archivo (10 por defecto).
F|tail|`tail` muestra y configura interfaces de red, direcciones IP y rutas (herramienta moderna).
V|grep|`grep` busca una palabra o patrón dentro de archivos o de una salida.
F|sed|`sed` lista conexiones activas y puertos que están escuchando.
V|awk|`awk` separa líneas por columnas y muestra las que elijas.
F|cut|`cut` muestra cada router (salto) por el que pasan los datos hasta el destino.
V|sort|`sort` ordena las líneas alfabética o numéricamente.
F|uniq|`uniq` consulta el DNS: resuelve un nombre de dominio a dirección IP.
V|wc|`wc` cuenta líneas, palabras y caracteres de un archivo.
F|tr|`tr` resolución rápida de dominio a IP y viceversa.
V|tee|`tee` muestra el resultado en pantalla y a la vez lo guarda en un archivo.
F|diff|`diff` descarga o consulta una dirección web y muestra su respuesta.
V|echo|`echo` imprime en pantalla un texto o el valor de una variable.
F|printf|`printf` se conecta por una terminal cifrada a otro equipo.
V|nano|`nano` editor de texto sencillo para principiantes, con ayuda abajo.
F|chmod|`chmod` copia tu clave pública al servidor para iniciar sesión sin teclear clave.
V|chown|`chown` cambia quién es el dueño de un archivo y su grupo.
F|chgrp|`chgrp` sesión interactiva para subir y bajar archivos por SSH.
V|umask|`umask` permisos por defecto que se les quita a los archivos al crearse.
F|sudo|`sudo` netcat: prueba si un puerto está abierto y transmite datos simples.
V|su|`su` cambia a la cuenta de otro usuario, normalmente root.
F|whoami|`whoami` tabla que asocia direcciones IP con direcciones físicas (MAC) de la red local.
V|id|`id` muestra tu número de usuario (UID), grupo (GID) y lista de grupos.
F|groups|`groups` gestiona las conexiones Wi-Fi y cableadas de NetworkManager.
V|passwd|`passwd` cambia tu contraseña de inicio de sesión.
F|who|`who` activa una interfaz de red definida en la configuración del sistema.
V|w|`w` lista quién está conectado y qué está haciendo en cada terminal.
F|users|`users` hace visible una variable de entorno para los programas que abras.
V|ps|`ps` lista los procesos que se están ejecutando ahora.
F|top|`top` lee lo que escribe el usuario y lo guarda en una variable.
V|htop|`htop` monitor visual mejorado de procesos con barras de uso.
F|kill|`kill` dice si un nombre es un comando, un apodo o una función.
V|killall|`killall` termina todos los procesos que tienen ese nombre.
F|jobs|`jobs` muestra la ruta absoluta de la carpeta donde estás parado.
V|nohup|`nohup` deja un programa corriendo aunque cierres la terminal.
F|free|`free` lista el contenido de la carpeta actual.
V|uptime|`uptime` cuánto tiempo lleva encendido el equipo y la carga promedio.
F|uname|`uname` elimina carpetas vacías solamente.
V|hostname|`hostname` nombre del equipo en la red; con -I muestra sus direcciones IP.
F|date|`date` copia archivos y carpetas.
V|cal|`cal` muestra el calendario del mes o del año.
F|clear|`clear` crea un archivo vacío nuevo o actualiza su fecha.
V|journalctl|`journalctl` lee los registros (logs) del sistema guardados por systemd.
F|systemctl|`systemctl` busca archivos por nombre, tamaño o fecha dentro de una carpeta.
V|service|`service` forma heredada de arrancar o reiniciar servicios del sistema.
F|reboot|`reboot` muestra las carpetas en forma de árbol.
V|shutdown|`shutdown` apaga el equipo ahora o dentro de unos minutos.
F|sleep|`sleep` cuánto espacio libre queda en los discos y particiones.
V|which|`which` indica la ruta del programa que se ejecutará con ese nombre.
F|lscpu|`lscpu` dice el tipo real de un archivo aunque el nombre no lo indique.
V|lsusb|`lsusb` lista los dispositivos USB conectados (pendrives, teclados, cámaras).
F|man|`man` devuelve la parte de carpetas de una ruta, sin el archivo final.
V|help|`help` ayuda de los comandos internos de la shell Bash.
F|whatis|`whatis` lista discos, particiones y dónde está montado cada uno.
V|apropos|`apropos` busca comandos por palabra clave cuando no recordás el nombre.
F|apt|`apt` desconecta de forma segura un disco o pendrive montado.
V|apt-get|`apt-get` gestor clásico de paquetes .deb, usado en scripts.
F|dpkg|`dpkg` lee archivos largos página por página; con / buscás una palabra.
V|snap|`snap` paquetes universales y aislados que funcionan en muchas distros.
F|flatpak|`flatpak` muestra las primeras líneas de un archivo (10 por defecto).
V|git|`git` control de versiones para guardar historial de archivos y proyectos.
F|ping|`ping` busca una palabra o patrón dentro de archivos o de una salida.
V|ip|`ip` muestra y configura interfaces de red, direcciones IP y rutas (herramienta moderna).
F|ifconfig|`ifconfig` separa líneas por columnas y muestra las que elijas.
V|ss|`ss` lista conexiones activas y puertos que están escuchando.
F|netstat|`netstat` ordena las líneas alfabética o numéricamente.
V|traceroute|`traceroute` muestra cada router (salto) por el que pasan los datos hasta el destino.
F|mtr|`mtr` cuenta líneas, palabras y caracteres de un archivo.
V|nslookup|`nslookup` consulta el DNS: resuelve un nombre de dominio a dirección IP.
F|dig|`dig` muestra el resultado en pantalla y a la vez lo guarda en un archivo.
V|host|`host` resolución rápida de dominio a IP y viceversa.
F|whois|`whois` imprime en pantalla un texto o el valor de una variable.
V|curl|`curl` descarga o consulta una dirección web y muestra su respuesta.
F|wget|`wget` editor de texto sencillo para principiantes, con ayuda abajo.
V|ssh|`ssh` se conecta por una terminal cifrada a otro equipo.
F|ssh-keygen|`ssh-keygen` cambia quién es el dueño de un archivo y su grupo.
V|ssh-copy-id|`ssh-copy-id` copia tu clave pública al servidor para iniciar sesión sin teclear clave.
F|scp|`scp` permisos por defecto que se les quita a los archivos al crearse.
V|sftp|`sftp` sesión interactiva para subir y bajar archivos por SSH.
F|rsync|`rsync` cambia a la cuenta de otro usuario, normalmente root.
V|nc|`nc` netcat: prueba si un puerto está abierto y transmite datos simples.
F|nmap|`nmap` muestra tu número de usuario (UID), grupo (GID) y lista de grupos.
V|arp|`arp` tabla que asocia direcciones IP con direcciones físicas (MAC) de la red local.
F|telnet|`telnet` cambia tu contraseña de inicio de sesión.
V|nmcli|`nmcli` gestiona las conexiones Wi-Fi y cableadas de NetworkManager.
F|ufw|`ufw` lista quién está conectado y qué está haciendo en cada terminal.
V|ifup|`ifup` activa una interfaz de red definida en la configuración del sistema.
F|alias|`alias` lista los procesos que se están ejecutando ahora.
V|export|`export` hace visible una variable de entorno para los programas que abras.
F|env|`env` monitor visual mejorado de procesos con barras de uso.
V|read|`read` lee lo que escribe el usuario y lo guarda en una variable.
F|source|`source` termina todos los procesos que tienen ese nombre.
V|type|`type` dice si un nombre es un comando, un apodo o una función.
F|unalias|`unalias` deja un programa corriendo aunque cierres la terminal.
QEOF

# -----------------------------------------------------------------------------
# Datos: referencia de comandos -> cmd|categoria|descripcion|sintaxis|ejemplos
# (los ejemplos múltiples se separan con ;;)
# -----------------------------------------------------------------------------
mapfile -t REFDATA <<'REOF'
pwd|NAV|Muestra la ruta absoluta de la carpeta donde estás parado.|pwd|pwd
cd|NAV|Cambia de carpeta de trabajo.|cd ruta|cd Documentos;;cd ..;;cd ~
ls|NAV|Lista el contenido de la carpeta actual.|ls [opciones]|ls;;ls -l;;ls -la;;ls -lh
mkdir|NAV|Crea una o más carpetas nuevas.|mkdir [opciones] nombre|mkdir practica;;mkdir -p a/b/c
rmdir|NAV|Elimina carpetas vacías solamente.|rmdir nombre|rmdir temporal
rm|NAV|Borra archivos y carpetas; no va a la papelera, usalo con cuidado.|rm [opciones] ruta|rm nota.txt;;rm -r carpeta;;rm -i archivo.txt (pide confirmación)
cp|NAV|Copia archivos y carpetas.|cp origen destino|cp foto.png copia.png;;cp -r carpeta copia/
mv|NAV|Mueve archivos entre carpetas o los renombra.|mv origen destino|mv viejo.txt nuevo.txt;;mv foto.png Imagenes/
touch|NAV|Crea un archivo vacío nuevo o actualiza su fecha.|touch archivo|touch notas.txt
ln|NAV|Crea un acceso directo (enlace simbólico) a otro archivo o carpeta.|ln -s destino nombre|ln -s /opt/app mi-app
find|NAV|Busca archivos por nombre, tamaño o fecha dentro de una carpeta.|find ruta criterios|find . -name '*.txt';;find /home -size +10M
locate|NAV|Busca archivos por nombre muy rápido usando una base de datos.|locate patron|locate bashrc
tree|NAV|Muestra las carpetas en forma de árbol.|tree [opciones]|tree -L 2
du|NAV|Cuánto espacio ocupa una carpeta o archivo en disco.|du [opciones] ruta|du -sh Documentos
df|NAV|Cuánto espacio libre queda en los discos y particiones.|df [opciones]|df -h
stat|NAV|Muestra detalles de un archivo: permisos, fecha, tamaño e inodo.|stat ruta|stat documento.txt
file|NAV|Dice el tipo real de un archivo aunque el nombre no lo indique.|file archivo|file imagen.png
basename|NAV|Solo devuelve el nombre final de una ruta, sin las carpetas.|basename ruta|basename /home/pepe/foto.jpg
dirname|NAV|Devuelve la parte de carpetas de una ruta, sin el archivo final.|dirname ruta|dirname /home/pepe/foto.jpg
realpath|NAV|Convierte una ruta relativa en la ruta absoluta completa.|realpath ruta|realpath ./descargas
lsblk|NAV|Lista discos, particiones y dónde está montado cada uno.|lsblk [opciones]|lsblk -f
mount|NAV|Conecta un disco, pendrive o carpeta compartida al sistema de archivos.|sudo mount dispositivo punto|sudo mount /dev/sdb1 /mnt/usb
umount|NAV|Desconecta de forma segura un disco o pendrive montado.|sudo umount punto|sudo umount /mnt/usb
cat|TXT|Muestra el contenido completo de uno o más archivos de texto.|cat archivo|cat notas.txt;;cat a.txt b.txt
less|TXT|Lee archivos largos página por página; con / buscás una palabra.|less archivo|less /var/log/syslog
more|TXT|Paginador simple que muestra una pantalla a la vez.|more archivo|more nota.txt
head|TXT|Muestra las primeras líneas de un archivo (10 por defecto).|head [opciones] archivo|head -n 20 accesos.log
tail|TXT|Muestra las últimas líneas; con -f seguís el archivo en tiempo real.|tail [opciones] archivo|tail -n 30 registro.log;;tail -f /var/log/syslog
grep|TXT|Busca una palabra o patrón dentro de archivos o de una salida.|grep [opciones] patron|grep error registro.log;;grep -ri 'usuario' /etc;;ls → grep txt
sed|TXT|Reemplaza texto dentro de líneas (por ejemplo una palabra por otra).|sed 's/antiguo/nuevo/g' archivo|sed 's/rojo/azul/g' colores.txt
awk|TXT|Separa líneas por columnas y muestra las que elijas.|awk -Fseparador '{print $n}' archivo|awk -F: '{print $1}' /etc/passwd
cut|TXT|Extrae columnas o caracteres concretos de cada línea.|cut [opciones] archivo|cut -d: -f1 /etc/passwd
sort|TXT|Ordena las líneas alfabética o numéricamente.|sort [opciones] archivo|sort nombres.txt;;sort -n precios.txt
uniq|TXT|Junta y cuenta líneas repetidas que estén una al lado de otra.|uniq [opciones] archivo|sort lista → uniq -c
wc|TXT|Cuenta líneas, palabras y caracteres de un archivo.|wc [opciones] archivo|wc -l notas.txt
tr|TXT|Cambia caracteres de una entrada: mayúsculas, borra espacios, etc.|tr SET1 SET2|echo hola → tr a-z A-Z;;tr -d ' ' < texto.txt
tee|TXT|Muestra el resultado en pantalla y a la vez lo guarda en un archivo.|comando → tee archivo|ls → tee listado.txt
diff|TXT|Compara dos archivos y muestra en qué líneas se diferencian.|diff archivo1 archivo2|diff version1.txt version2.txt
echo|TXT|Imprime en pantalla un texto o el valor de una variable.|echo texto|echo Hola;;echo $HOME
printf|TXT|Imprime texto con formato, alineando valores en columnas.|printf formato datos|printf '%s: %d\n' edad 30
nano|TXT|Editor de texto sencillo para principiantes, con ayuda abajo.|nano archivo|nano notas.txt;;(guardar Ctrl+O, salir Ctrl+X)
chmod|PER|Cambia los permisos de lectura, escritura y ejecución.|chmod modo archivo|chmod 755 script.sh;;chmod u+x script.sh
chown|PER|Cambia quién es el dueño de un archivo y su grupo.|sudo chown usuario:grupo archivo|sudo chown pepe:pepe nota.txt
chgrp|PER|Cambia el grupo dueño de un archivo.|sudo chgrp grupo archivo|sudo chgrp desarrollo doc.txt
umask|PER|Permisos por defecto que se les quita a los archivos al crearse.|umask|umask;;umask 022
sudo|PER|Ejecuta un comando como administrador (root) usando tu sesión.|sudo comando|sudo apt update;;sudo nano /etc/hosts
su|PER|Cambia a la cuenta de otro usuario, normalmente root.|su [usuario]|su -
whoami|PER|Dice con qué usuario estás conectado ahora mismo.|whoami|whoami
id|PER|Muestra tu número de usuario (UID), grupo (GID) y lista de grupos.|id [usuario]|id;;id root
groups|PER|Lista los grupos a los que pertenece tu usuario.|groups [usuario]|groups
passwd|PER|Cambia tu contraseña de inicio de sesión.|passwd [usuario]|passwd
who|PER|Lista las personas que tienen una sesión abierta en el equipo.|who|who
w|PER|Lista quién está conectado y qué está haciendo en cada terminal.|w|w
users|PER|Imprime solo los nombres de los usuarios conectados, separados por espacios.|users|users
ps|SYS|Lista los procesos que se están ejecutando ahora.|ps [opciones]|ps aux;;ps -ef
top|SYS|Monitor en tiempo real de procesos ordenados por uso de CPU y memoria.|top|top
htop|SYS|Monitor visual mejorado de procesos con barras de uso.|htop|htop
kill|SYS|Termina un proceso por su número (PID).|kill [señal] PID|kill 1234;;kill -9 1234 (fuerza el cierre)
killall|SYS|Termina todos los procesos que tienen ese nombre.|killall nombre|killall firefox
jobs|SYS|Lista los trabajos lanzados desde la terminal actual.|jobs|jobs -l
nohup|SYS|Deja un programa corriendo aunque cierres la terminal.|nohup comando &|nohup ./servidor.sh &
free|SYS|Muestra cuánta memoria RAM y swap está en uso.|free [opciones]|free -h
uptime|SYS|Cuánto tiempo lleva encendido el equipo y la carga promedio.|uptime|uptime
uname|SYS|Datos del núcleo (kernel) y la arquitectura del sistema.|uname [opciones]|uname -a;;uname -r
hostname|SYS|Nombre del equipo en la red; con -I muestra sus direcciones IP.|hostname [opciones]|hostname;;hostname -I
date|SYS|Muestra o ajusta la fecha y la hora del sistema.|date [formato]|date;;date '+%d/%m/%Y'
cal|SYS|Muestra el calendario del mes o del año.|cal [opciones]|cal;;cal 2026
clear|SYS|Limpia todo el contenido visible de la terminal.|clear|clear;;(equivalente: Ctrl+L)
journalctl|SYS|Lee los registros (logs) del sistema guardados por systemd.|journalctl [opciones]|journalctl -xe;;journalctl -u ssh
systemctl|SYS|Arranca, detiene y revisa servicios como la red o los servidores web.|systemctl accion servicio|systemctl status ssh;;sudo systemctl restart ssh
service|SYS|Forma heredada de arrancar o reiniciar servicios del sistema.|service nombre accion|sudo service ssh restart
reboot|SYS|Reinicia el equipo.|sudo reboot|sudo reboot
shutdown|SYS|Apaga el equipo ahora o dentro de unos minutos.|sudo shutdown [opciones]|sudo shutdown -h now;;sudo shutdown -r +5 (reinicia en 5 min)
sleep|SYS|Pausa la terminal durante una cantidad de segundos.|sleep segundos|sleep 5
which|SYS|Indica la ruta del programa que se ejecutará con ese nombre.|which comando|which python3;;which firefox
lscpu|SYS|Datos del procesador: modelo, núcleos e hilos.|lscpu|lscpu
lsusb|SYS|Lista los dispositivos USB conectados (pendrives, teclados, cámaras).|lsusb [opciones]|lsusb
man|PKG|Manual oficial de cada comando dentro de la terminal.|man comando|man ls;;(q para salir)
help|PKG|Ayuda de los comandos internos de la shell Bash.|help comando|help echo;;help cd
whatis|PKG|Descripción breve de una línea de cada comando.|whatis comando|whatis grep
apropos|PKG|Busca comandos por palabra clave cuando no recordás el nombre.|apropos palabra|apropos 'permiso'
apt|PKG|Gestor de paquetes de Debian y Ubuntu: instala, actualiza y busca programas.|apt accion paquete|sudo apt update;;sudo apt install firefox;;apt search editor
apt-get|PKG|Gestor clásico de paquetes .deb, usado en scripts.|apt-get accion|sudo apt-get install curl;;sudo apt-get upgrade
dpkg|PKG|Instala paquetes .deb ya descargados (sin resolver dependencias).|dpkg [opciones] paquete.deb|sudo dpkg -i programa.deb
snap|PKG|Paquetes universales y aislados que funcionan en muchas distros.|snap accion paquete|sudo snap install code --classic;;snap list
flatpak|PKG|Otro formato de paquetes universales en sandbox.|flatpak accion app|flatpak install flathub org.gimp.GIMP
git|PKG|Control de versiones para guardar historial de archivos y proyectos.|git accion|git clone URL;;git init;;git commit -m 'cambio'
ping|RED|Comprueba si otro equipo o sitio responde y mide la demora.|ping [opciones] host|ping -c 4 google.com
ip|RED|Muestra y configura interfaces de red, direcciones IP y rutas (herramienta moderna).|ip objeto accion|ip a (direcciones);;ip route (puerta de enlace)
ifconfig|RED|Heredada: muestra la configuración de interfaces de red.|ifconfig [interfaz]|ifconfig
ss|RED|Lista conexiones activas y puertos que están escuchando.|ss [opciones]|ss -tulpn;;ss -tln
netstat|RED|Heredada: estadísticas de red y conexiones abiertas.|netstat [opciones]|netstat -tlnp
traceroute|RED|Muestra cada router (salto) por el que pasan los datos hasta el destino.|traceroute host|traceroute google.com
mtr|RED|Combina ping y traceroute: latencia de cada salto actualizada.|mtr host|mtr google.com
nslookup|RED|Consulta el DNS: resuelve un nombre de dominio a dirección IP.|nslookup dominio|nslookup google.com
dig|RED|Consulta detallada del DNS: registros A, MX, NS y más.|dig dominio [tipo]|dig google.com A;;dig +short google.com
host|RED|Resolución rápida de dominio a IP y viceversa.|host nombre|host google.com
whois|RED|Datos de registro de un dominio: titular, fechas y servidores DNS.|whois dominio|whois ejemplo.com
curl|RED|Descarga o consulta una dirección web y muestra su respuesta.|curl [opciones] URL|curl https://ejemplo.com;;curl -I https://ejemplo.com
wget|RED|Descarga archivos completos desde una URL, con reanudación.|wget [opciones] URL|wget https://ejemplo.com/archivo.iso
ssh|RED|Se conecta por una terminal cifrada a otro equipo.|ssh usuario@equipo|ssh pepe@192.168.1.10
ssh-keygen|RED|Genera el par de claves para entrar por SSH sin contraseña.|ssh-keygen [opciones]|ssh-keygen -t ed25519
ssh-copy-id|RED|Copia tu clave pública al servidor para iniciar sesión sin teclear clave.|ssh-copy-id usuario@equipo|ssh-copy-id pepe@192.168.1.10
scp|RED|Copia archivos entre tu equipo y otro por SSH, cifrados.|scp origen destino|scp nota.txt pepe@equipo:/tmp/;;scp pepe@equipo:/var/log/syslog .
sftp|RED|Sesión interactiva para subir y bajar archivos por SSH.|sftp usuario@equipo|sftp pepe@192.168.1.10
rsync|RED|Sincroniza carpetas entre equipos copiando solo los cambios.|rsync [opciones] origen destino|rsync -avz fotos/ pepe@equipo:/respaldo/
nc|RED|netcat: prueba si un puerto está abierto y transmite datos simples.|nc [opciones] host puerto|nc -zv 192.168.1.10 22
nmap|RED|Escanea qué equipos y puertos hay en tu red local.|nmap [opciones] objetivo|nmap 192.168.1.1;;nmap -sn 192.168.1.0/24
arp|RED|Tabla que asocia direcciones IP con direcciones físicas (MAC) de la red local.|arp [opciones]|arp -a
telnet|RED|Cliente heredado de texto plano; útil solo para probar un puerto.|telnet host puerto|telnet google.com 80
nmcli|RED|Gestiona las conexiones Wi-Fi y cableadas de NetworkManager.|nmcli objeto accion|nmcli device wifi list;;nmcli connection up mi-wifi
ufw|RED|Firewall sencillo que permite o bloquea puertos del equipo.|sudo ufw accion regla|sudo ufw enable;;sudo ufw allow 22/tcp;;sudo ufw status
ifup|RED|Activa una interfaz de red definida en la configuración del sistema.|sudo ifup interfaz|sudo ifup eth0
alias|SHL|Crea un apodo corto para un comando largo.|alias nombre='comando'|alias ll='ls -l';;alias
export|SHL|Hace visible una variable de entorno para los programas que abras.|export NOMBRE=valor|export EDITOR=nano
env|SHL|Lista las variables de entorno o ejecuta un programa con variables nuevas.|env [comando]|env;;env BROWSER=firefox xdg-open URL
read|SHL|Lee lo que escribe el usuario y lo guarda en una variable.|read variable|read -rp 'Tu nombre: ' nombre
source|SHL|Ejecuta un archivo de configuración en la shell actual (también escrito .).|source archivo|source ~/.bashrc
type|SHL|Dice si un nombre es un comando, un apodo o una función.|type nombre|type ls;;type cd
unalias|SHL|Elimina un apodo creado con alias.|unalias nombre|unalias ll
REOF

# Nombres legibles de las categorías
declare -A CATNAME=(
  [NAV]="Navegación y archivos"
  [TXT]="Ver y buscar texto"
  [PER]="Permisos y usuarios"
  [SYS]="Procesos y sistema"
  [PKG]="Ayuda y paquetes"
  [RED]="Red y conectividad básica"
  [SHL]="Shell y atajos"
)


# Carga la tabla de referencia en un array asociativo comando -> datos
declare -A REF
for line in "${REFDATA[@]}"; do
  IFS='|' read -r cmd cat desc sint ej <<<"$line"
  REF[$cmd]="$cat|$desc|$sint|$ej"
done

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOGFILE="$DIR/.historial_quiz_linux.log"

# -----------------------------------------------------------------------------
# Utilidades
# -----------------------------------------------------------------------------
pausa() {
  if [ -t 1 ]; then read -rp "${C_DIM}[Enter para continuar]${C_RESET}" _; fi
}

normalizar() {
  local r
  r=$(printf '%s' "${1:-}" | tr 'A-Z' 'a-z' | xargs)
  case "$r" in
    v|verdadero|true|cierto|1) echo V ;;
    f|falso|false|0)            echo F ;;
    *)                          echo "" ;;
  esac
}

banner() {
  echo "${C_CYAN}"
  echo "  ╔══════════════════════════════════════════════════════╗"
  echo "  ║   Q U I Z   L I N U X   —  Verdadero / Falso          ║"
  echo "  ║   120 preguntas · introducción a GNU/Linux y red básica  ║"
  echo "  ╚══════════════════════════════════════════════════════╝"
  echo "${C_RESET}"
}

# Tarjeta explicativa de un comando (se muestra al fallar)
card() {
  local cmd="$1"
  local data="${REF[$cmd]:-}"
  [ -z "$data" ] && return
  local cat desc sint ej
  IFS='|' read -r cat desc sint ej <<<"$data"
  ej=${ej//;;/$'\n      • '}
  echo
  echo "${C_CYAN}  ┌─ COMANDO: ${C_BOLD}${cmd}${C_RESET}"
  echo "${C_CYAN}  │${C_RESET}  Categoría : ${CATNAME[$cat]:-$cat}"
  echo "${C_CYAN}  │${C_RESET}  Qué hace  : ${desc}"
  echo "${C_CYAN}  │${C_RESET}  Sintaxis  : ${sint}"
  echo "${C_CYAN}  │${C_RESET}  Ejemplos  : ${ej}"
  echo "${C_CYAN}  └──────────────────────────────────────────────────────${C_RESET}"
}

# -----------------------------------------------------------------------------
# Examen
# -----------------------------------------------------------------------------
examen() {
  local total=${#QLINES[@]}
  # Mezcla el orden de las preguntas
  local idx=() i j tmp
  for ((i = 0; i < total; i++)); do idx+=("$i"); done
  for ((i = 0; i < total; i++)); do
    j=$((RANDOM % total))
    tmp=${idx[i]}; idx[i]=${idx[j]}; idx[j]=$tmp
  done

  local aciertos=0 n=0
  local -a fallos=()
  local line resp cmd enun user u

  echo
  echo "${C_BOLD}Comienza el examen: respondé V (verdadero) o F (falso).${C_RESET}"
  echo "${C_DIM}Cuando falles verás la respuesta correcta y la tarjeta del comando.${C_RESET}"

  for i in "${idx[@]}"; do
    line=${QLINES[i]}
    IFS='|' read -r resp cmd enun <<<"$line"
    n=$((n + 1))
    echo
    echo "${C_BOLD}Pregunta $n/$total${C_RESET}  ${C_DIM}[tema: $cmd]${C_RESET}"
    echo "  ${enun}"
    while true; do
      if ! read -rp "  ¿Verdadero (V) o Falso (F)? " user; then echo; return; fi
      u=$(normalizar "$user")
      [ -n "$u" ] && break
      echo "${C_YELLOW}  Respuesta no válida: escribí V o F.${C_RESET}"
    done
    if [ "$u" = "$resp" ]; then
      aciertos=$((aciertos + 1))
      echo "${C_GREEN}  ✓ ¡Correcto!${C_RESET}"
    else
      echo "${C_RED}  ✗ Incorrecto...${C_RESET}"
      if [ "$resp" = V ]; then
        echo "${C_GREEN}  La respuesta correcta era VERDADERO.${C_RESET}"
      else
        echo "${C_GREEN}  La respuesta correcta era FALSO.${C_RESET}"
      fi
      card "$cmd"
      fallos+=("$resp|$cmd|$enun|$u")
    fi
  done

  # Resultado final
  local pct=$((aciertos * 100 / total))
  echo
  echo "${C_BOLD}═════════════════ RESULTADO ═════════════════${C_RESET}"
  echo "  Preguntas : $total"
  echo "  Aciertos  : ${C_GREEN}$aciertos${C_RESET}"
  echo "  Errores   : ${C_RED}$((total - aciertos))${C_RESET}"
  echo "  Porcentaje: ${C_BOLD}$pct%${C_RESET}"
  if [ "$pct" -ge 90 ]; then
    echo "  ${C_GREEN}Calificación: ¡Excelente! Dominas la terminal.${C_RESET}"
  elif [ "$pct" -ge 70 ]; then
    echo "  ${C_GREEN}Calificación: Muy bien. Reforzá las tarjetas falladas.${C_RESET}"
  elif [ "$pct" -ge 50 ]; then
    echo "  ${C_YELLOW}Calificación: Aprobado justo: repasá los comandos marcados en rojo.${C_RESET}"
  else
    echo "  ${C_RED}Calificación: Todavía hay camino: usá la referencia y volvé a intentarlo.${C_RESET}"
  fi
  echo "${C_BOLD}═════════════════════════════════════════════${C_RESET}"

  # Guarda el historial
  printf '%s | total=%s | aciertos=%s | errores=%s | %s%%\n' \
    "$(date '+%Y-%m-%d %H:%M')" "$total" "$aciertos" "$((total - aciertos))" "$pct" \
    >>"$LOGFILE"

  # Repaso de falladas
  if [ ${#fallos[@]} -gt 0 ]; then
    echo
    read -rp "  ¿Querés repasar las ${#fallos[@]} pregunta(s) fallada(s) ahora? (s/n): " r
    if [[ "$r" =~ ^[sSyY] ]]; then
      local f fresp fcmd fenun fusuario
      for f in "${fallos[@]}"; do
        IFS='|' read -r fresp fcmd fenun fusuario <<<"$f"
        echo
        echo "${C_CYAN}• ${fenun}${C_RESET}"
        echo "  Tu respuesta: ${C_RED}$fusuario${C_RESET} · Correcta: ${C_GREEN}$fresp${C_RESET}"
        card "$fcmd"
      done
      pausa
    fi
  fi
}

# -----------------------------------------------------------------------------
# Referencia de comandos
# -----------------------------------------------------------------------------
listar_todo() {
  local code line cmd c desc sint ej
  for code in NAV PER TXT COMP SYS RED; do
    echo
    echo "${C_BOLD}${C_BLUE}── ${CATNAME[$code]} [$code] ──${C_RESET}"
    for line in "${REFDATA[@]}"; do
      IFS='|' read -r cmd c desc sint ej <<<"$line"
      [ "$c" = "$code" ] && printf '  %-11s %s\n' "$cmd" "$desc"
    done
  done
  echo
  echo "${C_DIM}Tip: desde el menú de referencia podés buscar una palabra clave.${C_RESET}"
}

buscar() {
  local k="$1"
  [ -z "$k" ] && { echo "Ingresá una palabra clave."; return; }
  local line cmd c desc sint ej found=0
  echo
  for line in "${REFDATA[@]}"; do
    if printf '%s' "$line" | grep -qi -- "$k"; then
      IFS='|' read -r cmd c desc sint ej <<<"$line"
      printf "  ${C_CYAN}%-11s${C_RESET} %s\n" "$cmd" "$desc"
      found=1
    fi
  done
  [ "$found" -eq 0 ] && echo "${C_YELLOW}Sin resultados para '$k'.${C_RESET}"
}

listar_cat() {
  local code="$1" line cmd c desc sint ej
  if [ -z "${CATNAME[$code]:-}" ]; then
    echo "${C_YELLOW}Categoría inválida. Códigos: NAV PER TXT COMP SYS RED.${C_RESET}"
    return
  fi
  echo
  echo "${C_BOLD}${C_BLUE}── ${CATNAME[$code]} [$code] ──${C_RESET}"
  for line in "${REFDATA[@]}"; do
    IFS='|' read -r cmd c desc sint ej <<<"$line"
    if [ "$c" = "$code" ]; then
      printf '  %-11s %s\n' "$cmd" "$desc"
      echo "${C_DIM}             uso: $sint${C_RESET}"
    fi
  done
}

referencia() {
  local op k code
  while true; do
    echo
    echo "${C_BOLD}── Referencia rápida de ${#REFDATA[@]} comandos ──${C_RESET}"
    echo "  1) Ver todos los comandos agrupados por categoría"
    echo "  2) Buscar por palabra clave (ej: permiso, red, puerto, archivo)"
    echo "  3) Ver una categoría completa con sintaxis (NAV PER TXT COMP SYS RED)"
    echo "  0) Volver al menú principal"
    if ! read -rp "  Opción: " op; then echo; break; fi
    case "$op" in
      1) listar_todo; pausa ;;
      2)
        read -rp "  Palabra clave: " k || break
        buscar "$k"; pausa ;;
      3)
        read -rp "  Código de categoría: " code || break
        listar_cat "$code"; pausa ;;
      0) break ;;
      *) echo "Opción inválida." ;;
    esac
  done
}

# -----------------------------------------------------------------------------
# Historial
# -----------------------------------------------------------------------------
historial() {
  echo
  if [ -s "$LOGFILE" ]; then
    echo "${C_BOLD}── Historial de exámenes ──${C_RESET}"
    cat "$LOGFILE"
  else
    echo "${C_YELLOW}Todavía no hay exámenes registrados. ¡Iniciá el examen desde la opción 1!${C_RESET}"
  fi
  pausa
}

# -----------------------------------------------------------------------------
# Autocomprobación (--check)
# -----------------------------------------------------------------------------
if [ "${1:-}" = "--check" ]; then
  echo "Preguntas cargadas : ${#QLINES[@]}"
  echo "Comandos en referencia: ${#REFDATA[@]}"
  falt=0 cmd="" resp="" enun=""
  for line in "${QLINES[@]}"; do
    IFS='|' read -r resp cmd enun <<<"$line"
    if [ -z "${REF[$cmd]:-}" ]; then
      echo "  Falta tarjeta de referencia para: $cmd"
      falt=$((falt + 1))
    fi
  done
  [ "$falt" -eq 0 ] && echo "OK: todas las preguntas tienen su tarjeta de comando."
  exit 0
fi

# -----------------------------------------------------------------------------
# Menú principal
# -----------------------------------------------------------------------------
main() {
  local op
  while true; do
    clear 2>/dev/null || true
    banner
    echo "  ${C_BOLD}1)${C_RESET} Iniciar examen Verdadero / Falso (${#QLINES[@]} preguntas)"
    echo "  ${C_BOLD}2)${C_RESET} Referencia de comandos (${#REFDATA[@]} comandos, incluidos los de red)"
    echo "  ${C_BOLD}3)${C_RESET} Historial de resultados"
    echo "  ${C_BOLD}4)${C_RESET} Salir"
    echo
    if ! read -rp "  Elegí una opción [1-4]: " op; then echo; break; fi
    case "$op" in
      1) examen ;;
      2) referencia ;;
      3) historial ;;
      4) echo "${C_GREEN}¡Hasta la próxima! Sigue practicando la terminal.${C_RESET}"; break ;;
      *) echo "${C_YELLOW}Opción inválida, elegí 1, 2, 3 o 4.${C_RESET}"; sleep 1 ;;
    esac
  done
}

main
