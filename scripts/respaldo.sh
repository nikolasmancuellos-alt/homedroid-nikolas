#!/bin/sh
# Ejemplo de respaldo de configuraciones propias (no incluye secretos del servidor).
# Copia esta repo de configuración a una carpeta con fecha fuera del teléfono.
set -eu
ORIGEN="${1:-.}"
DESTINO="${2:-$HOME/respaldos-homedroid}"
FECHA="$(date +%Y-%m-%d-%H%M)"
mkdir -p "$DESTINO"
tar --exclude='.git' -czf "$DESTINO/homedroid-config-$FECHA.tar.gz" -C "$ORIGEN" .
echo "Respaldo creado: $DESTINO/homedroid-config-$FECHA.tar.gz"
echo "Recordatorio: respaldar también, por separado y cifrado, claves SSH y admins."
