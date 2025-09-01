#!/bin/bash
set -euo pipefail

echo "TheologyAutoYT 프로젝트 부트스트랩 시작..."

# 1) 프로젝트 생성
PROJECT_DIR="TheologyAutoYT"
mkdir -p "$PROJECT_DIR"/{input,output,data,logs}
mkdir -p "$PROJECT_DIR"/input/{bgm,images}

# 2) .env.sample 작성
cat > "$PROJECT_DIR/.env.sample" << 'ENVEOF'
===== LLM (텍스트 생성) =====
OPENAI_API_KEY=
LLM_MODEL=gpt-4o-mini # 필요시 gpt-4o, gpt-4.1 등으로 교체

===== Azure Speech (TTS) =====
AZURE_SPEECH_KEY=
AZURE_SPEECH_REGION=koreacentral
TTS_VOICE=ko-KR-InJoonNeural

===== YouTube OAuth =====
# 방법 A) refresh token 직접 사용
YT_CLIENT_ID=
YT_CLIENT_SECRET=
YT_REFRESH_TOKEN=

# 방법 B) client_secret.json 파일(프로젝트 루트)에 두고 --authonly로 refresh token 발급 후 위에 채우기

===== 제작 파라미터 =====
TARGET_DURATION_SECONDS=3010 # 50분 10초
VO_LUFS=-23
MASTER_LUFS=-14
MASTER_TP=-1
FRAME_RATE=30
RESOLUTION=1280x720
FONT_FAMILY=NotoSansCJKkr
BGM_PATH=input/bgm/bgm.mp3 # 없으면 무시됨
TITLE_PREFIX=[신학익스플레이너]
ENVEOF

# 3) Dockerfile 작성
cat > "$PROJECT_DIR/Dockerfile" << 'DOCKEREOF'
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
DOCKEREOF

# 4) 오케스트레이터 파이썬 스크립트 작성
cat > "$PROJECT_DIR/auto_youtube.py" << 'PYEOF'
import os, json, re, time, base64, subprocess, sys, pathlib, textwrap
from datetime import timedelta
from urllib.parse import urlencode
import requests
from dotenv import load_dotenv
from PIL import Image, ImageDraw, ImageFont

# ---------- 환경 ----------
ROOT = pathlib.Path(__file__).parent
INPUT = ROOT / "input"
OUTPUT = ROOT / "output"
DATA = ROOT / "data"
LOGS = ROOT / "logs"

load_dotenv(ROOT / ".env" if (ROOT / ".env").exists() else None)

OPENAI_API_KEY = os.getenv("OPENAI_API_KEY","")
LLM_MODEL = os.getenv("LLM_MODEL", "gpt-4o-mini")

AZURE_SPEECH_KEY = os.getenv("AZURE_SPEECH_KEY","")
AZURE_SPEECH_REGION = os.getenv("AZURE_SPEECH_REGION","koreacentral")
TTS_VOICE = os.getenv("TTS_VOICE","ko-KR-InJoonNeural")

YT_CLIENT_ID = os.getenv("YT_CLIENT_ID","")
YT_CLIENT_SECRET = os.getenv("YT_CLIENT_SECRET","")
YT_REFRESH_TOKEN = os.getenv("YT_REFRESH_TOKEN","")

TARGET_DURATION_SECONDS = int(os.getenv("TARGET_DURATION_SECONDS","3010"))
VO_LUFS = os.getenv("VO_LUFS","-23")
MASTER_LUFS = os.getenv("MASTER_LUFS","-14")
MASTER_TP = os.getenv("MASTER_TP","-1")
FRAME_RATE = int(os.getenv("FRAME_RATE","30"))
RESOLUTION = os.getenv("RESOLUTION","1280x720")
FONT_FAMILY = os.getenv("FONT_FAMILY","NotoSansCJKkr")
BGM_PATH = os.getenv("BGM_PATH", str(INPUT / "bgm" / "bgm.mp3"))
TITLE_PREFIX = os.getenv("TITLE_PREFIX","[신학익스플레이너]")

CLIENT_SECRET_JSON = ROOT / "client_secret.json"

# ---------- 유틸 ----------
def log(msg):
    print(msg, flush=True)
    with open(LOGS / "run.log", "a", encoding="utf-8") as f:
        f.write(msg + "\n")

def run(cmd):
    log(f"$ {cmd}")
    subprocess.run(cmd, shell=True, check=True)

def safe_filename(name:str)->str:
    return re.sub(r'[\/\\:*?"<>|]+', '_', name).strip()

def ensure_dirs():
    for p in [INPUT, OUTPUT, DATA, LOGS]:
        p.mkdir(parents=True, exist_ok=True)

def mmss_to_seconds(t):
    # "MM:SS" or "HH:MM:SS"
    parts = [int(x) for x in t.split(":")]
    if len(parts)==2:
        return parts[0]*60 + parts[1]
    elif len(parts)==3:
        return parts[0]*3600 + parts[1]*60 + parts[2]
    else:
        return 0

# ---------- 1) 텍스트 생성 (LLM) ----------
def generate_assets_with_openai(purpose:str)->dict:
    """
    OpenAI Chat Completions를 이용해 다음 JSON 산출:
    {
        "title": "...",
        "description": "...(하단에 타임스탬프 챕터 포함)...",
        "chapters": [{"start": "00:00", "title": "..."}, ...],
        "tags": ["...", "..."],
        "srt": "1\n00:00:00,000 --> 00:00:05,000\n...\n",
        "ssml": "<speak>...</speak>"
    }
    """
    if not OPENAI_API_KEY:
        raise RuntimeError("OPENAI_API_KEY가 없습니다. .env를 확인하세요.")

    system_prompt = """당신은 한국어 장문 신학 유튜브 영상 제작을 위한 원스톱 생성기입니다.
역할: 사용자가 제공한 '대본의 목적'만을 입력으로 받아, 아래 산출물을 완전히 채워 JSON으로만 출력합니다.

요구 산출물:
- title: 유튜브 제목(한국어), clickbait 과하지 않게 명료, 최대 90자
- description: 영상 개요 + 핵심 성경구절 + 챕터(타임스탬프 포함) + 해시태그
- chapters: [{"start":"HH:MM:SS","title":"섹션 제목"}] (최소 8개 이상, 50:10을 커버하도록 균등 분배)
- tags: 15~25개 한국어 키워드
- srt: 전체 50분 10초(3010초)를 커버하는 SRT. 의미 단위 문장 기반, 과도하게 긴 자막 금지
- ssml: Azure Speech용 SSML (ko-KR-InJoonNeural), 말하기 속도 약 155WPM, 섹션 전/후 약간의 <break> 로 호흡

제약:
- 성경 인용 시 참고 구절은 괄호로 표기(예: 마 4:17, 갈 2:7-9, 롬 3:24, 롬 5:1, 엡 2:8-9, 딤후 2:15, 갈 5:22-23, 요일 1:9, 행 2:38, 마 16:19, 고전 15:1-4 등)
- '왕국복음 vs 은혜복음', '베드로(할례자의 사도) vs 바울(무할례자의 사도)', '성경의 바른 분별(딤후 2:15)' 축으로 구조화
- 최종 길이 타겟: 3010초. 가능하면 자막 타이밍을 이 길이에 맞춥니다.

출력 형식: 오직 하나의 JSON만 출력합니다. 코드블록 없이 출력합니다.
키: title, description, chapters, tags, srt, ssml"""

    user_prompt = f"""대본의 목적: {purpose}

참고: 위 목적을 50분 10초 분량의 장문 강의로 자연스럽게 확장하세요. 자막과 SSML은 동일한 흐름을 따르되, SSML에는 적절한 <break> 등을 포함해 발화 호흡을 조절하세요."""

    headers = {
        "Authorization": f"Bearer {OPENAI_API_KEY}",
        "Content-Type":"application/json"
    }
    payload = {
        "model": LLM_MODEL,
        "messages":[
            {"role":"system","content":system_prompt},
            {"role":"user","content":user_prompt}
        ],
        "temperature":0.4
    }
    
    resp = requests.post("https://api.openai.com/v1/chat/completions", headers=headers, json=payload, timeout=120)
    resp.raise_for_status()
    content = resp.json()["choices"][0]["message"]["content"].strip()

    # JSON만 추출
    try:
        data = json.loads(content)
    except json.JSONDecodeError:
        # JSON만 있도록 정리
        match = re.search(r'\{.*\}\s*$', content, flags=re.S)
        if not match:
            raise
        data = json.loads(match.group(0))
    
    return data

# ---------- 2) SSML → Azure Speech TTS ----------
def synthesize_tts(ssml:str, out_wav:pathlib.Path):
    if not AZURE_SPEECH_KEY:
        raise RuntimeError("AZURE_SPEECH_KEY가 없습니다. .env를 확인하세요.")
    
    url = f"https://{AZURE_SPEECH_REGION}.tts.speech.microsoft.com/cognitiveservices/v1"
    headers = {
        "Ocp-Apim-Subscription-Key": AZURE_SPEECH_KEY,
        "Content-Type": "application/ssml+xml",
        "X-Microsoft-OutputFormat": "riff-24khz-16bit-mono-pcm",
        "User-Agent":"TheologyAutoYT/1.0"
    }
    
    # 보장: voice 이름이 ssml에 없으면 주입
    if f'name="{TTS_VOICE}"' not in ssml:
        ssml = f'<speak version="1.0" xmlns="http://www.w3.org/2001/10/synthesis" xml:lang="ko-KR"><voice name="{TTS_VOICE}">{ssml}</voice></speak>'
    
    r = requests.post(url, headers=headers, data=ssml.encode("utf-8"), timeout=300)
    r.raise_for_status()
    out_wav.write_bytes(r.content)

# ---------- 3) 오디오 정규화/믹싱 ----------
def loudnorm_wav(in_wav:pathlib.Path, out_wav:pathlib.Path, target_lufs:str):
    run(f'ffmpeg -y -i "{in_wav}" -af "loudnorm=I={target_lufs}:LRA=7:TP=-1:measured_I=-9999:print_format=summary" -ar 48000 "{out_wav}"')

def mix_with_bgm(vo_wav:pathlib.Path, out_wav:pathlib.Path, bgm_path:str, target_lufs_master:str):
    if not os.path.exists(bgm_path):
        log("BGM 파일이 없어 VO만 사용합니다.")
        loudnorm_wav(vo_wav, out_wav, target_lufs_master)
        return
    
    # BGM -6dB 고정 감쇄 후 amix
    run(f'ffmpeg -y -i "{vo_wav}" -i "{bgm_path}" -filter_complex "[1:a]volume=0.5[a1];[0:a][a1]amix=inputs=2:dropout_transition=0" -ar 48000 "{OUTPUT / "temp_mix.wav"}"')
    
    # 마스터 -14 LUFS
    run(f'ffmpeg -y -i "{OUTPUT / "temp_mix.wav"}" -af "loudnorm=I={target_lufs_master}:LRA=7:TP={MASTER_TP}" -ar 48000 "{out_wav}"')
    
    try:
        os.remove(OUTPUT / "temp_mix.wav")
    except:
        pass

# ---------- 4) 배경 비디오 + 자막 입히기 ----------
def render_video_with_subtitles(audio_file:pathlib.Path, srt_file:pathlib.Path, out_mp4:pathlib.Path, duration_sec:int):
    # 1) 배경 컬러 영상 생성
    run(f'ffmpeg -y -f lavfi -i "color=c=black:s={RESOLUTION}:r={FRAME_RATE}:d={duration_sec}" -c:v libx264 -pix_fmt yuv420p "{OUTPUT / "bg.mp4"}"')
    
    # 2) 자막 + 오디오 결합
    # libass가 포함된 ffmpeg 전제
    subs = str(srt_file).replace("\\","/") # Windows path 대비
    vf = f"subtitles='{subs}':force_style='FontName={FONT_FAMILY},FontSize=28,PrimaryColour=&HFFFFFF&,OutlineColour=&H000000&,BorderStyle=1,Outline=1,Shadow=0,MarginV=40'"
    
    run(f'ffmpeg -y -i "{OUTPUT / "bg.mp4"}" -i "{audio_file}" -vf "{vf}" -c:v libx264 -preset medium -crf 18 -c:a aac -b:a 192k -shortest "{out_mp4}"')
    
    try:
        os.remove(OUTPUT / "bg.mp4")
    except:
        pass

# ---------- 5) 썸네일 ----------
def make_thumbnail(title:str, out_jpg:pathlib.Path):
    W,H = 1280,720
    img = Image.new("RGB",(W,H),(20,22,30))
    draw = ImageDraw.Draw(img)
    
    # 폰트 탐색
    font_paths = [
        "/usr/share/fonts/opentype/noto/NotoSansCJK-Regular.ttc",
        "/usr/share/fonts/truetype/noto/NotoSansCJK-Regular.ttc",
        "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
    ]
    font = None
    for p in font_paths:
        if os.path.exists(p):
            try:
                font = ImageFont.truetype(p, 64)
                break
            except:
                pass
    
    if font is None:
        font = ImageFont.load_default()

    text = textwrap.fill(title, width=16)
    tw, th = draw.multiline_textsize(text, font=font, spacing=6)
    x = (W - tw)//2
    y = (H - th)//2
    
    draw.rectangle([(80,80),(W-80,H-80)], outline=(255,255,255), width=4)
    draw.multiline_text((x,y), text, font=font, fill=(255,255,255), spacing=6, align="center")
    
    img.save(out_jpg, quality=92)

# ---------- 6) YouTube 업로드 ----------
def youtube_upload(video_file:pathlib.Path, thumbnail_file:pathlib.Path, title:str, description:str, tags:list[str]):
    # refresh token 보유 시 직접 Credentials 구성
    if not (YT_CLIENT_ID and YT_CLIENT_SECRET and YT_REFRESH_TOKEN):
        raise RuntimeError("YouTube 업로드를 위해 YT_CLIENT_ID/SECRET/REFRESH_TOKEN이 필요합니다. '--authonly'로 발급 후 .env에 저장하세요.")

    # 토큰 교환으로 access_token 확보
    token_url = "https://oauth2.googleapis.com/token"
    data = {
        "client_id": YT_CLIENT_ID,
        "client_secret": YT_CLIENT_SECRET,
        "refresh_token": YT_REFRESH_TOKEN,
        "grant_type":"refresh_token"
    }
    r = requests.post(token_url, data=data, timeout=60)
    r.raise_for_status()
    access_token = r.json()["access_token"]

    # 비디오 업로드
    upload_url = "https://www.googleapis.com/upload/youtube/v3/videos?uploadType=resumable&part=snippet,status"
    headers = {
        "Authorization": f"Bearer {access_token}",
        "Content-Type":"application/json; charset=UTF-8",
        "X-Upload-Content-Type":"video/mp4"
    }
    body = {
        "snippet":{
            "title": title,
            "description": description,
            "tags": tags,
            "categoryId":"27"  # Education
        },
        "status":{
            "privacyStatus":"unlisted"
        }
    }
    
    init = requests.post(upload_url, headers=headers, json=body, timeout=60)
    init.raise_for_status()
    session_uri = init.headers["Location"]

    # 실제 바이너리 업로드
    with open(video_file, "rb") as f:
        up = requests.put(session_uri, headers={"Authorization": f"Bearer {access_token}","Content-Length":str(os.path.getsize(video_file))}, data=f, timeout=600)
        up.raise_for_status()
    video_id = up.json()["id"]

    # 썸네일 업로드
    thumb_url = f"https://www.googleapis.com/upload/youtube/v3/thumbnails/set?videoId={video_id}"
    files = {
        "media": ("thumbnail.jpg", open(thumbnail_file,"rb"), "image/jpeg")
    }
    th = requests.post(thumb_url, headers={"Authorization": f"Bearer {access_token}"}, files=files, timeout=60)
    th.raise_for_status()
    
    log(f"YouTube 업로드 완료: https://youtu.be/{video_id}")
    return f"https://youtu.be/{video_id}"

def auth_only_flow():
    """
    client_secret.json 기반 로컬 인증 URL 생성 → 브라우저로 승인 → refresh token 확보 안내.
    여기서는 사용자가 Google OAuth Playground를 통해 refresh token을 받도록 안내합니다(간단화).
    """
    if not CLIENT_SECRET_JSON.exists():
        raise RuntimeError("client_secret.json이 프로젝트 루트에 필요합니다.")

    with open(CLIENT_SECRET_JSON,"r",encoding="utf-8") as f:
        c = json.load(f)["installed"]
    client_id = c["client_id"]
    client_secret = c["client_secret"]
    scope = "https://www.googleapis.com/auth/youtube.upload"

    print("\n[AUTH ONLY] 다음 순서로 refresh token을 발급받아 .env에 입력하세요.")
    print("1) https://developers.google.com/oauthplayground 열기")
    print("2) 상단 설정 아이콘 클릭 → 'Use your own OAuth credentials' 체크 → Client ID/Secret 입력")
    print("3) Step 1: API list에서 'YouTube Data API v3' → 'youtube.upload' scope 선택 후 'Authorize APIs'")
    print("4) Google 계정 승인 → 'Exchange authorization code for tokens'")
    print("5) Refresh token 값을 복사해 .env의 YT_REFRESH_TOKEN에 넣기")
    print("\nclient_id:", client_id)
    print("client_secret:", client_secret)
    sys.exit(0)

# ---------- 메인 ----------
def main():
    ensure_dirs()
    
    if len(sys.argv) >= 2 and sys.argv[1] == "--authonly":
        auth_only_flow()

    # PURPOSE 입력
    purpose = os.getenv("PURPOSE","").strip()
    if not purpose:
        print("대본의 목적(PURPOSE)이 비어 있습니다. 실행 예) PURPOSE='...' python auto_youtube.py")
        sys.exit(1)

    # 1) 텍스트 생성
    log("LLM으로 대본/자막/SSML 생성 중...")
    assets = generate_assets_with_openai(purpose)

    title = f"{TITLE_PREFIX} {assets['title']}".strip()
    tags = assets.get("tags", [])
    chapters = assets.get("chapters", [])
    # description에 챕터 포함되었는지 체크, 없으면 아래에서 병합
    description = assets.get("description","").strip()
    if chapters and ("00:" in description or "0:" in description) is False:
        description += "\n\n"
        description += "챕터\n"
        for ch in chapters:
            description += f"{ch['start']} {ch['title']}\n"

    # 산출물 저장
    (DATA / "title.txt").write_text(title, encoding="utf-8")
    (DATA / "description.txt").write_text(description, encoding="utf-8")
    (DATA / "tags.txt").write_text(",".join(tags), encoding="utf-8")
    (DATA / "chapters.json").write_text(json.dumps(chapters, ensure_ascii=False, indent=2), encoding="utf-8")
    
    srt_path = INPUT / "subtitles_full.srt"
    srt_path.write_text(assets["srt"], encoding="utf-8")
    ssml_path = INPUT / "narration.ssml"
    ssml_path.write_text(assets["ssml"], encoding="utf-8")

    # 2) TTS
    vo_raw = OUTPUT / "vo_raw.wav"
    log("Azure Speech TTS 합성 중...")
    synthesize_tts(assets["ssml"], vo_raw)

    # 3) VO 정규화
    vo_norm = OUTPUT / "vo_norm.wav"
    log("VO -23 LUFS 정규화...")
    loudnorm_wav(vo_raw, vo_norm, VO_LUFS)

    # 4) BGM 믹스 + 마스터 정규화(-14 LUFS)
    master_wav = OUTPUT / "output" / "master.wav"
    log("BGM 믹스 및 마스터 -14 LUFS 정규화...")
    mix_with_bgm(vo_norm, master_wav, BGM_PATH, MASTER_LUFS)

    # 5) 비디오 렌더(자막 입히기)
    # 길이 추정: 타겟 또는 오디오 길이 중 더 긴 쪽 선택
    try:
        # 오디오 길이(초) 구하기
        import wave
        with wave.open(str(master_wav),"rb") as w:
            frames = w.getnframes()
            rate = w.getframerate()
            audio_sec = int(frames / rate)
    except:
        audio_sec = TARGET_DURATION_SECONDS
    
    duration = max(audio_sec, TARGET_DURATION_SECONDS)
    
    final_mp4 = OUTPUT / f"{safe_filename(title)}.mp4"
    log("비디오 렌더(자막 합성) 중...")
    render_video_with_subtitles(master_wav, srt_path, final_mp4, duration)

    # 6) 썸네일
    thumb = OUTPUT / "thumbnail.jpg"
    make_thumbnail(title, thumb)

    # 7) YouTube 업로드
    try:
        url = youtube_upload(final_mp4, thumb, title, description, tags)
        (OUTPUT / "youtube_url.txt").write_text(url, encoding="utf-8")
        log(f"업로드 URL: {url}")
    except Exception as e:
        log(f"YouTube 업로드 생략/실패: {e}")
        log("영상과 썸네일은 output/ 폴더에 생성되었습니다.")

if __name__ == "__main__":
    main()
PYEOF

# 5) 빌드
cd "$PROJECT_DIR"
cp .env.sample .env

echo
echo "프로젝트가 생성되었습니다: $PROJECT_DIR"
echo "다음으로 Docker 이미지를 빌드합니다..."

docker build -t theology_autoyt:latest .

echo
echo "1) .env를 열어 API 키/지역/YouTube OAuth 값을 채워주세요."
echo "2) client_secret.json(YouTube OAuth 클라이언트) 파일을 프로젝트 루트에 두세요(첫 인증용)."
echo "3) refresh token 발급: 아래 명령으로 안내를 받고 토큰을 .env에 복사하세요."
echo
echo "docker run --rm -it --env-file .env -v \"$(pwd)\":/app theology_autoyt:latest python auto_youtube.py --authonly"
echo
echo "준비가 되면 아래처럼 실행하세요(목적만 입력):"
echo
echo "docker run --rm --name theology_run \\"
echo " --env-file .env \\"
echo " -e PURPOSE=\"여기에 대본의 목적을 입력\" \\"
echo " -v \"$(pwd)/input\":/app/input \\"
echo " -v \"$(pwd)/output\":/app/output \\"
echo " -v \"$(pwd)/data\":/app/data \\"
echo " -v \"$(pwd)/logs\":/app/logs \\"
echo " -v \"$(pwd)/client_secret.json\":/app/client_secret.json:ro \\"
echo " theology_autoyt:latest python auto_youtube.py"
echo
