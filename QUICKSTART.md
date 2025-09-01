# TheologyAutoYT 퀵스타트

## 🚀 단일 명령으로 프로젝트 생성

```bash
# 프로젝트 루트에서 실행
bash bootstrap.sh
```

## 📋 설정 체크리스트

- [ ] `.env` 파일에 API 키 입력
- [ ] `client_secret.json` 파일 배치
- [ ] YouTube OAuth 인증 완료
- [ ] Docker 이미지 빌드 완료

## 🎯 실행 명령 (한 줄)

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

## 📚 상세 가이드

- `README.md`: 프로젝트 개요 및 기능 설명
- `SETUP_GUIDE.md`: 상세한 설정 및 문제 해결 가이드
- `example_run.sh`: 실행 예시 스크립트

## 🔑 필수 API 서비스

1. **OpenAI**: 텍스트 생성 (GPT-4o-mini 권장)
2. **Azure Speech**: TTS 음성 합성
3. **YouTube Data API**: 영상 업로드

## 💡 핵심 특징

- **완전 자동화**: 대본 목적만 입력하면 끝까지 자동 진행
- **50분 10초 타겟**: 신학 강의에 최적화된 길이
- **한국어 최적화**: Azure 한국어 TTS + 한국어 폰트
- **프로페셔널 품질**: LUFS 정규화, 자막 합성, 썸네일 생성
