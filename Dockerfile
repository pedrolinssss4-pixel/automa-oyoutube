# Use a imagem oficial do n8n como base
FROM n8nio/n8n:latest

# Mude para o usuário root para instalar pacotes
USER root

# Instale o Python, pip, ffmpeg e outras dependências.
# Em seguida, use o pip para instalar o yt-dlp.
# O 'apk --no-cache add' é para sistemas Alpine (padrão do n8n).
RUN apk --no-cache add python3 py3-pip ffmpeg && \
    pip3 install yt-dlp

# Volte para o usuário padrão do n8n para segurança
USER node        

