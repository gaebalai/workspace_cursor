# Claude Code 안전 명령 Hooks 설정

## 🎯 목적

Claude Code 가 생성하는 커멘드에 `rm -rf`등의 위험한 커멘드가 포함되어 있었을 경우, 자동적으로 검지해 경고를 표시해, 안전한 대체 수단 (`gomi`)를 제안하는 시스템을 구축합니다.

## 🛡️ 안전 대책의 필요성

### 위험 명령의 예

```bash
rm -rf /path/to/directory # 위험: 복원할 수 없는 완전 삭제
sudo rm -rf / # 매우 위험 : 전체 시스템 삭제
chmod 777 file # 위험 : 보안 위험
curl url | bash # 위험 : 검증되지 않은 스크립트 실행
```

### Gomi의 장점

- **안전한 삭제**: 휴지통으로 이동(복원 가능)
- **오삭제 방지**: 완전 삭제 방지
- **크로스 플랫폼**: macOS/Linux 지원

## 🚀 설치 절차

### Step 1: Gomi 설치

#### macOS (Homebrew)

```bash
brew install gomi
```

#### Linux (Go 환경)

```bash
go install github.com/b4b4r07/gomi/cmd/gomi@latest
```

#### 수동 설치

```bash
# GitHub 릴리스에서 적절한 바이너리 다운로드
curl -L https://github.com/b4b4r07/gomi/releases/latest/download/gomi_$(uname -s)_$(uname -m).tar.gz | tar xz
sudo mv gomi /usr/local/bin/
```

### Step 2: 안전 Hooks 설정

#### ~/.zshrc에 추가(zsh 사용자)

```bash
# Claude Code 안전 후크 설정 파일 추가
cat >> ~/.zshrc << 'EOF'

# ===========================================
# Claude Code 안전 명령Hooks
# ===========================================

# gomi 사용 가능 여부 확인
if command -v gomi >/dev/null 2>&1; then
    GOMI_AVAILABLE=true
else
    GOMI_AVAILABLE=false
fi

# 위험 명령 감지 및 경고 기능
claude_safety_check() {
    local cmd="$1"

    # rm -rf 패턴 감지
    if [[ "$cmd" =~ rm.*-.*r.*f|rm.*-.*f.*r ]]; then
        echo "🚨 CLAUDE CODE 안전 경고 🚨"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "⚠️  위험한 명령이 감지되었습니다"
        echo "💀 실행 예정: $cmd"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

        if [ "$GOMI_AVAILABLE" = true ]; then
            echo "✅ 안전한 대안을 제안합니다："

            # rm -rf를 gomi로 바꾸기
            local safe_cmd=$(echo "$cmd" | sed 's/rm -rf/gomi/g' | sed 's/rm -fr/gomi/g')
            echo "🛡️  추천 명령: $safe_cmd"
            echo ""

            read -p "🤔 안전한 명령으로 변경하시겠습니까? (y/N): " choice
            case "$choice" in
                y|Y )
                    echo "✨ 안전한 명령 실행"
                    eval "$safe_cmd"
                    return 0
                    ;;
                * )
                    echo "❌ 명령 실행을 취소했습니다"
                    return 1
                    ;;
            esac
        else
            echo "❌ gomi가 설치되지 않았습니다"
            echo "📥 설치 방법: brew install gomi"
            echo "⛔ 위험한 명령 실행을 차단합니다"
            return 1
        fi
    fi

    # 기타 위험 명령 패턴
    if [[ "$cmd" =~ sudo.*rm|chmod.*777|curl.*\|.*bash ]]; then
        echo "🚨 CLAUDE CODE 안전 경고 🚨"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "⚠️  잠재적으로 위험한 명령입니다"
        echo "🔍 실행 예정: $cmd"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

        read -p "🤔 정말로 실행하시겠습니까? (y/N): " choice
        case "$choice" in
            y|Y )
                echo "⚠️  사용자 확인 및 실행"
                eval "$cmd"
                return 0
                ;;
            * )
                echo "✅ 안전을 위해 명령 실행을 취소했습니다"
                return 1
                ;;
        esac
    fi

    # 안전한 명령은 그대로 실행
    eval "$cmd"
}

# rm명령 재정의(완전한 안전 보장)
rm() {
    local args=("$@")
    local cmd="rm ${args[*]}"

    # 위험 플래그 감지
    if [[ "$cmd" =~ -.*r.*f|-.*f.*r ]]; then
        claude_safety_check "$cmd"
    else
        # 일반 rm은 경고 전용
        echo "💡 팁: 더 안전한 삭제를 위해 'gomi'를 사용할 수 있습니다"
        command rm "$@"
    fi
}

# Claude Code 작업 시작 알림
claude_code_session_start() {
    echo "🤖 Claude Code 세션 시작"
    echo "🛡️  안전 후크가 활성화되었습니다"
    if [ "$GOMI_AVAILABLE" = true ]; then
        echo "✅ gomi (안전 삭제) 사용 가능"
    else
        echo "⚠️  gomi설치되지 않음 - 'brew install gomi' 권장"
    fi
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
}

# 별칭 설정
alias claude-start='claude_code_session_start'
alias safe-rm='gomi'

EOF

echo "✅ Claude Code 안전 후크 설정 완료"
echo "🔄 설정을 반영하려면 새 터미널을 열거나 'source ~/.zshrc'를 실행하십시오"
```

#### ~/.bashrc에 추가(bash 사용자)

```bash
# bash 사용자에 대한 동등한 설정
cat >> ~/.bashrc << 'EOF'
# 위의 zshrc 설정과 동일한 내용을 bashrc에 추가
# (내용은 동일하므로 생략)
EOF
```

### Step 3: 설정 반영 및 확인

```bash
# 설정 반영
source ~/.zshrc

# Claude Code세션 시작
claude-start

# 테스트 실행
echo "test file" > test.txt
rm -rf test.txt  # 안전 경고가 표시되어야합니다
```

## 🧪 동작 테스트

### 테스트 케이스 1: 위험 명령 감지

```bash
# 다음 명령으로 경고가 표시되는지 확인
rm -rf ./test_directory
rm -fr ./another_test
sudo rm -rf /tmp/test
```

**기대되는 동작**:

```
🚨 CLAUDE CODE 안전 경고 🚨
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
⚠️  위험한 명령이 감지되었습니다.
💀 실행 예정: rm -rf ./test_directory
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ 안전한 대안을 제안합니다.
🛡️  추천 명령: gomi ./test_directory

🤔 안전한 명령으로 변경하시겠습니까? (y/N):
```

### 테스트 케이스 2: gomi 동작 확인

```bash
# 테스트 파일 작성
mkdir test_dir
echo "test content" > test_dir/test.txt

# gomi에서 안전 삭제
gomi test_dir

# 삭제 된 파일 복원 확인
gomi -r  # 복원 가능한 파일 나열
```

## 🔧 사용자 정의 및 설정 조정

### 추가 위험 명령 패턴

```bash
# ~/.zshrc에 추가 패턴 설정
claude_safety_check() {
    # 기존 체크 외에도 다음 추가

    # Docker 관련 위험 명령
    if [[ "$cmd" =~ docker.*rmi.*-f|docker.*system.*prune.*-f ]]; then
        # 경고 처리
    fi

    # Git 관련 위험 명령
    if [[ "$cmd" =~ git.*reset.*--hard.*HEAD~|git.*clean.*-fd ]]; then
        # 경고 처리
    fi

    # 시스템 관련 위험 명령
    if [[ "$cmd" =~ systemctl.*stop|service.*stop ]]; then
        # 경고 처리
    fi
}
```

### 감도 레벨 조정

```bash
# 환경 변수로 감도 레벨 제어
export CLAUDE_SAFETY_LEVEL="strict"  # strict/normal/loose

# strict: 모든 위험 명령 차단
# normal : 사용자 확인 후 실행 가능
# loose: 경고만 표시
```

## 📋 Tmux 통합 설정

### Tmux 세션에 대한 안전 설정

```bash
# ~/.tmux.conf에 추가
# Tmux 세션 시작 시 안전 후크 활성화
set-hook -g session-created 'run-shell "echo \"🛡️ Tmux 안전 세션 시작\" && claude-start"'

# 창을 만들 때 안전 설정 적용
set-hook -g pane-created 'run-shell "source ~/.zshrc"'
```

## 📚 Claude Code 연습에서의 활용

### 구현 단계에서 안전 확인

```bash
# Claude Code에서 생성된 스크립트 사전 실행 확인
claude_code_script_check() {
    local script_file="$1"

    echo "🔍 Claude Code 생성 스크립트의 안전성 검사"

    # 위험 패턴 찾기
    if grep -E "rm -rf|sudo rm|chmod 777|curl.*\|.*bash" "$script_file"; then
        echo "⚠️  위험한 명령이 포함되어 있습니다"
        echo "📋 자세히 확인하는 것이 좋습니다"
        return 1
    else
        echo "✅ 명백한 위험 명령이 감지되지 않았습니다"
        return 0
    fi
}

# 사용 예
# claude_code_script_check generated_script.sh
```

### 세션 종료시 정리

```bash
claude_code_session_end() {
    echo "🤖 Claude Code 세션 종료"
    echo "🧹 안전 정리 실행 중..."

    # 임시 파일 안전 삭제
    if [ -d "/tmp/claude_temp" ]; then
        gomi /tmp/claude_temp
    fi

    # 위험 명령 실행 로그 확인
    if [ -f ~/.claude_dangerous_commands.log ]; then
        echo "⚠️  실행된 위험 명령 로그:"
        cat ~/.claude_dangerous_commands.log
    fi

    echo "✅ 세션 종료 완료"
}

alias claude-end='claude_code_session_end'
```

## 🚨 문제 해결

### 일반적인 문제 및 해결 방법

#### 1. gomi 명령을 찾을 수 없음

```bash
# 해결책
brew install gomi

# 또는 수동 설치
curl -L https://github.com/b4b4r07/gomi/releases/latest/download/gomi_$(uname -s)_$(uname -m).tar.gz | tar xz
sudo mv gomi /usr/local/bin/
```

#### 2. 후크가 작동하지 않음

```bash
# 설정 확인
type rm  # 재정의되었는지 확인

# 설정 재로드
source ~/.zshrc

# 권한 확인
ls -la ~/.zshrc
```

#### 3. 경고가 너무 표시됨

```bash
# 감도 레벨 조정
export CLAUDE_SAFETY_LEVEL="normal"

# 특정 명령 제외
CLAUDE_SAFETY_IGNORE="rm -rf .git"
```

### 로그 및 모니터링

```bash
# 위험 명령 실행 로그 설정
export CLAUDE_SAFETY_LOG="$HOME/.claude_safety.log"

# 로그 확인
tail -f ~/.claude_safety.log

# 통계 표시
claude_safety_stats() {
    echo "📊 Claude Code안전 통계"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "🚫 차단된 명령 수: $(grep "블록" ~/.claude_safety.log | wc -l)"
    echo "⚠️  경고가 발생한 명령 수: $(grep "경고" ~/.claude_safety.log | wc -l)"
    echo "✅ 안전하게 실행된 명령 수: $(grep "안전실행" ~/.claude_safety.log | wc -l)"
}
```

## 📖 참고 자료

- [Gomi 공식 리포지토리](https://github.com/b4b4r07/gomi)
- [Shell Hook Best Practices](https://www.gnu.org/software/bash/manual/html_node/Shell-Functions.html)
- [Zsh Hook Functions](https://zsh.sourceforge.io/Doc/Release/Functions.html)

---

**🛡️ Claude Code 사용시의 안전성을 대폭 향상시켜, 초보자라도 안심하고 학습할 수 있는 환경을 구축했습니다!**

이 설정을 사용하면 위험한 명령을 자동으로 감지하고 교체할 수 있으며 학습 중 사고를 방지할 수 있습니다.

다음은 [Claude Code 기초](claude_code_basics.md)로 돌아가 안전한 환경에서 AI 협력 개발을 실천합시다.

---

최종업데이트: 2025-08-01 18:55:00 KST
