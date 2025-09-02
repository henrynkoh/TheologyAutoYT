# 🚀 TheologyAutoYT Real Setup Guide

## 🔑 Step 1: Get Your API Keys

### OpenAI API Key
1. Go to [OpenAI Platform](https://platform.openai.com/)
2. Sign up/Login
3. Go to "API Keys" → "Create new secret key"
4. Copy the key (starts with `sk-`)

### Azure Speech Service
1. Go to [Azure Portal](https://portal.azure.com/)
2. Create "Speech service" resource
3. Choose "Korea Central" region
4. Get the key from "Keys and Endpoint"

### YouTube API
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create project or select existing
3. Enable "YouTube Data API v3"
4. Create OAuth 2.0 credentials
5. Download `client_secret.json`

## ⚙️ Step 2: Configure Environment

Edit your `.env` file:

```bash
# OpenAI
OPENAI_API_KEY=sk-your-key-here

# Azure Speech
AZURE_SPEECH_KEY=your-azure-key
AZURE_SPEECH_REGION=koreacentral

# YouTube
YT_CLIENT_ID=your-client-id
YT_CLIENT_SECRET=your-client-secret
YT_REFRESH_TOKEN=your-refresh-token
```

## 🐳 Step 3: Build Docker Image

```bash
docker build -t theology_autoyt:latest .
```

## 🚀 Step 4: Run Your First Video

```bash
docker run --rm --name theology_run \
 --env-file .env \
 -e PURPOSE="성경의 기본 구조와 하나님의 구원 계획에 대해 간단히 설명" \
 -v "$(pwd)/input":/app/input \
 -v "$(pwd)/output":/app/output \
 -v "$(pwd)/data":/app/data \
 -v "$(pwd)/logs":/app/logs \
 theology_autoyt:latest python auto_youtube.py
```

## 📁 Step 5: Check Results

Your video will be in the `output/` folder:
- `master.wav` - Final audio
- `video.mp4` - Complete video with subtitles
- `thumbnail.jpg` - Video thumbnail
- `youtube_url.txt` - Uploaded video URL

## 🎯 What Happens Next?

1. **AI generates** complete script, subtitles, and SSML
2. **Azure creates** natural Korean voice-over
3. **FFmpeg processes** audio to broadcast quality
4. **Video renders** with embedded subtitles
5. **Thumbnail generates** automatically
6. **YouTube uploads** with complete metadata

## ⏰ Expected Timeline

- **Total time**: 20-38 minutes
- **Time saved**: 90%+ (from 17-26 hours)
- **Quality**: Professional broadcast standard

## 🆘 Need Help?

- Check logs in `logs/run.log`
- Verify API keys are correct
- Ensure Docker is running
- Check internet connection

## 🎉 Success!

You now have a fully automated theological content creation pipeline!
