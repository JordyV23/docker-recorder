#!/bin/bash
VIDEO_NAME=${1:-"recording_$(date +%Y%m%d_%H%M%S).mp4"}
VIDEO_PATH="${VIDEO_FOLDER:-/videos}/${VIDEO_NAME}"
FPS=${VIDEO_FPS:-15}
echo "Iniciando grabación: ${VIDEO_PATH}"
ffmpeg -f x11grab \
    -video_size ${SCREEN_WIDTH:-1920}x${SCREEN_HEIGHT:-1080} \
    -i ${DISPLAY:-:99} \
    -codec:v libx264 \
    -preset ultrafast \
    -r ${FPS} \
    -pix_fmt yuv420p \
    "${VIDEO_PATH}" \
    > /tmp/ffmpeg.log 2>&1 &
FFMPEG_PID=$!
echo $FFMPEG_PID > /tmp/recording.pid
echo "Grabación iniciada con PID: ${FFMPEG_PID}"
echo "${VIDEO_PATH}"