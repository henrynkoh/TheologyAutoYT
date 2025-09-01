# TheologyAutoYT 상세 사용 매뉴얼

## 📖 목차

1. [시스템 개요](#시스템-개요)
2. [설치 및 설정](#설치-및-설정)
3. [기본 사용법](#기본-사용법)
4. [고급 설정](#고급-설정)
5. [문제 해결](#문제-해결)
6. [FAQ](#faq)

## 🏗️ 시스템 개요

### Architecture Overview
TheologyAutoYT는 다음과 같은 7단계 파이프라인으로 구성됩니다:

```
1. 대본 생성 (LLM) → 2. TTS 합성 → 3. 오디오 정규화 → 4. BGM 믹싱 → 5. 비디오 렌더링 → 6. 썸네일 생성 → 7. YouTube 업로드
```

### 핵심 컴포넌트
- **OpenAI GPT-4**: 신학 대본 자동 생성
- **Azure Speech Service**: 한국어 TTS 음성 합성
- **FFmpeg**: 오디오/비디오 처리 및 정규화
- **YouTube Data API**: 자동 업로드 및 관리
- **Docker**: 환경 독립적 실행 환경

## 🚀 설치 및 설정

### 1. 시스템 요구사항 확인

#### 필수 소프트웨어
```bash
# Docker 설치 확인
docker --version
# Docker Compose 설치 확인
docker-compose --version

# 시스템 리소스 확인
# RAM: 8GB 이상
# 저장공간: 10GB 이상
# CPU: 4코어 이상
```

#### 권장 사양
- **OS**: Ubuntu 20.04+, macOS 11+, Windows 10+
- **RAM**: 16GB 이상
- **저장공간**: 20GB 이상 (SSD 권장)
- **CPU**: 8코어 이상
- **네트워크**: 안정적인 인터넷 연결

### 2. 프로젝트 설치

#### 자동 설치 (권장)
```bash
# 프로젝트 루트에서 실행
bash bootstrap.sh
```

#### 수동 설치
```bash
# 1. 디렉토리 생성
mkdir -p TheologyAutoYT/{input,output,data,logs}
mkdir -p TheologyAutoYT/input/{bgm,images}

# 2. 파일 복사
cp auto_youtube.py TheologyAutoYT/
cp Dockerfile TheologyAutoYT/
cp .env.sample TheologyAutoYT/.env

# 3. Docker 이미지 빌드
cd TheologyAutoYT
docker build -t theology_autoyt:latest .
```

### 3. API 키 설정

#### OpenAI API 설정
1. [OpenAI Platform](https://platform.openai.com/) 접속
2. API Keys 메뉴에서 새 키 생성
3. `.env` 파일에 키 입력:
```bash
OPENAI_API_KEY=sk-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

#### Azure Speech Service 설정
1. [Azure Portal](https://portal.azure.com/) 접속
2. Speech Service 리소스 생성
3. Keys and Endpoint에서 키와 리전 확인
4. `.env` 파일에 입력:
```bash
AZURE_SPEECH_KEY=xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
AZURE_SPEECH_REGION=koreacentral
```

#### YouTube API 설정
1. [Google Cloud Console](https://console.cloud.google.com/) 접속
2. YouTube Data API v3 활성화
3. OAuth 2.0 클라이언트 ID 생성
4. `client_secret.json` 다운로드
5. `.env` 파일에 입력:
```bash
YT_CLIENT_ID=xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx.apps.googleusercontent.com
YT_CLIENT_SECRET=xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

### 4. OAuth 인증 설정

#### Refresh Token 발급
```bash
# 인증 안내 받기
docker run --rm -it --env-file .env \
  -v "$(pwd)":/app \
  theology_autoyt:latest python auto_youtube.py --authonly
```

#### OAuth Playground 설정
1. [Google OAuth Playground](https://developers.google.com/oauthplayground/) 접속
2. 설정 아이콘 클릭 → "Use your own OAuth credentials" 체크
3. Client ID와 Client Secret 입력
4. Step 1: "YouTube Data API v3" → "youtube.upload" 선택
5. "Authorize APIs" 클릭
6. Google 계정으로 로그인 및 권한 승인
7. "Exchange authorization code for tokens" 클릭
8. Refresh token 복사하여 `.env`에 입력:
```bash
YT_REFRESH_TOKEN=1//xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

## 📚 기본 사용법

### 1. 첫 실행

#### 환경 테스트
```bash
# Docker 이미지 확인
docker images | grep theology_autoyt

# 환경 변수 확인
docker run --rm --env-file .env \
  theology_autoyt:latest env | grep -E "(OPENAI|AZURE|YT)"
```

#### 간단한 테스트 실행
```bash
# 테스트 목적으로 실행
docker run --rm --name theology_test \
  --env-file .env \
  -e PURPOSE="성경의 기본 구조와 하나님의 구원 계획에 대해 간단히 설명" \
  -v "$(pwd)/input":/app/input \
  -v "$(pwd)/output":/app/output \
  -v "$(pwd)/data":/app/data \
  -v "$(pwd)/logs":/app/logs \
  theology_autoyt:latest python auto_youtube.py
```

### 2. 정식 실행

#### 기본 실행 명령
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

#### 실행 예시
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

### 3. 실행 모니터링

#### 로그 확인
```bash
# 실시간 로그 모니터링
tail -f logs/run.log

# Docker 컨테이너 로그 확인
docker logs -f theology_run
```

#### 진행 상황 확인
```bash
# 출력 파일 확인
ls -la output/

# 데이터 파일 확인
ls -la data/
cat data/title.txt
cat data/description.txt
```

## ⚙️ 고급 설정

### 1. 환경 변수 커스터마이징

#### LLM 설정
```bash
# AI 모델 선택
LLM_MODEL=gpt-4o-mini          # 기본값 (권장)
LLM_MODEL=gpt-4o               # 고품질 (비용 증가)
LLM_MODEL=gpt-4.1              # 최고 품질 (비용 대폭 증가)

# 생성 품질 조정
OPENAI_TEMPERATURE=0.4         # 창의성 vs 일관성 (0.1-1.0)
```

#### TTS 설정
```bash
# 음성 선택
TTS_VOICE=ko-KR-InJoonNeural  # 기본값 (남성)
TTS_VOICE=ko-KR-SunHiNeural   # 여성 음성
TTS_VOICE=ko-KR-YuJinNeural   # 젊은 여성 음성

# 음성 속도 조정 (SSML에서 <prosody rate="slow"> 사용)
```

#### 오디오 품질 설정
```bash
# LUFS 설정 (브로드캐스트 표준)
VO_LUFS=-23                    # 보이스 음량 (-20 ~ -26)
MASTER_LUFS=-14                # 마스터 음량 (-12 ~ -16)
MASTER_TP=-1                   # True Peak (-0.5 ~ -1.5)

# 샘플링 레이트
AUDIO_SAMPLE_RATE=48000        # 기본값 (48000 권장)
```

#### 비디오 설정
```bash
# 해상도 설정
RESOLUTION=1280x720            # 기본값 (720p)
RESOLUTION=1920x1080           # 1080p (고품질)
RESOLUTION=854x480             # 480p (저용량)

# 프레임 레이트
FRAME_RATE=30                  # 기본값 (30fps)
FRAME_RATE=24                  # 영화 품질 (24fps)
FRAME_RATE=60                  # 고프레임 (60fps)

# 비디오 품질
VIDEO_CRF=18                   # 품질 vs 용량 (18-28)
VIDEO_PRESET=medium            # 인코딩 속도 (fast/medium/slow)
```

### 2. BGM 설정

#### BGM 파일 추가
```bash
# BGM 파일을 input/bgm/ 폴더에 배치
cp your_bgm.mp3 input/bgm/bgm.mp3

# .env에서 BGM 경로 설정
BGM_PATH=input/bgm/bgm.mp3
```

#### BGM 믹싱 설정
```bash
# BGM 볼륨 조정 (기본값: 0.5 = -6dB)
BGM_VOLUME=0.5                 # 0.1 ~ 1.0

# BGM 페이드 인/아웃
BGM_FADE_IN=3                  # 페이드 인 시간 (초)
BGM_FADE_OUT=5                 # 페이드 아웃 시간 (초)
```

### 3. 자막 설정

#### 폰트 설정
```bash
# 폰트 패밀리
FONT_FAMILY=NotoSansCJKkr      # 기본값 (한국어 지원)
FONT_FAMILY=MalgunGothic       # 맑은 고딕
FONT_FAMILY=NanumGothic        # 나눔고딕

# 폰트 크기
FONT_SIZE=28                   # 기본값 (픽셀)
```

#### 자막 스타일링
```bash
# 자막 색상
SUBTITLE_COLOR=FFFFFF          # 흰색 (기본값)
SUBTITLE_OUTLINE=000000        # 검은색 아웃라인

# 자막 위치
SUBTITLE_MARGIN_V=40           # 세로 여백 (픽셀)
SUBTITLE_MARGIN_H=20           # 가로 여백 (픽셀)
```

### 4. 고급 LLM 프롬프트 설정

#### 시스템 프롬프트 커스터마이징
```python
# auto_youtube.py에서 system_prompt 수정
system_prompt = """당신은 한국어 장문 신학 유튜브 영상 제작을 위한 원스톱 생성기입니다.
[사용자 정의 내용 추가]
"""
```

#### 사용자 프롬프트 커스터마이징
```python
# user_prompt에 추가 지시사항 포함
user_prompt = f"""대본의 목적: {purpose}

추가 요구사항:
- 특정 성경 구절 강조
- 특정 신학자 견해 포함
- 현대적 적용점 추가
- 청중별 맞춤 설명
"""
```

## 🔧 문제 해결

### 1. 일반적인 오류

#### Docker 관련 오류
```bash
# 이미지 빌드 실패
Error: failed to build image
# 해결: Docker 재시작 및 캐시 정리
docker system prune -a
docker build --no-cache -t theology_autoyt:latest .

# 권한 오류
Error: permission denied
# 해결: sudo 사용 또는 사용자 그룹 추가
sudo usermod -aG docker $USER
```

#### API 키 오류
```bash
# OpenAI API 오류
Error: OPENAI_API_KEY가 없습니다
# 해결: .env 파일 확인 및 API 키 입력

# Azure Speech 오류
Error: AZURE_SPEECH_KEY가 없습니다
# 해결: Azure 키 및 리전 확인

# YouTube API 오류
Error: YT_CLIENT_ID/SECRET/REFRESH_TOKEN이 필요합니다
# 해결: OAuth 설정 완료 확인
```

#### FFmpeg 오류
```bash
# 오디오 처리 오류
Error: ffmpeg command failed
# 해결: Docker 이미지 재빌드 및 권한 확인

# 비디오 렌더링 오류
Error: subtitle rendering failed
# 해결: 폰트 설치 및 경로 확인
```

### 2. 성능 최적화

#### 메모리 사용량 최적화
```bash
# Docker 메모리 제한 설정
docker run --memory=8g --memory-swap=16g ...

# 시스템 메모리 모니터링
htop
free -h
```

#### 처리 속도 향상
```bash
# CPU 코어 할당
docker run --cpus=4 ...

# 병렬 처리 설정
FFMPEG_THREADS=4
```

#### 저장공간 최적화
```bash
# 임시 파일 정리
docker run --rm ...  # 자동 정리

# 출력 파일 압축
gzip output/*.wav
```

### 3. 로그 분석

#### 로그 레벨 설정
```bash
# 상세 로그 활성화
LOG_LEVEL=DEBUG

# 로그 파일 로테이션
LOG_MAX_SIZE=100MB
LOG_MAX_FILES=5
```

#### 오류 패턴 분석
```bash
# 오류 로그 필터링
grep -i "error\|failed\|exception" logs/run.log

# 성공 로그 확인
grep -i "success\|complete\|finished" logs/run.log
```

## ❓ FAQ

### Q1: 실행 시간이 너무 오래 걸려요
**A**: 처리 시간은 콘텐츠 길이와 시스템 성능에 따라 달라집니다.
- **대본 생성**: 2-3분 (LLM API 응답 시간)
- **TTS 합성**: 5-10분 (오디오 길이에 비례)
- **비디오 렌더링**: 10-20분 (해상도와 품질에 비례)
- **총 소요 시간**: 25-53분 (평균)

**최적화 방법**:
- 고성능 CPU 사용
- SSD 저장장치 사용
- 인터넷 연결 속도 향상

### Q2: 오디오 품질이 좋지 않아요
**A**: Azure Speech TTS는 고품질 음성을 제공합니다.

**품질 향상 방법**:
- SSML 태그 사용으로 발음 개선
- 적절한 <break> 태그로 호흡 조절
- <prosody> 태그로 속도와 톤 조정

### Q3: 자막이 제대로 표시되지 않아요
**A**: 폰트 설치와 경로 설정을 확인하세요.

**해결 방법**:
- NotoSansCJK 폰트 설치 확인
- 폰트 경로 설정 확인
- 자막 파일 인코딩 확인 (UTF-8)

### Q4: YouTube 업로드가 실패해요
**A**: OAuth 인증과 API 설정을 확인하세요.

**확인 사항**:
- client_secret.json 파일 존재
- OAuth refresh token 유효성
- YouTube Data API v3 활성화
- API 할당량 확인

### Q5: BGM이 믹싱되지 않아요
**A**: BGM 파일 경로와 형식을 확인하세요.

**해결 방법**:
- input/bgm/ 폴더에 BGM 파일 배치
- 지원 형식: MP3, WAV, M4A
- 파일 크기: 100MB 이하 권장
- .env에서 BGM_PATH 설정 확인

### Q6: 메모리 부족 오류가 발생해요
**A**: 시스템 리소스를 확인하고 최적화하세요.

**해결 방법**:
- Docker 메모리 제한 설정
- 불필요한 프로세스 종료
- 시스템 메모리 업그레이드
- 가상 메모리 설정 조정

### Q7: 특정 언어나 방언을 지원하나요?
**A**: Azure Speech Service는 다양한 언어를 지원합니다.

**지원 언어**:
- 한국어: ko-KR-InJoonNeural, ko-KR-SunHiNeural
- 영어: en-US-JennyNeural, en-US-GuyNeural
- 일본어: ja-JP-NanamiNeural
- 중국어: zh-CN-XiaoxiaoNeural

### Q8: 상업적 사용이 가능한가요?
**A**: API 서비스의 사용 약관을 확인하세요.

**주의사항**:
- OpenAI API: 상업적 사용 가능
- Azure Speech: 상업적 사용 가능
- YouTube API: 상업적 사용 가능
- 각 서비스의 사용량 제한 확인 필요

## 📞 추가 지원

### 기술 지원
- **GitHub Issues**: [버그 리포트](https://github.com/your-repo/issues)
- **Email**: support@theologyautoyt.com
- **Discord**: [커뮤니티](https://discord.gg/your-server)

### 문서 및 리소스
- **API 문서**: [OpenAI](https://platform.openai.com/docs), [Azure](https://docs.microsoft.com/azure/cognitive-services/speech-service/), [YouTube](https://developers.google.com/youtube/v3)
- **커뮤니티**: [Reddit](https://reddit.com/r/theologyautoyt), [Stack Overflow](https://stackoverflow.com/questions/tagged/theologyautoyt)

---

**TheologyAutoYT**와 함께 신학 콘텐츠 제작의 새로운 가능성을 경험하세요! 🚀
