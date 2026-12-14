# Seguridad — reglas obligatorias

1. **Dashboard (8800) solo en LAN o por Tailscale.** Es HTTP sin cifrar en local;
   nunca abrirlo en el router ni publicarlo con túnel sin Access delante.
   Su contraseña también abre la terminal web: tratarla como clave SSH.
2. **Alta inmediata de admins:** al instalar Jellyfin, Immich, Home Assistant, etc.,
   crear la cuenta administradora en el acto (el primero que entra se queda admin).
3. **SSH solo con clave pública.** Sin contraseñas; clave privada guardada fuera
   del teléfono y con respaldo offline.
4. **Un módulo = una puerta.** Instalar solo lo que se usa; apagar lo que no.
   MCP de asistentes apagado salvo necesidad, con su token propio.
5. **Tailscale para remoto; Cloudflare Tunnel solo para sitios públicos** con
   Cloudflare Access. Nada de port-forwarding en el router.
6. **Sin secretos en esta repo:** ni contraseñas, ni tokens, ni claves. Los
   ejemplos usan marcadores como `CAMBIAR_ESTO`.
7. **Actualizar** el APK oficial seguido (parches de seguridad) verificando SHA256;
   no instalar APKs de terceros «modificados».
8. **Red de casa de confianza:** Wi-Fi con WPA2/WPA3 y contraseña fuerte; invitados
   en red separada si el router lo permite.
9. **Datos:** lo importante (fotos, claves, configs) con copia fuera del teléfono;
   un servidor casero sin respaldo es un único punto de falla.
