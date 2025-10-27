#!/bin/bash
set -e

# Iniciar Xvfb en background
/usr/local/bin/start_xvfb.sh

# Verificar que Xvfb está corriendo
if ! ps -p $(cat /tmp/xvfb.pid) > /dev/null 2>&1; then
    echo "Error: Xvfb no se inició correctamente"
    exit 1
fi

echo "Display virtual listo en ${DISPLAY:-:99}"

# Ejecutar comando principal (Prefect worker)
exec "$@"