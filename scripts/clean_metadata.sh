#!/bin/bash

# macOS 메타데이터 파일 자동 정리 스크립트

echo "🧹 macOS 메타데이터 파일 정리 중..."

# ._ 파일 삭제
find . -name "._*" -type f -delete 2>/dev/null

# .DS_Store 파일 삭제
find . -name ".DS_Store" -type f -delete 2>/dev/null

# 삭제된 파일 수 계산
DELETED_COUNT=$(find . -name "._*" -o -name ".DS_Store" | wc -l)

echo "✅ 정리 완료! ${DELETED_COUNT}개의 메타데이터 파일이 제거되었습니다."

# Git 상태 확인
if [ -d ".git" ]; then
    echo ""
    echo "📊 Git 상태:"
    git status --porcelain | grep -E "^\?\? \._|^\?\? \.DS_Store" || echo "깨끗합니다!"
fi
