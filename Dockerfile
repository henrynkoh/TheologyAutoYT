FROM python:3.11-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    fonts-noto-cjk \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# 파이썬 라이브러리
RUN pip install --no-cache-dir \
    requests \
    python-dotenv \
    pillow \
    google-api-python-client \
    google-auth-oauthlib \
    google-auth

WORKDIR /app
COPY auto_youtube.py /app/auto_youtube.py

# 런타임 디렉터리
RUN mkdir -p /app/input /app/output /app/data /app/logs
