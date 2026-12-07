# cursoLFP.sh en Railway — terminal web paso a paso

Repositorio mínimo para alojar tu script `cursoLFP.sh` en GitHub y desplegarlo
como una **terminal accesible por link público** en Railway. El alumno abre la
URL, ve tu menú de bash directamente en el navegador, y no instala nada.

```
cursoLFP-railway/
├── Dockerfile        # Imagen con ttyd (terminal web) + bash
├── entrypoint.sh     # Lanza cursoLFP.sh al abrir la terminal y luego deja bash
├── cursoLFP.sh       # ⚠ DEMO: reemplazalo por tu script real (mismo nombre)
├── .dockerignore
└── .gitignore
```

Cómo funciona: la imagen oficial `tsl0922/ttyd` expone bash por web; el
`entrypoint.sh` ejecuta tu script cuando entra cada usuario y, al cerrar el
menú, lo deja en una shell Linux normal<RichMediaReference>["https://raw.githubusercontent.com/tsl0922/ttyd/main/Dockerfile","https://hysenlabs.com/projects/tsl0922-ttyd"]</RichMediaReference>.

---

## Paso 0 — Reemplazar el script demo (1 minuto)

1. Abrí `cursoLFP.sh` de esta carpeta y sustituí su contenido por tu script real
   (conservá el nombre **cursoLFP.sh**).
2. Regla importante: al final del menú no uses `exit`; usá `break`/`return`,
   así el entrypoint puede caer al shell después de cerrar el curso.
3. (Opcional, solo si tenés Docker local) probá antes de subir:

```bash
docker build -t cursolfp .
docker run -p 7681:7681 -e PORT=7681 cursolfp
# Abrir http://localhost:7681
```

---

## Paso 1 — Subir el proyecto a GitHub

1. Entrá en https://github.com → **New repository**.
2. Nombre: `curso-lfp` (el que prefieras), **Private** o **Public**,
   y **no** marques las opciones de agregar README/license (dejar el repo vacío).
3. Crear copiando la URL que muestra, por ejemplo:
   `https://github.com/TU-USUARIO/curso-lfp.git`

Desde la carpeta del proyecto:

```bash
git init
git add .
git commit -m "Curso LFP: terminal web en Railway"
git branch -M main
git remote add origin https://github.com/TU-USUARIO/curso-lfp.git
git push -u origin main
```

> Sin Git instalado: en la web del repo usá **Add file → Upload files** y
> arrastrá los 5 archivos de la carpeta (el `Dockerfile` y `cursoLFP.sh` son
> obligatorios).

Verificá en github.com que aparezcan `Dockerfile` y `cursoLFP.sh`.

---

## Paso 2 — Desplegar en Railway

1. Entrá en https://railway.app e iniciá sesión con **Sign in with GitHub**.
2. **New Project → Deploy from GitHub repo**.
3. La primera vez autorizá el acceso a tus repos y seleccioná `curso-lfp`.
4. Railway detecta el `Dockerfile` solo: pestaña **Deployments** → el build
   empieza automáticamente. Esperá hasta ver estado **Success**.
5. No necesitás escribir comandos de build ni configurar un puerto: Railway
   inyecta la variable `PORT` y el `Dockerfile` ya la usa.

## Paso 3 — (Recomendado) Poner usuario y contraseña

La terminal es un shell Linux: si queda sin clave, cualquiera con el link
puede usarla. En el servicio de Railway → pestaña **Variables** → añadí:

| Variable | Valor de ejemplo |
|---|---|
| `TTYD_USER` | `alumno` |
| `TTYD_PASS` | una clave larga y única |

Guardá y dejá que se haga el redeploy automático. Si no ponés estas
variables, la terminal abre sin contraseña (solo recomendado para pruebas).

## Paso 4 — Generar el link público

1. Servicio → **Settings → Networking**.
2. **Generate Domain**. Railway crea una URL tipo:
   `https://curso-lfp-production.up.railway.app`
3. Abrila en el navegador: si pusiste credenciales, ingresa usuario/clave;
   debería aparecer tu menú de `cursoLFP.sh`.

## Paso 5 — Compartir el link

Poné la URL donde quieras (tienda, Gumroad, redes, perfil):

- **Botón/enlace directo (el más compatible):**

```html
<a href="https://curso-lfp-production.up.railway.app/" target="_blank" rel="noopener"
   style="display:inline-block;padding:12px 22px;background:#3d6bd8;color:#fff;
          border-radius:10px;text-decoration:none;font-weight:600;">
  Abrir terminal del curso LFP
</a>
```

- **Iframe embebido (solo si la plataforma lo permite):**

```html
<iframe src="https://curso-lfp-production.up.railway.app/"
        style="width:100%;height:600px;border:1px solid #ccc;border-radius:12px;"
        title="Terminal del curso LFP"></iframe>
```

Si la página embebida sale en blanco, el tema/plataforma bloquea iframes:
usá el botón/enlace de arriba, que funciona en todos lados.

---

## Actualizar el curso

Cambiás `cursoLFP.sh` y subís:

```bash
git add cursoLFP.sh
git commit -m "Actualiza el menú del curso"
git push
```

Railway reconstruye y despliega solo, en ~1 minuto.

## Notas importantes

- **El contenedor es efímero:** los archivos que cree un alumno desaparecen
  cuando se reinicia el servicio (normal en Railway). Para un curso de
  práctica está bien; si necesitas persistencia, se agrega un Volumen en
  Settings → Volumes sobre `/root`.
- **Se ejecuta como root dentro del contenedor** (la imagen oficial lo hace);
  el aislamiento es el contenedor, por eso la contraseña del Paso 3 es clave.
- **Plan gratuito:** Railway tiene horas/mes limitadas; al crecer, revisá el
  costo en Usage. El shell siempre escucha en `0.0.0.0` y el `PORT` de Railway.

## Problemas frecuentes

| Síntoma | Solución |
|---|---|
| Deploy en **Failed** | Pestaña Deployments → View Logs; casi siempre es un error de sintaxis en `cursoLFP.sh`. Probá el script localmente con `bash cursoLFP.sh`. |
| La URL abre pero no el menú | Revisá que el archivo se llena exactamente `cursoLFP.sh` y quedó en la raíz del repo (no dentro de una subcarpeta). |
| Pide usuario/clave y no los sé | Revisá Variables: ahí están `TTYD_USER` y `TTYD_PASS`. |
| El menú se cierra y vuelve solo al menú | No uses `exit` en el script; reemplazalo por `break`. |
| La terminal carga lentamente la primera vez | El build/arranque tarda unos segundos; recargá la página. |
