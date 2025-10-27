#!/bin/bash
if [ -f /tmp/recording.pid ]; then
    FFMPEG_PID=$(cat /tmp/recording.pid)
    echo "Deteniendo grabación (PID: ${FFMPEG_PID})..."
    kill -INT $FFMPEG_PID 2>/dev/null || true
    sleep 3
    kill -9 $FFMPEG_PID 2>/dev/null || true
    rm -f /tmp/recording.pid
    echo "Grabación detenida"
else
    echo "No hay grabación activa"
fi