#!/bin/bash

# ===========================================
# Claude Code 통합 안전 시스템 v2.1
# ===========================================
# rm -rf 를 gomi 로 자동 변환하는 가장 간단하고 안전한 방법

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🛡️ Claude Code 통합 안전 시스템 설치 시작..."

# 1. gomi 설치 확인
install_gomi() {
    if ! command -v gomi &> /dev/null; then
        echo "📦 gomi 설치 중..."
        if command -v brew &> /dev/null; then
            brew install gomi
        else
            echo "❌ Homebrew가 필요합니다"
            exit 1
        fi
    fi
    echo "✅ gomi: 준비 완료"
}

# 2. 셸 설정 (효과적인 최소 설정)
setup_shell() {
    local shell_config=""
    
    # 셸 감지
    if [[ "$SHELL" == *"zsh"* ]]; then
        shell_config="$HOME/.zshrc"
    elif [[ "$SHELL" == *"bash"* ]]; then
        shell_config="$HOME/.bashrc"
    else
        echo "❌ 지원되지 않는 셸: $SHELL"
        exit 1
    fi
    
    # 백업
    cp "$shell_config" "${shell_config}.backup.$(date +%Y%m%d_%H%M%S)"
    
    # 기존 설정 정리
    sed -i '' '/# CLAUDE SAFETY START/,/# CLAUDE SAFETY END/d' "$shell_config" 2>/dev/null || true
    
    # 새 설정 추가
    cat >> "$shell_config" << 'EOF'

# CLAUDE SAFETY START 
# rm -rf 를 자동으로 gomi 로 변환
rm() {
    # -rf 패턴 감지
    if [[ "$*" =~ -rf|-fr ]] || ([[ "$*" =~ -r ]] && [[ "$*" =~ -f ]]); then
        echo "🔄 rm -rf → gomi (복원 가능한 삭제)"
        command gomi "$@"
    else
        command /bin/rm "$@"
    fi
}
export -f rm
# CLAUDE SAFETY END

EOF
    
    echo "✅ 설정 완료: $shell_config"
}

# 3. 동작 확인
test_setup() {
    echo ""
    echo "🧪 動作テスト..."
    
    # 테스트 파일 생성
    local test_file="/tmp/test_safety_$$"
    echo "test" > "$test_file"
    
    # 새 셸에서 테스트
    if bash -c "source ~/.zshrc 2>/dev/null || source ~/.bashrc 2>/dev/null; rm -rf $test_file 2>&1 | grep -q gomi"; then
        echo "✅ 동작 확인: 정상 작동"
    else
        echo "⚠️  수동으로 source ~/.zshrc 명령을 실행해야 할 수 있습니다."
    fi
    
    # gomi 휴지통 비우기
    gomi empty --all -f 2>/dev/null || true
}

# 4. 사용 방법 안내
show_usage() {
    cat << 'EOF'

🎉 설치 완료!

📋 사용 방법:
1. source ~/.zshrc  (または source ~/.bashrc)
2. 이제 rm -rf 명령은 자동으로 gomi 로 변환됩니다.

🗑️ gomi 명령어:
• gomi list    - 삭제된 파일 목록 보기
• gomi restore - 파일 복원
• gomi empty   - 휴지통 비우기

💡 Claude Code가 rm -rf를 실행하더라도 안전하게 복원 가능합니다.

EOF
}

# 메인 실행
main() {
    install_gomi
    setup_shell
    test_setup
    show_usage
}

main "$@" 