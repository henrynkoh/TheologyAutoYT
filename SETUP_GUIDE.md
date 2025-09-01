# TheologyAutoYT 설정 가이드

## 🚀 빠른 시작 (3단계)

### 1단계: 프로젝트 생성 및 Docker 빌드
```bash
# 프로젝트 루트에서 실행
bash bootstrap.sh
```

### 2단계: API 키 및 자격증명 설정
1. `.env` 파일을 열어 다음 값들을 입력하세요:
   - `OPENAI_API_KEY`: OpenAI API 키
   - `AZURE_SPEECH_KEY`: Azure Speech TTS 키
   - `AZURE_SPEECH_REGION`: Azure 리전 (기본: koreacentral)
   - `YT_CLIENT_ID`: Google OAuth 클라이언트 ID
   - `YT_CLIENT_SECRET`: Google OAuth 클라이언트 시크릿

2. `client_secret.json` 파일을 프로젝트 루트에 배치하세요:
   - Google Cloud Console → APIs & Services → Credentials
   - Create Credentials → OAuth client ID → Desktop app
   - JSON 다운로드 → `client_secret.json`으로 저장

### 3단계: YouTube OAuth 인증
```bash
# refresh token 발급 안내
docker run --rm -it --env-file .env -v "$(pwd)":/app theology_autoyt:latest python auto_youtube.py --authonly
```

안내에 따라 OAuth Playground에서 `youtube.upload` 스코프 승인 후 refresh token을 `.env`의 `YT_REFRESH_TOKEN`에 입력하세요.

## 🎯 실행 방법

### 기본 실행 (한 줄 명령)
```bash
docker run --rm --name theology_run \
 --env-file .env \
 -e PURPOSE="여기에 대본의 목적을 입력" \
 -v "$(pwd)/input":/app/input \
 -v "$(pwd)/output":/app/output \
 -v "$(pwd)/data":/app/data \
 -v "$(pwd)/logs":/app/logs \
 -v "$(pwd)/client_secret.json":/app/client_secret.json:ro \
 theology_autoyt:latest python auto_youtube.py
```

### 실행 예시
```bash
docker run --rm --name theology_run \
 --env-file .env \
 -e PURPOSE="베드로는 할례자의 사도로, 바울은 무할례자의 사도로 하나님께서 사용하셨다는 관점을 바르게 이해하면, 성경에서 모순처럼 보이는 부분들을 바르게 해석하고 잘못된 신앙관의 위험에서 벗어날 수 있다. 은혜복음과 왕국복음을 바르게 구분하여(딤후 2:15) 성경을 읽는 것이 하나님의 뜻을 바르게 이해하는 척도라는 점을 명확히 제시한다." \
 -v "$(pwd)/input":/app/input \
 -v "$(pwd)/output":/app/output \
 -v "$(pwd)/data":/app/data \
 -v "$(pwd)/logs":/app/logs \
 -v "$(pwd)/client_secret.json":/app/client_secret.json:ro \
 theology_autoyt:latest python auto_youtube.py
```

## 📁 폴더 구조
```
TheologyAutoYT/
├── .env                    # 환경 설정 (API 키 등)
├── client_secret.json     # YouTube OAuth 클라이언트
├── auto_youtube.py        # 메인 오케스트레이터
├── Dockerfile             # Docker 이미지 정의
├── input/                 # 입력 파일들
│   ├── bgm/              # BGM 파일 (선택사항)
│   └── images/           # 이미지 자원 (선택사항)
├── output/                # 최종 산출물
│   ├── *.mp4             # 최종 영상
│   ├── *.wav             # 오디오 파일들
│   ├── thumbnail.jpg     # 썸네일
│   └── youtube_url.txt   # 업로드된 URL
├── data/                  # 생성된 메타데이터
│   ├── title.txt         # 제목
│   ├── description.txt   # 설명
│   ├── tags.txt          # 태그
│   └── chapters.json     # 챕터 정보
└── logs/                  # 실행 로그
    └── run.log           # 상세 로그
```

## ⚙️ 주요 설정 옵션

### .env 파일에서 조정 가능한 설정들:
- `TARGET_DURATION_SECONDS`: 목표 러닝타임 (기본: 3010초 = 50분 10초)
- `VO_LUFS`: 보이스 음량 타겟 (기본: -23 LUFS)
- `MASTER_LUFS`: 마스터 음량 타겟 (기본: -14 LUFS)
- `FRAME_RATE`: 프레임 레이트 (기본: 30fps)
- `RESOLUTION`: 해상도 (기본: 1280x720)
- `TITLE_PREFIX`: 제목 접두사 (기본: [신학익스플레이너])

## 🔧 문제 해결

### 일반적인 문제들:
1. **Docker 이미지 빌드 실패**: `docker build -t theology_autoyt:latest .` 재실행
2. **API 키 오류**: `.env` 파일의 API 키 확인
3. **YouTube 업로드 실패**: OAuth 인증 및 refresh token 확인
4. **오디오/비디오 처리 오류**: ffmpeg 설치 및 권한 확인

### 로그 확인:
```bash
tail -f logs/run.log
```

## 💡 팁

- **BGM 추가**: `input/bgm/bgm.mp3` 파일을 배치하면 자동으로 믹싱됩니다
- **챕터 자동 생성**: LLM이 자동으로 타임스탬프가 포함된 챕터를 생성합니다
- **업로드 공개 범위**: 기본값은 unlisted입니다. 공개하려면 코드에서 `privacyStatus`를 `public`으로 변경하세요
- **음성 조정**: Azure Speech TTS의 다양한 한국어 음성으로 변경 가능합니다

## 📞 지원

문제가 발생하거나 추가 기능이 필요하시면:
1. `logs/run.log` 파일을 확인하여 오류 메시지 파악
2. Docker 컨테이너 로그 확인: `docker logs theology_run`
3. API 키 및 자격증명 재확인
