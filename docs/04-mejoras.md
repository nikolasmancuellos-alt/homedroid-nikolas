# Mejoras a ejecutar — priorizadas, respetando GPL-3.0

Regla: Homedroid es GPL-3.0. Configurar y documentar no toca su código.
Si se modifica código upstream, el fork publica fuente completa bajo GPL-3.0
con avisos de copyright; los parches se guardan en `parches/` con su origen.
Nunca copiar su código en un proyecto cerrado (regla del estudio).

## A. Sin tocar código (configuración y docs) — hacer ya

1. **Preset «Nikolas» liviano** (`config/preset-nikolas.json`): módulos y límites
   para 4 GB y para teléfono dedicado; lista de descartados con motivo.
2. **Guías en español** de instalación, MIUI/batería, Tailscale y seguridad
   (esta repo). El dashboard upstream es mayormente en inglés.
3. **Checklist de alta segura** por módulo (admin inmediato, puertos, exposición).
4. **Deploy de proyectos propios:** receta Bingo 90 (Node, puerto, auto-deploy
   desde GitHub) en LAN/Tailscale para pruebas; juegos web por Caddy.
5. **Integración casa:** Home Assistant + Mosquitto listos para recibir eventos
   MQTT de Frigate cuando exista el mini PC; IPCam como cámara provisional.
6. **Rutina de respaldo/actualización** documentada con scripts de ejemplo.

## B. Parches chicos (fork GPL, cambios acotados) — tras la prueba

1. **Traducción al español** del dashboard (cadenas de texto; aporte upstream
   posible vía PR, lo que además reduce mantenimiento propio).
2. **Límites de RAM por módulo** visibles en el panel y aviso antes de instalar
   un módulo que excede la RAM libre (evita el «instalé todo y se cayó»).
3. **Watchdog visible:** estado de reinicios, último fallo y botón de reinicio
   por módulo; alerta si un módulo reinicia en bucle.
4. **Alertas** por Home Assistant/MQTT o notificación local: módulo caído,
   temperatura alta, batería baja/hinchada (voltaje), disco lleno.
5. **Modo «teléfono diario»:** horario de servidor (encender/apagar por horas),
   pausa automática con batería baja o llamada/juego en curso.
6. **Preset importable** en la app (un toque aplica el preset Nikolas).

## C. Cambios grandes (solo con teléfono dedicado y tiempo) — evaluar

1. Panel propio en español como capa sobre la API/dashboard existente.
2. Copias de seguridad automáticas cifradas a Syncthing/nube propia con
   restauración guiada.
3. Métricas históricas (RAM, temperatura, uptime) con gráficos livianos.
4. Integración profunda Frigate↔Home Assistant (eventos, miniaturas, avisos)
   cuando el mini PC exista; Homedroid no corre Frigate.
5. Contribuir módulos o correcciones upstream en vez de mantener fork divergente:
   cada parche propio es deuda en cada release (ritmo de releases altísimo).

## Prioridad recomendada

A1–A6 ahora (esta repo) → prueba liviana en equipo → B1/B3/B4 si la prueba
convence → teléfono dedicado → C según necesidad real, prefiriendo PRs upstream.
