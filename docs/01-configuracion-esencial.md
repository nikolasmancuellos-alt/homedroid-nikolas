# Configuración ideal — Prueba liviana en equipo esencial (4 GB, teléfono diario)

Meta: probar «mi propio servidor» gratis, sin dañar el uso diario ni la batería.
Duración de prueba sugerida: sesiones cortas (1–3 h), no 24/7.

## Instalación

1. Descargar APK oficial arm64 de la release vigente (1.3.0 al 2026-12-14) desde
   GitHub Releases y verificar SHA256 contra `SHA256SUMS` antes de instalar.
2. Instalar, tocar «Start server», abrir el dashboard solo desde la red de casa.
3. **Alta inmediata:** cambiar/guardar la contraseña del dashboard y crear el admin
   de cada módulo apenas se instala (varios dejan entrar al primero que llega).

## Módulos de la prueba (3–5 livianos, ~350–600 MB RAM total)

| Módulo | RAM aprox. | Para qué |
|---|---|---|
| Dashboard (8800) | ~75 MB (base) | Panel de control, solo LAN |
| SSH/SFTP (8022) | ~10 MB | Administración con clave pública |
| Caddy (8080) | 40–60 MB | Servir juegos web y sitios propios en LAN |
| Syncthing | liviano | Sincronizar archivos sin nube |
| Mosquitto MQTT (18830) | liviano | Base del plan casa/Frigate |

Opcional según interés, de a uno: Vaultwarden (claves), AdGuard Home (DNS 1053),
Home Assistant Core (300–500 MB, solo si se apaga lo demás), Jellyfin (200–450 MB,
solo reproducción directa).

**Descartados en el equipo diario:** Immich y llama.cpp (piden 6 GB), n8n junto a
otros (400–650 MB), Minecraft multi-jugador, stack *arr completo, Stalwart correo
(exponer correo en casa = spam y bloqueos), repetidor Wi-Fi (inestable), cluster.

## Batería y MIUI

- Eximir Homedroid del ahorro de batería; en MIUI: «Sin restricciones» en batería,
  inicio automático activado, bloquear la app en recientes (candado).
- Seguir la guía de límite de procesos de Android 12+ si aplica.
- No dejarlo enchufado permanente: cargar entre 40–80 %, ventilación, sin funda
  gruesa durante la prueba; si calienta, parar.
- Apagar el servidor al terminar la sesión: es una prueba, no un servicio.

## Red y acceso

- IP reservada por DHCP en el router para el equipo (misma IP siempre en casa).
- Dashboard **solo LAN**; nunca abrir el puerto 8800 en el router.
- Acceso fuera de casa solo por **Tailscale** (sin abrir puertos, cifrado).
  Cloudflare Tunnel solo para un sitio público concreto y con Cloudflare Access
  delante; nunca para el dashboard.
- SSH solo con clave pública; guardar la clave privada fuera del teléfono.

## Respaldo y actualización

- Antes de actualizar: anotar versión, exportar/respaldar configs de módulos
  (`scripts/respaldo.sh` como guía) y verificar que el APK nuevo es oficial.
- Actualizar seguido (proyecto joven, parches de seguridad frecuentes), pero de a
  una versión y probando que el dashboard y SSH vuelven.
- Desinstalación limpia si la prueba no convence: apagar servidor, desinstalar,
  borrar datos; no queda nada en el router si no se abrieron puertos.
