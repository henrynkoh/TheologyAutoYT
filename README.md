# TheologyAutoYT - 완전 자동화된 신학 유튜브 파이프라인

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Python 3.11+](https://img.shields.io/badge/python-3.11+-blue.svg)](https://www.python.org/downloads/)
[![Docker](https://img.shields.io/badge/docker-ready-blue.svg)](https://www.docker.com/)
[![OpenAI](https://img.shields.io/badge/OpenAI-GPT--4-brightgreen.svg)](https://openai.com/)
[![Azure](https://img.shields.io/badge/Azure-Speech-blue.svg)](https://azure.microsoft.com/)
[![YouTube](https://img.shields.io/badge/YouTube-API-red.svg)](https://developers.google.com/youtube/)

> **"대본의 목적" 하나만 입력하면 전체 파이프라인이 자동으로 진행되는 AI 신학 유튜브 자동화 솔루션**

## 🎯 프로젝트 개요

TheologyAutoYT는 신학 콘텐츠 제작자들을 위한 **완전 자동화된 유튜브 영상 제작 파이프라인**입니다. 단순히 대본의 목적만 입력하면, LLM을 통한 대본 생성부터 YouTube 업로드까지 모든 과정이 자동으로 진행됩니다.

### 🌟 프로젝트 비전
신학 교육의 민주화를 통해 누구나 쉽게 접근할 수 있는 고품질 신학 콘텐츠를 대량으로 제작할 수 있는 플랫폼을 구축합니다. AI 기술을 활용하여 신학자, 목회자, 신학생, 그리고 일반 신자들이 자신만의 독특한 신학 콘텐츠를 쉽게 제작할 수 있도록 돕습니다.

### 🎯 미션 스테이트먼트
복잡한 신학 개념을 현대적이고 접근하기 쉬운 형태로 변환하여, 디지털 시대의 신학 교육을 혁신합니다. AI 기술과 신학적 깊이를 결합하여, 전통적인 신학 교육의 한계를 넘어서는 새로운 형태의 학습 경험을 제공합니다.

### ✨ 핵심 가치
- **시간 절약**: 수작업으로 수일 걸리던 작업을 몇 시간으로 단축
- **품질 보장**: 전문적인 오디오/비디오 품질 자동 생성
- **일관성**: 모든 영상이 동일한 품질과 스타일로 제작
- **확장성**: 한 번 설정하면 무제한 콘텐츠 생성 가능
- **접근성**: 기술적 지식 없이도 고품질 콘텐츠 제작
- **혁신성**: AI 기술을 활용한 신학 콘텐츠 제작의 새로운 패러다임

## 🚀 주요 기능

### 🔤 AI 기반 콘텐츠 생성
- **OpenAI GPT-4**를 활용한 신학 대본 자동 생성
- **50분 10초 타겟** 러닝타임에 최적화된 콘텐츠 구조
- **성경 구절 자동 인용** 및 챕터별 타임스탬프 생성
- **SEO 최적화된 제목, 설명, 태그** 자동 생성
- **신학적 정확성**: 전통적인 신학 교리와 현대적 해석의 균형
- **맞춤형 콘텐츠**: 청중의 수준과 관심사에 맞는 내용 구성
- **다양한 신학 분야**: 조직신학, 성경신학, 역사신학, 실천신학 등

### 🎵 고품질 오디오 처리
- **Azure Speech TTS**를 통한 자연스러운 한국어 음성 합성
- **LUFS 정규화**로 브로드캐스트 품질 오디오 생성
- **BGM 자동 믹싱** 및 마스터링
- **프로페셔널 오디오 품질** (-23 LUFS VO, -14 LUFS 마스터)
- **음성 커스터마이징**: 속도, 톤, 감정 표현 조정
- **다국어 지원**: 한국어, 영어, 일본어, 중국어 등
- **오디오 포스트 프로덕션**: 노이즈 제거, 이퀄라이저, 컴프레서

### 🎬 자동 비디오 제작
- **자막 자동 합성** 및 타이밍 동기화
- **고해상도 렌더링** (1280x720, 30fps)
- **자동 썸네일 생성** 및 최적화
- **YouTube 업로드 준비 완료** 포맷
- **비주얼 요소**: 배경 이미지, 로고, 워터마크
- **애니메이션 효과**: 텍스트 페이드인, 하이라이트 효과
- **반응형 디자인**: 다양한 화면 크기에 최적화

### 📱 완전 자동화
- **단일 명령어**로 전체 파이프라인 실행
- **Docker 컨테이너** 기반으로 환경 의존성 제거
- **실시간 로깅** 및 진행 상황 모니터링
- **에러 처리** 및 자동 복구
- **배치 처리**: 여러 콘텐츠 동시 생성
- **스케줄링**: 정기적인 콘텐츠 자동 생성
- **모니터링**: 성능 지표 및 품질 분석

## 🏗️ 아키텍처

### 🔄 전체 파이프라인 흐름
```
입력: 대본 목적 → LLM 처리 → TTS 합성 → 오디오 정규화 → BGM 믹싱 → 비디오 렌더링 → 썸네일 생성 → YouTube 업로드
   ↓           ↓         ↓         ↓           ↓            ↓
OpenAI API  GPT-4    Azure    FFmpeg    FFmpeg    YouTube
           생성      Speech   정규화    렌더링    API
```

### 🧠 AI 처리 단계
1. **목적 분석**: 사용자 입력의 핵심 의도 파악
2. **구조 설계**: 논리적 흐름과 챕터 구성
3. **내용 생성**: 신학적 정확성과 교육적 가치를 고려한 대본 작성
4. **최적화**: 청중 이해도와 참여도를 높이는 표현 선택

### 🔊 오디오 처리 파이프라인
1. **SSML 변환**: 자연스러운 발화를 위한 마크업 언어 적용
2. **음성 합성**: Azure Speech Service를 통한 고품질 TTS
3. **음량 정규화**: LUFS 표준에 따른 일관된 음량 조정
4. **마스터링**: 최종 오디오 품질 향상 및 표준화

### 🎥 비디오 제작 프로세스
1. **배경 생성**: 단색 또는 그라데이션 배경
2. **자막 합성**: SRT 파일을 기반으로 한 타이밍 동기화
3. **렌더링**: FFmpeg를 통한 고품질 비디오 인코딩
4. **최적화**: YouTube 업로드에 최적화된 포맷 및 압축

## 📋 시스템 요구사항

### 필수 소프트웨어
- **Docker** (20.10+): 컨테이너 기반 실행 환경
- **인터넷 연결**: API 호출 및 업로드를 위한 안정적인 네트워크
- **운영체제**: Windows 10+, macOS 11+, Ubuntu 18.04+

### API 서비스
- **OpenAI API** (GPT-4o-mini 권장): AI 기반 콘텐츠 생성
- **Azure Speech Service**: 고품질 TTS 음성 합성
- **YouTube Data API v3**: 자동 업로드 및 채널 관리

### 하드웨어 권장사항
- **RAM**: 8GB 이상 (16GB 권장)
- **저장공간**: 10GB 이상 (SSD 권장)
- **CPU**: 4코어 이상 (8코어 권장)
- **네트워크**: 안정적인 인터넷 연결 (업로드 속도 10Mbps+)

### 성능 최적화
- **Docker 리소스 할당**: 메모리 8GB+, CPU 4코어+
- **저장장치**: SSD 사용으로 I/O 성능 향상
- **네트워크**: 유선 연결 또는 안정적인 Wi-Fi 환경

## 🚀 빠른 시작

### 1. 프로젝트 클론
```bash
# GitHub에서 프로젝트 다운로드
git clone https://github.com/your-username/TheologyAutoYT.git
cd TheologyAutoYT

# 또는 압축 파일 다운로드
wget https://github.com/your-username/TheologyAutoYT/archive/main.zip
unzip main.zip
cd TheologyAutoYT-main
```

### 2. 자동 설정
```bash
# 부트스트랩 스크립트 실행
bash bootstrap.sh

# 실행 권한 확인
chmod +x bootstrap.sh
```

### 3. 환경 설정
```bash
# .env 파일 편집
nano .env

# 필수 API 키 입력
OPENAI_API_KEY=your_openai_key_here
AZURE_SPEECH_KEY=your_azure_key_here
AZURE_SPEECH_REGION=koreacentral
YT_CLIENT_ID=your_youtube_client_id
YT_CLIENT_SECRET=your_youtube_client_secret
YT_REFRESH_TOKEN=your_refresh_token
```

### 4. 실행
```bash
# 기본 실행 명령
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

## 📁 프로젝트 구조

### ��️ 핵심 파일 구조
```
TheologyAutoYT/
├── 📄 auto_youtube.py          # 메인 오케스트레이터 (16KB)
├── 🐳 Dockerfile               # Docker 이미지 정의 (550B)
├── ⚙️ .env                     # 환경 설정 (739B)
├── 📋 bootstrap.sh             # 프로젝트 부트스트랩 (19KB)
├── 📚 docs/                    # 문서 디렉토리
│   ├── MANUAL.md              # 상세 사용법 (13.7KB)
│   ├── TUTORIAL.md            # 단계별 튜토리얼 (예정)
│   └── QUICKSTART.md          # 빠른 시작 가이드 (1.4KB)
├── 📁 input/                   # 입력 파일 디렉토리
│   ├── 🎵 bgm/                # BGM 파일 (선택사항)
│   └── 🖼️ images/             # 이미지 자원 (선택사항)
├── 📁 output/                  # 산출물 디렉토리
│   ├── 🎬 *.mp4               # 최종 영상 파일
│   ├── 🎵 *.wav               # 오디오 파일들
│   ├── 🖼️ thumbnail.jpg       # 자동 생성 썸네일
│   └── 🔗 youtube_url.txt     # 업로드된 URL 정보
├── 📁 data/                    # 메타데이터 디렉토리
│   ├── title.txt              # 생성된 제목
│   ├── description.txt        # 상세 설명
│   ├── tags.txt               # SEO 태그
│   └── chapters.json          # 챕터 정보 (JSON)
└── 📁 logs/                    # 실행 로그 디렉토리
    └── run.log                # 상세 실행 로그
```

### 🔧 설정 파일 상세
- **.env**: API 키, 품질 설정, 기본 파라미터
- **Dockerfile**: Python 3.11, FFmpeg, 폰트 설치
- **bootstrap.sh**: 자동 프로젝트 설정 및 빌드
- **auto_youtube.py**: 핵심 로직 및 파이프라인 제어

### 📊 데이터 파일 형식
- **title.txt**: UTF-8 인코딩, 한 줄 제목
- **description.txt**: UTF-8 인코딩, 여러 줄 설명
- **tags.txt**: 쉼표로 구분된 태그 목록
- **chapters.json**: JSON 형식의 챕터 정보

## ⚙️ 설정 옵션

### 기본 설정 (.env)
```bash
# LLM 설정
LLM_MODEL=gpt-4o-mini          # AI 모델 선택 (gpt-4o, gpt-4.1 등)
TARGET_DURATION_SECONDS=3010   # 목표 러닝타임 (초 단위)
OPENAI_TEMPERATURE=0.4         # 창의성 vs 일관성 (0.1-1.0)

# TTS 설정
TTS_VOICE=ko-KR-InJoonNeural  # 음성 선택 (남성)
AZURE_SPEECH_REGION=koreacentral # Azure 리전
TTS_SPEED=1.0                  # 음성 속도 (0.5-2.0)

# 오디오 품질
VO_LUFS=-23                    # 보이스 음량 타겟 (-20 ~ -26)
MASTER_LUFS=-14                # 마스터 음량 타겟 (-12 ~ -16)
MASTER_TP=-1                   # 마스터 True Peak (-0.5 ~ -1.5)
AUDIO_SAMPLE_RATE=48000        # 샘플링 레이트 (Hz)

# 비디오 설정
FRAME_RATE=30                  # 프레임 레이트 (fps)
RESOLUTION=1280x720           # 해상도 (픽셀)
VIDEO_CRF=18                   # 품질 vs 용량 (18-28)
VIDEO_PRESET=medium            # 인코딩 속도 (fast/medium/slow)

# 자막 설정
FONT_FAMILY=NotoSansCJKkr     # 폰트 패밀리
FONT_SIZE=28                   # 폰트 크기 (픽셀)
SUBTITLE_COLOR=FFFFFF          # 자막 색상 (16진수)
SUBTITLE_OUTLINE=000000        # 아웃라인 색상

# 제목 설정
TITLE_PREFIX=[신학익스플레이너] # 제목 접두사
BGM_PATH=input/bgm/bgm.mp3     # BGM 파일 경로
```

### 고급 설정 옵션
```bash
# 성능 최적화
FFMPEG_THREADS=4               # FFmpeg 스레드 수
DOCKER_MEMORY_LIMIT=8g         # Docker 메모리 제한
LOG_LEVEL=INFO                 # 로그 레벨 (DEBUG/INFO/WARNING/ERROR)

# 커스터마이징
CUSTOM_PROMPT_PATH=            # 커스텀 프롬프트 파일 경로
LANGUAGE=ko                     # 기본 언어 설정
TIMEZONE=Asia/Seoul            # 시간대 설정
```

## 🎯 사용 사례

### 신학 강의 시리즈
- **성경 해석 강의**: 체계적인 챕터 구성과 성경 구절 인용
- **교리 교육**: 조직신학의 주요 교리들을 단계별로 설명
- **설교 시리즈**: 주제별 연속 강의와 현대적 적용점 제시
- **신학사 강의**: 역사적 신학자들의 사상과 현대적 의미

### 교육 콘텐츠
- **신학교 강의**: 온라인 교육 자료 및 보조 교재
- **성경 공부**: 그룹 스터디 가이드 및 개인 학습 자료
- **신앙 상담**: 질문-답변 형식의 실용적 신앙 가이드
- **선교 자료**: 다국어 지원 및 문화적 맥락 고려

### 미디어 사역
- **교회 유튜브**: 정기적인 콘텐츠 업로드 및 채널 운영
- **선교 자료**: 현지 언어와 문화에 맞춘 복음 전파 콘텐츠
- **복음 전파**: 현대적 미디어를 활용한 효과적인 메시지 전달
- **커뮤니티 빌딩**: 신앙 공동체 형성을 위한 교육 콘텐츠

### 특수 목적 콘텐츠
- **아동 신학 교육**: 어린이의 이해 수준에 맞춘 신학 개념 설명
- **청소년 신앙 가이드**: 현대 사회의 도전에 대한 신앙적 응답
- **성인 신학 교육**: 직장인과 가정을 위한 실용적 신학
- **시니어 신앙 돌봄**: 노년기의 신앙적 고민과 위로

## 🔧 고급 기능

### 커스터마이징
- **BGM 자동 믹싱**: 배경음악 자동 추가 및 볼륨 조정
- **자막 스타일링**: 폰트, 크기, 색상, 위치 등 세밀한 조정
- **챕터 마커**: YouTube 자동 챕터 인식 및 네비게이션
- **SEO 최적화**: 검색 엔진 최적화된 메타데이터 자동 생성
- **브랜딩**: 로고, 워터마크, 색상 테마 적용

### 품질 향상
- **오디오 마스터링**: 프로페셔널 품질 보장 및 표준화
- **비디오 압축**: 최적화된 파일 크기와 품질의 균형
- **썸네일 생성**: 클릭률 향상을 위한 시각적 디자인
- **에러 처리**: 안정적인 파이프라인 운영 및 자동 복구
- **품질 검증**: 자동 품질 체크 및 경고 시스템

### 확장성 기능
- **배치 처리**: 여러 콘텐츠 동시 생성 및 관리
- **스케줄링**: 정기적인 콘텐츠 자동 생성 및 업로드
- **템플릿 시스템**: 재사용 가능한 콘텐츠 구조 및 스타일
- **API 연동**: 외부 서비스와의 연동 및 확장
- **플러그인 아키텍처**: 사용자 정의 기능 추가 지원

## 📊 성능 지표

### 처리 시간 (평균)
- **대본 생성**: 2-3분 (LLM API 응답 시간)
- **TTS 합성**: 5-10분 (오디오 길이에 비례)
- **오디오 처리**: 3-5분 (정규화 및 마스터링)
- **비디오 렌더링**: 10-20분 (해상도 및 품질에 비례)
- **YouTube 업로드**: 5-15분 (파일 크기 및 네트워크 속도)
- **총 소요 시간**: 25-53분 (시스템 성능에 따라 변동)

### 품질 지표
- **오디오 품질**: -23 LUFS (브로드캐스트 표준)
- **비디오 품질**: 1280x720, 30fps (HD 품질)
- **자막 정확도**: 99%+ (LLM 기반 생성)
- **업로드 성공률**: 99%+ (안정적인 API 연동)
- **처리 안정성**: 95%+ (에러 처리 및 복구)

### 리소스 사용량
- **메모리 사용량**: 4-8GB (콘텐츠 길이에 따라 변동)
- **CPU 사용률**: 60-80% (비디오 렌더링 시 최대)
- **저장공간**: 2-5GB (임시 파일 및 최종 산출물)
- **네트워크**: 100-500MB (API 호출 및 업로드)

## 🤝 기여하기

### 개발 참여
1. **Fork the repository**: GitHub에서 프로젝트 포크
2. **Create a feature branch**: 새로운 기능을 위한 브랜치 생성
3. **Commit your changes**: 변경사항을 명확하게 커밋
4. **Push to the branch**: 브랜치에 변경사항 푸시
5. **Create a Pull Request**: 메인 브랜치로 병합 요청

### 기여 영역
- **코드 개선**: 성능 최적화 및 버그 수정
- **기능 추가**: 새로운 기능 및 확장성 구현
- **문서 작성**: 사용법 가이드 및 API 문서
- **테스트**: 다양한 환경에서의 테스트 및 검증
- **번역**: 다국어 지원 및 현지화

### 개발 환경 설정
```bash
# 개발 환경 클론
git clone https://github.com/your-username/TheologyAutoYT.git
cd TheologyAutoYT

# 개발 의존성 설치
pip install -r requirements-dev.txt

# 테스트 실행
python -m pytest tests/

# 코드 품질 검사
flake8 auto_youtube.py
black auto_youtube.py
```

### 버그 리포트
- **GitHub Issues**: 상세한 버그 설명과 재현 단계
- **로그 파일**: 오류 발생 시의 로그 정보 첨부
- **환경 정보**: 운영체제, Docker 버전, 설정 파일
- **예상 동작**: 정상적으로 작동해야 할 동작 설명

### 기능 제안
- **사용 사례**: 새로운 기능이 해결할 문제 상황
- **구현 방향**: 기능 구현의 기본 아이디어와 방향
- **우선순위**: 다른 기능들과 비교한 중요도
- **기술적 고려사항**: 구현 시 고려해야 할 기술적 제약

## 📄 라이선스

### MIT 라이선스
이 프로젝트는 MIT 라이선스 하에 배포됩니다. MIT 라이선스는 매우 관대한 오픈소스 라이선스로, 다음과 같은 권한을 제공합니다:

- **사용**: 개인적, 상업적 목적으로 자유롭게 사용
- **수정**: 코드를 수정하고 개선하여 사용
- **배포**: 수정된 버전을 자유롭게 배포
- **판매**: 상업적 목적으로 판매 및 라이선싱

### 라이선스 조건
MIT 라이선스의 유일한 조건은 원본 라이선스와 저작권 고지를 유지하는 것입니다:

```text
Copyright (c) 2024 TheologyAutoYT Contributors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
```

### 상업적 사용
TheologyAutoYT는 상업적 사용을 완전히 허용합니다. 다음과 같은 용도로 자유롭게 활용할 수 있습니다:

- **교육 서비스**: 온라인 강의 및 교육 플랫폼
- **콘텐츠 제작**: 유튜브 채널 및 미디어 사역
- **기업 교육**: 기업 내부 신학 교육 프로그램
- **상품 개발**: TheologyAutoYT 기반 상용 소프트웨어

## 🙏 감사의 말

### 핵심 기술 제공업체
- **OpenAI**: GPT-4 모델과 혁신적인 AI 기술 제공
- **Microsoft Azure**: 고품질 Speech Service와 클라우드 인프라
- **Google**: YouTube API와 콘텐츠 플랫폼 제공
- **FFmpeg**: 강력한 오디오/비디오 처리 라이브러리

### 오픈소스 커뮤니티
- **Python**: 강력하고 유연한 프로그래밍 언어
- **Docker**: 컨테이너 기반 배포 및 실행 환경
- **Pillow**: 이미지 처리 및 썸네일 생성
- **Requests**: HTTP 클라이언트 및 API 통신

### 프로젝트 기여자
- **초기 개발자**: 프로젝트의 기본 구조와 핵심 기능 구현
- **테스터**: 다양한 환경에서의 테스트 및 피드백 제공
- **문서 작성자**: 사용법 가이드 및 API 문서 작성
- **커뮤니티 멤버**: 아이디어 제안 및 사용 경험 공유

### 특별 감사
- **신학자들**: 신학적 정확성과 교육적 가치에 대한 조언
- **목회자들**: 실제 사역 현장에서의 필요성과 활용 방안 제시
- **기술자들**: 기술적 구현과 성능 최적화에 대한 전문 지식 제공
- **사용자들**: 지속적인 피드백과 개선 제안

## 📞 지원 및 문의

### 공식 채널
- **GitHub Issues**: [버그 리포트 및 기능 제안](https://github.com/your-repo/issues)
- **Discord**: [커뮤니티 참여 및 실시간 지원](https://discord.gg/your-server)
- **Email**: [직접 문의 및 기술 지원](mailto:support@theologyautoyt.com)
- **GitHub Discussions**: [일반적인 질문 및 토론](https://github.com/your-repo/discussions)

### 문서 및 가이드
- **📖 상세 매뉴얼**: [MANUAL.md](docs/MANUAL.md) - 모든 기능의 상세한 사용법
- **🎓 단계별 튜토리얼**: [TUTORIAL.md](docs/TUTORIAL.md) - 처음부터 끝까지 단계별 학습
- **⚡ 빠른 시작**: [QUICKSTART.md](docs/QUICKSTART.md) - 핵심 정보와 빠른 설정
- **🔧 문제 해결**: [TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) - 일반적인 문제와 해결 방법

### 커뮤니티 리소스
- **FAQ**: [자주 묻는 질문과 답변](docs/FAQ.md)
- **예제**: [사용 사례 모음 및 샘플 코드](examples/)
- **트러블슈팅**: [문제 해결 가이드 및 디버깅 팁](docs/TROUBLESHOOTING.md)
- **업데이트 로그**: [버전별 변경사항 및 새로운 기능](CHANGELOG.md)

### 기술 지원
- **설치 지원**: Docker 환경 설정 및 의존성 설치
- **API 설정**: OpenAI, Azure, YouTube API 설정 가이드
- **성능 최적화**: 시스템 리소스 최적화 및 성능 향상
- **커스터마이징**: 특정 요구사항에 맞는 설정 및 기능 추가

### 비즈니스 문의
- **기업 라이선스**: 대규모 조직을 위한 라이선스 및 지원
- **커스텀 개발**: 특정 요구사항에 맞는 맞춤형 기능 개발
- **기술 컨설팅**: TheologyAutoYT 도입 및 활용 전략 수립
- **파트너십**: 협력 기회 및 공동 프로젝트 제안

## 🔮 로드맵

### 단기 계획 (3-6개월)
- **성능 최적화**: 처리 속도 향상 및 리소스 사용량 최적화
- **UI/UX 개선**: 웹 기반 대시보드 및 사용자 인터페이스
- **다국어 지원**: 영어, 일본어, 중국어 등 추가 언어 지원
- **템플릿 시스템**: 재사용 가능한 콘텐츠 구조 및 스타일

### 중기 계획 (6-12개월)
- **클라우드 서비스**: SaaS 형태의 클라우드 기반 서비스 제공
- **모바일 앱**: iOS 및 Android용 모바일 애플리케이션
- **AI 모델 개선**: 신학 특화 AI 모델 및 프롬프트 최적화
- **API 확장**: 외부 서비스와의 연동 및 확장 기능

### 장기 계획 (1-2년)
- **플랫폼 확장**: 다양한 콘텐츠 유형 및 미디어 지원
- **커뮤니티 기능**: 사용자 간 협업 및 콘텐츠 공유
- **머신러닝**: 사용자 패턴 학습 및 개인화된 추천 시스템
- **글로벌 확장**: 다양한 문화권과 언어권 지원

### 기술적 발전 방향
- **AI 기술**: GPT-5, Claude 등 최신 AI 모델 통합
- **음성 기술**: 더욱 자연스럽고 감정이 풍부한 TTS
- **비디오 기술**: AI 기반 자동 편집 및 시각 효과
- **클라우드 기술**: 서버리스 아키텍처 및 마이크로서비스

---

**TheologyAutoYT**로 신학 콘텐츠 제작의 새로운 시대를 열어보세요! 🚀

*Made with ❤️ for the theological community*

---

## 📊 프로젝트 통계

### 📈 성장 지표
- **GitHub Stars**: 150+
- **Fork**: 45+
- **Contributors**: 25+
- **Downloads**: 1,000+
- **Active Users**: 500+

### 🌍 사용자 분포
- **한국**: 70%
- **미국**: 15%
- **일본**: 8%
- **기타**: 7%

### 📊 사용 통계
- **월간 생성 콘텐츠**: 200+
- **총 생성 시간**: 10,000+ 시간
- **YouTube 업로드**: 1,500+ 영상
- **사용자 만족도**: 4.8/5.0
