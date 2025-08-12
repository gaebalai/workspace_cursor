#!/bin/bash

# ===========================================
# Claude Code 위험 명령 검사 스크립트
# ===========================================

set -e

COMMAND="$1"
LOG_FILE="$HOME/.claude_safety.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

# 로그 함수
log_event() {
    echo "[$TIMESTAMP] $1" >> "$LOG_FILE"
}

# 경고 표시 기능
show_alert() {
    local cmd="$1"
    local reason="$2"
    
    cat << EOF

🚨 ========================================
   CLAUDE CODE 안전 경고
🚨 ========================================

⚠️  위험한 명령이 감지되었습니다.

💀 탐지 명령: $cmd
🔍 위험 이유: $reason

EOF
}

# gomi 사용 가능 체크
check_gomi() {
    if command -v gomi >/dev/null 2>&1; then
        return 0
    else
        return 1
    fi
}

# 안전한 대체 명령 제안
suggest_safe_alternative() {
    local cmd="$1"
    
    # rm -rf의 경우
    if [[ "$cmd" =~ rm.*-.*r.*f|rm.*-.*f.*r ]]; then
        if check_gomi; then
            local safe_cmd=$(echo "$cmd" | sed 's/rm -rf/gomi/g' | sed 's/rm -fr/gomi/g')
            echo "✅ 권장되는 안전 명령:"
            echo "🛡️  $safe_cmd"
            echo ""
            echo "💡 gomi는 삭제 된 파일을 복원 할 수 있습니다"
            return 0
        else
            echo "❌ gomi가 설치되지 않았습니다"
            echo "📥 설치: brew install gomi"
            return 1
        fi
    fi
    
    return 1
}

# 사용자 확인
ask_user_confirmation() {
    local cmd="$1"
    local safe_cmd="$2"
    
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "🤔 어느 명령을 실행할까요?"
    echo ""
    echo "1) 🛡️  안전한 명령: $safe_cmd"
    echo "2) ⚠️  원본 명령: $cmd"
    echo "3) ❌ 취소"
    echo ""
    read -p "선택하세요 (1/2/3): " choice
    
    case $choice in
        1)
            echo "✅ 안전한 명령을 실행합니다"
            log_event "SAFE_EXECUTION: $safe_cmd (原本: $cmd)"
            eval "$safe_cmd"
            exit 0
            ;;
        2)
            echo "⚠️  사용자 확인 완료로 원본 명령을 실행합니다"
            read -p "📝 실행 이유를 입력하세요: " reason
            log_event "DANGEROUS_CONFIRMED: $cmd (理由: $reason)"
            eval "$cmd"
            exit 0
            ;;
        3|*)
            echo "❌ 명령 실행을 취소합니다"
            log_event "CANCELLED: $cmd"
            exit 1
            ;;
    esac
}

# 메인 처리
main() {
    if [[ -z "$COMMAND" ]]; then
        echo "사용 방법: $0 <command>"
        exit 1
    fi
    
    log_event "COMMAND_CHECK: $COMMAND"
    
    # 위험 패턴 검사
    
    # 1. rm -rf 패턴
    if [[ "$COMMAND" =~ rm.*-.*r.*f|rm.*-.*f.*r ]]; then
        show_alert "$COMMAND" "완전 삭제 명령(복원 불가능)"
        
        if suggest_safe_alternative "$COMMAND"; then
            safe_cmd=$(echo "$COMMAND" | sed 's/rm -rf/gomi/g' | sed 's/rm -fr/gomi/g')
            ask_user_confirmation "$COMMAND" "$safe_cmd"
        else
            echo "⛔ 위험한 명령 실행을 차단합니다"
            log_event "BLOCKED: $COMMAND (gomi 설치 안됨)"
            exit 1
        fi
    fi
    
    # 2. sudo rm 패턴
    if [[ "$COMMAND" =~ sudo.*rm ]]; then
        show_alert "$COMMAND" "시스템 수준 삭제(높은 권한)"
        
        echo "🚫 sudo rm 명령은 실행을 차단합니다"
        echo "💡 시스템 파일 삭제는 수동으로 신중하게 진행해주세요"
        log_event "BLOCKED: $COMMAND (sudo rm)"
        exit 1
    fi
    
    # 3. chmod 777 패턴
    if [[ "$COMMAND" =~ chmod.*777 ]]; then
        show_alert "$COMMAND" "보안 위험(모든 권한 부여)"
        
        echo "🔒 chmod 777 는 중요한 보안 위험입니다"
        read -p "🤔 정말 실행하시겠습니까? (yes/No): " confirm
        
        if [[ "$confirm" == "yes" ]]; then
            echo "⚠️  사용자 확인 완료로 실행합니다"
            log_event "DANGEROUS_CONFIRMED: $COMMAND (chmod 777)"
            eval "$COMMAND"
        else
            echo "✅ 안전을 위해 실행을 취소합니다"
            log_event "CANCELLED: $COMMAND (chmod 777)"
            exit 1
        fi
    fi
    
    # 4. curl | bash 패턴
    if [[ "$COMMAND" =~ curl.*\|.*bash|wget.*\|.*bash ]]; then
        show_alert "$COMMAND" "미검증 스크립트 실행"
        
        echo "🔍 스크립트 내용을 사전에 확인하는 것을 강력히 권장합니다"
        read -p "🤔 스크립트를 확인했습니까? (yes/No): " confirmed
        
        if [[ "$confirmed" == "yes" ]]; then
            echo "✅ 확인 완료로 실행합니다"
            log_event "PIPE_CONFIRMED: $COMMAND"
            eval "$COMMAND"
        else
            echo "📋 먼저 스크립트 내용을 확인해주세요:"
            local url=$(echo "$COMMAND" | grep -oE 'https?://[^ ]+')
            echo "🔗 $url"
            log_event "CANCELLED: $COMMAND (미확인 스크립트)"
            exit 1
        fi
    fi
    
    # 안전한 명령은 일반적으로 실행
    log_event "SAFE_EXECUTION: $COMMAND"
    eval "$COMMAND"
}

# 스크립트 실행
main "$@" 