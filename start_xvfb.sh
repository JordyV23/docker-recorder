#!/bin/bash
echo "Iniciando Xvfb..."
Xvfb :99 -screen 0 ${SCREEN_WIDTH:-1920}x${SCREEN_HEIGHT:-1080}x24 -ac +extension GLX +render -noreset &
export XVFB_PID=$!
echo $XVFB_PID > /tmp/xvfb.pid
sleep 2
fluxbox -display :99 &
echo "Xvfb iniciado con PID: $XVFB_PID"