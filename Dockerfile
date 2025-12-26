# Usa a imagem base do n8n (Debian)
FROM n8nio/n8n:latest

# Muda para root para instalar as ferramentas
USER root

# Atualiza e instala Python, pip, ffmpeg e yt-dlp usando comandos Debian (apt)
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    ffmpeg && \
    pip3 install yt-dlp --break-system-packages --root-user-action=ignore

# Volta para o usuário padrão do n8n
USER node
