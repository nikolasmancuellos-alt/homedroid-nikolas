# Plan de ejecución por bloques

Cada bloque se verifica antes de seguir; sin el sí de Nikolas no se avanza de fase.

## Bloque 0 — Repo propia (hecho en esta entrega)
- Estructura, README, docs de configuración/seguridad/mejoras, preset y scripts
  de ejemplo sin secretos.
- Aceptación: Nikolas crea la repo vacía `homedroid-nikolas`, avisa «listo»,
  AION sube el contenido y lo verifica leyéndolo de vuelta.

## Bloque 1 — Prueba liviana en equipo esencial
- APK oficial verificado (SHA256), preset Nikolas 4 GB, dashboard solo LAN,
  SSH con clave, Caddy sirviendo un juego propio, Syncthing o Mosquitto.
- Aceptación: dashboard y SSH responden en casa; juego carga por LAN; temperatura
  y batería normales en sesión de 1–3 h; desinstalación limpia probada o decidida.

## Bloque 2 — Acceso remoto seguro y proyecto propio
- Tailscale activo; Bingo 90 desplegado desde GitHub en LAN/Tailscale (prueba,
  no producción); checklist de seguridad completo.
- Aceptación: acceso desde fuera solo por Tailscale; ningún puerto abierto en el
  router; admins creados; respaldo de configs guardado fuera del teléfono.

## Bloque 3 — Casa inteligente base
- Home Assistant + Mosquitto estables; IPCam provisional si se quiere; alertas
  básicas. Preparado para eventos MQTT de Frigate (mini PC futuro).
- Aceptación: HA responde, MQTT publica/recibe, una automatización simple funciona.

## Bloque 4 — Teléfono dedicado (cuando exista)
- Migración de configs, operación 24/7 con batería protegida, respaldo semanal,
  chequeo de salud y ventana de actualización mensual.
- Aceptación: 7 días estable sin caídas por MIUI/batería; restauración de respaldo
  probada una vez.

## Bloque 5 — Mejoras de código (fork GPL, solo si hace falta)
- Español del dashboard, watchdog visible, alertas, límites de RAM; preferir
  PRs upstream. Fuente completa GPL-3.0 si se distribuye un APK modificado.
- Aceptación: parche documentado en `parches/`, build reproducible o PR enviado,
  sin romper la actualización desde releases oficiales.
