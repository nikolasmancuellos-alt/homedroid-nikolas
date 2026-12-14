# Configuración — Teléfono dedicado 24/7 (futuro)

Cuando haya un teléfono de repuesto (usado, 6 GB RAM ideal, arm64, Android 11+),
Homedroid pasa a servidor permanente y el equipo vuelve a ser solo teléfono.

## Hardware y ubicación

- Teléfono dedicado enchufado, ventilado, lejos de sol y humedad; sin funda.
- Batería: límite de carga 80 % si el equipo lo permite, o enchufe inteligente con
  «Battery guard»; revisar hinchazón cada mes. Si la batería se hincha: retirar.
- Wi-Fi fuerte en el punto de instalación; IP reservada por DHCP; nombre fijo.
- Almacenamiento: microSD solo para medios; datos de servicios en memoria interna
  (la SD se desgasta y es lenta). Logs solo en memoria si la opción existe.

## Módulos permanentes recomendados

Base: Dashboard, SSH, Caddy, Tailscale, Mosquitto, Syncthing.
Casa: Home Assistant Core + Mosquitto (cerebro para cuando llegue Frigate en el
mini PC: Frigate publica eventos por MQTT, Home Assistant reacciona).
Medios según RAM: Jellyfin (direct play) y, con 6 GB, Immich sin ML.
Utilidades: Vaultwarden, AdGuard Home (DNS de la casa, con DNS de respaldo en el
router para no dejar sin internet a la familia si el teléfono se apaga).
Proyectos propios: deploy desde GitHub (Bingo 90 en LAN/túnel para pruebas;
producción pública sigue en Render o similar hasta validar estabilidad).

## Operación

- Arranque automático al encender activado; watchdog del supervisor con backoff.
- Chequeo semanal de salud (`scripts/check-salud.sh`): RAM, temperatura, disco,
  módulos caídos, versión disponible.
- Respaldo semanal de configuraciones a otro equipo (Syncthing o copia manual);
  probar restaurar una vez antes de confiar.
- Actualizaciones: ventana mensual, con respaldo previo y verificación posterior.
- Alertas: Home Assistant avisa si un módulo cae o la batería/temperatura se sale
  de rango (mejora prioritaria, ver `04-mejoras.md`).
