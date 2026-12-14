# Módulos: elegidos y descartados

RAM según README upstream (2026-12-14): base ~75 MB; SSH ~10; Caddy 40–60;
Tailscale 40–80; Jellyfin 200–450; Home Assistant 300–500; Immich 0,8–1,5 GB;
n8n 400–650; IA local = modelo + 0,3–1 GB.

## Elegidos para Nikolas
- **Dashboard + SSH + Caddy:** núcleo mínimo útil y liviano.
- **Syncthing:** archivos sin nube; Vaultwarden opcional para claves.
- **Mosquitto + Home Assistant:** cerebro de casa y puente MQTT para Frigate.
- **Tailscale:** remoto cifrado sin abrir puertos.
- **Jellyfin directo:** medios en casa sin transcodificar fuerte.
- **Deploy GitHub:** Bingo 90 y juegos propios en LAN/túnel para pruebas.

## Descartados (con motivo)
- **Immich / llama.cpp en 4 GB:** piden 6 GB; en dedicado sí, de a uno.
- **n8n junto a otros:** RAM alta; solo si un flujo concreto lo justifica.
- **Stack *arr completo:** muchos servicios simultáneos para un teléfono.
- **Stalwart (correo):** reputación/IP residencial y spam; no en casa.
- **Repetidor Wi-Fi / cluster:** inestable o innecesario para un solo equipo.
- **Minecraft multi:** CPU/RAM y exposición; no es el objetivo.
- **MCP asistentes:** apagado por defecto; encender solo con token y necesidad.
