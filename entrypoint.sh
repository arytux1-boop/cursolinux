#!/bin/bash
# entrypoint.sh — se ejecuta cuando un alumno abre la terminal en el navegador.
# 1) Lanza tu menú/curso (cursoLFP.sh).
# 2) Cuando el menú termina, deja un bash normal por si quiere seguir probando comandos.

cd /root

if [ -f /root/cursoLFP.sh ]; then
  bash /root/cursoLFP.sh
fi

exec bash
