# Use the same n8n version you’re on
FROM n8nio/n8n:1.108.1

# Become root to install packages
USER root

# Install ffmpeg and download yt-dlp
RUN apt-get update \
 && apt-get install -y --no-install-recommends curl ffmpeg ca-certificates \
 && curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp \
      -o /usr/local/bin/yt-dlp \
 && chmod a+rx /usr/local/bin/yt-dlp \
 && apt-get clean && rm -rf /var/lib/apt/lists/*

# Back to standard n8n user
USER node
