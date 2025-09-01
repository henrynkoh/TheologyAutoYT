#!/bin/bash

# TheologyAutoYT 실행 예시
# 이 스크립트는 "대본의 목적"만 입력하면 전체 파이프라인이 자동으로 진행됩니다.

echo "TheologyAutoYT 실행 예시"
echo "=========================="

# 실행 예시 (한 줄로 복사-붙여넣기 가능)
echo
echo "아래 명령을 복사-붙여넣기하여 실행하세요:"
echo
echo "docker run --rm --name theology_run \\"
echo " --env-file .env \\"
echo " -e PURPOSE=\"베드로는 할례자의 사도로, 바울은 무할례자의 사도로 하나님께서 사용하셨다는 관점을 바르게 이해하면, 성경에서 모순처럼 보이는 부분들을 바르게 해석하고 잘못된 신앙관의 위험에서 벗어날 수 있다. 은혜복음과 왕국복음을 바르게 구분하여(딤후 2:15) 성경을 읽는 것이 하나님의 뜻을 바르게 이해하는 척도라는 점을 명확히 제시한다.\" \\"
echo " -v \"\$(pwd)/input\":/app/input \\"
echo " -v \"\$(pwd)/output\":/app/output \\"
echo " -v \"\$(pwd)/data\":/app/data \\"
echo " -v \"\$(pwd)/logs\":/app/logs \\"
echo " -v \"\$(pwd)/client_secret.json\":/app/client_secret.json:ro \\"
echo " theology_autoyt:latest python auto_youtube.py"
echo
echo "또는 다른 주제로 실행하려면 PURPOSE 부분만 변경하세요."
