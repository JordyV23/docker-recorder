FROM prefecthq/prefect:2-python3.11

USER root
ENV PREFECT_API_URL="http://host.docker.internal:4200/api"

# Instalar dependencias del sistema
RUN apt-get update && apt-get install -y \
    wget \
    gnupg \
    xvfb \
    ffmpeg \
    fluxbox \
    chromium \
    chromium-driver \
    procps \
    && rm -rf /var/lib/apt/lists/*

# Crear directorios
RUN mkdir -p /videos /tmp/recordings && chmod 777 /videos /tmp/recordings

# Instalar dependencias Python
RUN pip install --no-cache-dir \
    selenium \
    robotframework \
    robotframework-seleniumlibrary \
    python-dotenv

# Copiar scripts
COPY start_xvfb.sh /usr/local/bin/start_xvfb.sh
COPY start_recording.sh /usr/local/bin/start_recording.sh
COPY stop_recording.sh /usr/local/bin/stop_recording.sh
COPY entrypoint.sh /entrypoint.sh

# Copiar el archivo de prueba de Robot Framework al WORKDIR
COPY test.robot /opt/prefect/test.robot

# Dar permisos de ejecución
RUN chmod +x /usr/local/bin/start_xvfb.sh \
             /usr/local/bin/start_recording.sh \
             /usr/local/bin/stop_recording.sh \
             /entrypoint.sh

# Variables de entorno
ENV DISPLAY=:99
ENV SCREEN_WIDTH=1920
ENV SCREEN_HEIGHT=1080
ENV VIDEO_FOLDER=/videos
ENV VIDEO_FPS=15

WORKDIR /opt/prefect

ENTRYPOINT ["/entrypoint.sh"]
CMD ["prefect", "worker", "start", "--pool", "default-pool"]
