# Homedroid de Nikolas — configuración y mejoras propias

Repo personal de **configuración, documentación y parches** para usar
[Homedroid](https://github.com/sudiptacmd/homedroid) (sudiptacmd/homedroid) en casa.
No contiene código de Homedroid: el APK oficial se descarga de sus releases.

- **Licencia:** Homedroid es **GPL-3.0**. Usar el APK oficial es libre. Si algún día
  se modifica su código, el fork debe mantener GPL-3.0, publicar el código fuente
  completo y conservar los avisos de copyright. Nada de cerrar código derivado.
  Los documentos y scripts propios de esta repo se comparten bajo GPL-3.0 también,
  para que todo el conjunto sea coherente.
- **Objetivo:** servidor casero sin root, liviano y seguro: primero prueba en el
  equipo esencial (teléfono diario, temporal), después teléfono dedicado 24/7.
- **No reemplaza** el mini PC del plan Frigate (cámaras con IA): lo complementa con
  Home Assistant + MQTT + Tailscale.

## Contenido

| Ruta | Qué es |
|---|---|
| `docs/01-configuracion-esencial.md` | Configuración ideal de prueba liviana (4 GB) |
| `docs/02-configuracion-telefono-dedicado.md` | Configuración 24/7 futura |
| `docs/03-seguridad.md` | Reglas de seguridad obligatorias |
| `docs/04-mejoras.md` | Mejoras a ejecutar, priorizadas y clasificadas |
| `docs/05-plan-ejecucion.md` | Plan por bloques con criterios de aceptación |
| `config/preset-nikolas.json` | Preset de módulos y límites (ejemplo, sin secretos) |
| `config/modulos.md` | Módulos elegidos/descartados con argumentos y RAM |
| `scripts/check-salud.sh` | Chequeo de salud por SSH (ejemplo) |
| `scripts/respaldo.sh` | Respaldo de configuraciones (ejemplo, sin secretos) |
| `parches/README.md` | Cómo se guardan parches GPL si se toca código upstream |

## Paso único para publicar esta repo

Nikolas crea en GitHub una repo **vacía** llamada `homedroid-nikolas` (sin README)
y avisa «listo»; AION sube este contenido y verifica leyéndolo de vuelta.
(La integración de Muse no puede crear repos: devuelve 403.)
