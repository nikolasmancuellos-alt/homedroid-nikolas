#!/bin/sh
# Ejemplo de chequeo de salud por SSH. Ajustar host/puerto; sin secretos acá.
# Uso: ./check-salud.sh usuario@IP_DEL_TELEFONO
set -eu
HOST="${1:?Uso: check-salud.sh usuario@ip}"
ssh -p 8022 "$HOST" '
  echo "== fecha =="; date
  echo "== memoria =="; free -m 2>/dev/null || cat /proc/meminfo | head -5
  echo "== disco =="; df -h | head -10
  echo "== carga =="; uptime
'
echo "Revisar además en el dashboard: módulos caídos, temperatura, batería y versión."
