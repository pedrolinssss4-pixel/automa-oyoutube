# Base image
FROM n8nio/n8n:latest

# Switch to root to install packages
USER root

# Install Python, pip, ffmpeg and yt-dlp
RUN apk --no-cache add python3 py3-pip ffmpeg && \
    pip3 install yt-dlp --break-system-packages

# Switch back to default user
USER node
