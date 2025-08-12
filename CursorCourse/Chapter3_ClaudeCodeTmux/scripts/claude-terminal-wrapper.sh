#!/bin/bash

# ===========================================
# Claude Code 터미널 래퍼
# ===========================================

# 원본 쉘 설정 읽기
if [ -f "$HOME/.bashrc" ]; then
    source "$HOME/.bashrc"
fi

if [ -f "$HOME/.zshrc" ]; then
    source "$HOME/.zshrc"
fi

# Claude Code 안전 설정
export CLAUDE_SAFETY_ENABLED=true
export CLAUDE_SAFETY_HOOK="$(dirname "$0")/check-dangerous-command.sh"
export CLAUDE_SAFETY_LOG="$HOME/.claude_safety.log"

# 명령 인터셉트 함수
claude_safe_exec() {
    local cmd="$*"
    
    # 위험 명령 확인
    if [[ "$cmd" =~ rm.*-.*r.*f|sudo.*rm|chmod.*777|curl.*\|.*bash ]]; then
        echo "🛡️ Claude Safety: 위험 명령을 감지했습니다"
        "$CLAUDE_SAFETY_HOOK" "$cmd"
    else
        # 안전한 명령은 그대로 실행
        eval "$cmd"
    fi
}

# rm 명령 오버라이드
rm() {
    claude_safe_exec "rm $*"
}

# sudo 명령 오버라이드
sudo() {
    if [[ "$1" == "rm" ]]; then
        claude_safe_exec "sudo $*"
    else
        command sudo "$@"
    fi
}

# chmod 명령 오버라이드
chmod() {
    if [[ "$*" =~ 777 ]]; then
        claude_safe_exec "chmod $*"
    else
        command chmod "$@"
    fi
}

# 세션 시작 메시지
echo "🛡️ Claude Code 안전 터미널 시작"
echo "✅ 위험 명령 감지 기능이 활성화되었습니다"

# gomi 사용 가능 체크
if command -v gomi >/dev/null 2>&1; then
    echo "✅ gomi (안전 삭제) 사용 가능"
else
    echo "⚠️  gomi 설치 안됨 - 'brew install gomi' 권장"
fi

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" 