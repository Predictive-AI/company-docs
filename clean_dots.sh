#!/bin/bash

# ._ 파일 정리 스크립트
# macOS에서 자동 생성되는 메타데이터 파일들을 삭제합니다.

echo "🧹 macOS 메타데이터 파일 정리 시작..."

# 현재 디렉토리와 하위 디렉토리의 ._ 파일 개수 확인
BEFORE_COUNT=$(find . -name "._*" -type f 2>/dev/null | wc -l)

echo "📊 발견된 ._ 파일: ${BEFORE_COUNT}개"

if [ $BEFORE_COUNT -eq 0 ]; then
    echo "✨ 정리할 ._ 파일이 없습니다!"
    exit 0
fi

# ._ 파일들 삭제
echo "🗑️  ._ 파일들을 삭제 중..."
find . -name "._*" -type f -delete 2>/dev/null

# 삭제 후 확인
AFTER_COUNT=$(find . -name "._*" -type f 2>/dev/null | wc -l)
DELETED_COUNT=$((BEFORE_COUNT - AFTER_COUNT))

echo "✅ 완료! ${DELETED_COUNT}개의 ._ 파일이 삭제되었습니다."

# Git 상태 확인 (선택사항)
if [ -d ".git" ]; then
    echo ""
    echo "📋 Git 상태 확인:"
    UNSTAGED=$(git status --porcelain 2>/dev/null | grep "^??.*\._" | wc -l)
    if [ "$UNSTAGED" -eq 0 ]; then
        echo "✅ Git에 추적되지 않은 ._ 파일이 없습니다."
    else
        echo "⚠️  Git에 ${UNSTAGED}개의 ._ 파일이 추적되지 않은 상태로 남아있습니다."
    fi
fi

echo ""
echo "🎉 정리 완료!"
