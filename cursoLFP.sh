#!/bin/bash

ROJO='\033[0;31m'
VERDE='\033[0;32m'
AZUL='\033[0;34m'
NC='\033[0m'

clear
echo -e "${AZUL}=================================================${NC}"
echo -e "${AZUL}    CUESTIONARIO DE LOS 35 COMANDOS BÁSICOS      ${NC}"
echo -e "${AZUL}=================================================${NC}"
echo ""

pregunta() {
    local enunciado="$1"
    local respuesta_correcta="$2"
    local explicacion="$3"

    echo -e "${AZUL}PREGUNTA:${NC} $enunciado"
    read -p "Ingresá V para Verdadero o F para Falso: " resp

    if [[ "$resp" == "$respuesta_correcta" || "$resp" == "${respuesta_correcta,,}" ]]; then
        echo -e "${VERDE}✅ ¡Respuesta CORRECTA!${NC}"
    else
        echo -e "${ROJO}❌ Respuesta INCORRECTA${NC}"
    fi
    echo -e "\n📖 ${AZUL}EXPLICACIÓN:${NC} $explicacion"
    echo "-------------------------------------------------"
    read -p "Presioná ENTER para continuar..."
    clear
}

echo -e "${AZUL}================ GLOSARIO DE 35 COMANDOS ================${NC}"
echo "ls        -> Listar archivos y carpetas"
echo "cd        -> Cambiar de directorio"
echo "pwd       -> Mostrar la ruta actual"
echo "mkdir     -> Crear carpeta nueva"
echo "rm        -> Borrar archivos o carpetas"
echo "cp        -> Copiar archivos y carpetas"
echo "mv        -> Mover o renombrar archivos"
echo "touch     -> Crear archivos vacíos"
echo "cat       -> Mostrar contenido de un archivo"
echo "more      -> Leer archivos página por página"
echo "less      -> Leer archivos con navegación"
echo "head      -> Ver las primeras líneas de un archivo"
echo "tail      -> Ver las últimas líneas de un archivo"
echo "wc        -> Contar líneas, palabras y caracteres"
echo "sort      -> Ordenar líneas de texto"
echo "uniq      -> Eliminar líneas repetidas consecutivas"
echo "grep      -> Buscar texto dentro de archivos"
echo "find      -> Buscar archivos en el sistema"
echo "du        -> Ver uso de disco por carpeta"
echo "df        -> Ver espacio libre de discos"
echo "file      -> Identificar el tipo de archivo"
echo "chmod     -> Cambiar permisos de archivos"
echo "chown     -> Cambiar el propietario de un archivo"
echo "sudo      -> Ejecutar con permisos de administrador"
echo "su        -> Cambiar de usuario"
echo "whoami    -> Mostrar el usuario actual"
echo "hostname  -> Mostrar el nombre de la máquina"
echo "uname     -> Mostrar información del sistema"
echo "history   -> Ver el historial de comandos"
echo "clear     -> Limpiar la terminal"
echo "exit      -> Cerrar la terminal"
echo "man       -> Ver el manual de un comando"
echo "alias     -> Crear atajos de comandos"
echo "tar       -> Comprimir y descomprimir archivos"
echo "flatpak   -> Gestionar aplicaciones Flatpak"
echo "=========================================================="
echo ""
read -p "Presioná ENTER para empezar el cuestionario..."
clear

pregunta "El comando ls sirve para listar los archivos de una carpeta" "V" "ls viene de list. Al escribirlo en la terminal se muestran todos los archivos y carpetas del directorio actual. Con ls -la también se ven los archivos ocultos y los permisos."

pregunta "El comando cd sirve para borrar carpetas" "F" "cd significa change directory y sirve para cambiar de carpeta. Para borrar se usa rm. Por ejemplo cd Documentos te lleva a la carpeta Documentos, mientras que rm -rf carpeta borra una carpeta."

pregunta "pwd muestra la ruta completa donde estás parado" "V" "pwd = print working directory. Es muy útil cuando te perdés entre carpetas y querés saber exactamente en qué parte del sistema te encontrás."

pregunta "mkdir crea una carpeta nueva" "V" "mkdir viene de make directory. Si escribís mkdir fotos se crea una carpeta llamada fotos en el lugar donde estés."

pregunta "rm sirve para borrar archivos y carpetas" "V" "rm = remove. Para borrar un archivo es rm archivo.txt y para borrar una carpeta con todo su contenido se usa rm -rf carpeta."

pregunta "cp copia archivos y mv mueve o renombra" "V" "cp documento.txt copia.txt crea una copia. mv viejo.txt nuevo.txt lo renombra y mv archivo /home/usuario lo mueve de lugar."

pregunta "touch sirve para abrir un archivo de texto" "F" "touch crea un archivo vacío nuevo. Para abrir o leer el contenido se usa cat, less o un editor como nano."

pregunta "cat muestra el contenido completo de un archivo en la terminal" "V" "cat = concatenate. Es el comando más sencillo para ver todo lo que tiene un archivo de texto directamente en la consola."

pregunta "less permite leer archivos navegando hacia arriba y hacia abajo" "V" "less es más cómodo que more porque podés subir y bajar por el archivo con las flechas, la barra espaciadora o la tecla q para salir."

pregunta "head muestra las primeras líneas de un archivo" "V" "Por defecto muestra las primeras 10 líneas. Con head -n 5 archivo.txt se pueden ver solo las primeras 5 líneas."

pregunta "tail muestra las últimas líneas de un archivo" "V" "Muy usado para ver registros o logs del sistema. Con tail -f archivo se puede ver en tiempo real lo que se va agregando."

pregunta "wc cuenta líneas, palabras y caracteres de un archivo" "V" "wc = word count. Por ejemplo wc archivo.txt devuelve tres números: cantidad de líneas, palabras y caracteres."

pregunta "sort ordena alfabéticamente las líneas de un texto" "V" "Si tenés un listado desordenado, sort lo reorganiza automáticamente. Se puede combinar con otros comandos usando el símbolo |."

pregunta "uniq elimina líneas repetidas consecutivas" "V" "uniq solo borra repeticiones si están una al lado de la otra, por eso se suele usar junto con sort: sort lista.txt | uniq."

pregunta "grep busca palabras o frases dentro de archivos" "V" "grep es uno de los comandos más útiles. Por ejemplo grep error log.txt busca la palabra error dentro del archivo log.txt."

pregunta "find busca archivos en todo el sistema" "V" "Con find /home -name foto.jpg el sistema recorre las carpetas buscando ese archivo. Es mucho más potente que ls para búsquedas profundas."

pregunta "du muestra cuánto espacio ocupan las carpetas" "V" "du = disk usage. Sirve para saber qué carpetas pesan más en el disco. Con du -sh se ve el tamaño resumido."

pregunta "df muestra el espacio libre de los discos" "V" "df = disk free. Te informa cuánto espacio queda en cada partición o unidad de almacenamiento montada."

pregunta "file identifica de qué tipo es un archivo" "V" "A veces un archivo no tiene extensión y no sabés qué es. Con file archivo el sistema te dice si es imagen, texto, ejecutable, etc."

pregunta "chmod cambia los permisos de un archivo" "V" "chmod permite definir quién puede leer, escribir o ejecutar un archivo. Por ejemplo chmod +x script.sh lo convierte en ejecutable."

pregunta "chown cambia el propietario de un archivo" "V" "chown = change owner. Sirve para asignar un archivo o carpeta a otro usuario del sistema, generalmente se usa con sudo."

pregunta "sudo sirve para ejecutar comandos con permisos de administrador" "V" "Muchas acciones como instalar programas o modificar archivos del sistema requieren sudo, por ejemplo sudo apt install firefox."

pregunta "su cambia completamente a otro usuario" "V" "A diferencia de sudo, su abre una sesión nueva como otro usuario. Si escribís su root pasás a ser el usuario administrador."

pregunta "whoami muestra el nombre del usuario que estás usando ahora" "V" "Es un comando muy sencillo: al escribirlo, la terminal te responde con tu nombre de usuario actual."

pregunta "hostname muestra el nombre de tu computadora" "V" "Cada máquina Linux tiene un nombre. Con hostname lo podés ver y en algunos casos también modificarlo."

pregunta "uname muestra información del núcleo del sistema" "V" "Con uname -a se ven datos completos como la versión del kernel, la arquitectura y el tipo de sistema operativo."

pregunta "history muestra todos los comandos que escribiste antes" "V" "La terminal guarda un historial. Con history podés ver todo lo que escribiste y repetir comandos con !número."

pregunta "clear borra todo lo que hay en la pantalla de la terminal" "V" "Es como limpiar el pizarrón. Después de escribir clear, la consola queda vacía para empezar de nuevo."

pregunta "exit cierra la terminal o la sesión actual" "V" "Al escribir exit se cierra la ventana de la terminal o se sale de una sesión de usuario que habías abierto con su."

pregunta "man abre el manual oficial de cada comando" "V" "man = manual. Si no sabés usar un comando, escribí man ls y se abre toda la documentación oficial."

pregunta "alias sirve para crear atajos personalizados" "V" "Por ejemplo alias ll='ls -la' hace que al escribir ll se ejecute automáticamente ls -la."

pregunta "tar sirve para comprimir y descomprimir archivos" "V" "tar es uno de los formatos más usados en Linux. Para comprimir: tar -cvf archivo.tar carpeta. Para descomprimir: tar -xvf archivo.tar."

pregunta "flatpak install sirve para instalar aplicaciones Flatpak" "V" "Primero hay que agregar el repositorio flathub y después se instalan las apps con flatpak install flathub nombre.aplicacion."

pregunta "flatpak uninstall sirve para eliminar aplicaciones Flatpak" "V" "Con flatpak uninstall nombre.aplicacion se desinstala la app. Si querés borrar también sus datos, agregá --delete-data."

echo -e "${VERDE}=================================================${NC}"
echo -e "${VERDE}          🎉 CUESTIONARIO FINALIZADO             ${NC}"
echo -e "${VERDE}=================================================${NC}"
