# Dockerfile — cursoLFP.sh en terminal web (ttyd) sobre Railway
# Imagen oficial tsl0922/ttyd: Ubuntu + ttyd + bash, terminal en el navegador.

FROM tsl0922/ttyd:latest

# Tu script y el lanzador que lo ejecuta al abrir la terminal
COPY cursoLFP.sh /root/cursoLFP.sh
COPY entrypoint.sh /root/entrypoint.sh

RUN chmod +x /root/cursoLFP.sh /root/entrypoint.sh

WORKDIR /root

# Railway inyecta la variable PORT.
# Autenticación opcional: si defines TTYD_USER y TTYD_PASS en Railway,
# la terminal pide usuario/clave; si no las defines, queda abierta.
ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["sh", "-c", "ttyd -W -i 0.0.0.0 -p ${PORT:-7681} ${TTYD_USER:+-c $TTYD_USER:$TTYD_PASS} /root/entrypoint.sh"]
