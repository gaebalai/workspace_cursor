# !/bin/bash

# ===========================================

# Claude Code 위험 명령 체크 스크립트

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

⚠️ 위험한 명령이 감지되었습니다.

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
    echo "🤔 어느 쪽을 실행 하시겠습니까?"
    echo ""
    echo "1) 🛡️  안전한 명령: $safe_cmd"
    echo "2) ⚠️  원래 명령: $cmd"
    echo "3) ❌ 취소"
    echo ""
    read -p "선택하십시오 (1/2/3): " choice

    case $choice in
        1)
            echo "✅ 안전한 명령 실행"
            log_event "SAFE_EXECUTION: $safe_cmd (원본: $cmd)"
            eval "$safe_cmd"
            exit 0
            ;;
        2)
            echo "⚠️  사용자가 확인하고 원래 명령을 실행합니다"
            read -p "📝 실행 이유를 입력하세요: " reason
            log_event "DANGEROUS_CONFIRMED: $cmd (이유: $reason)"
            eval "$cmd"
            exit 0
            ;;
        3|*)
            echo "❌ 명령 실행을 취소했습니다"
            log_event "CANCELLED: $cmd"
            exit 1
            ;;
    esac

}

# 메인 처리

main() {
if [[-z "$COMMAND"]]; then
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
            log_event "BLOCKED: $COMMAND (gomi미설치)"
            exit 1
        fi
    fi

    # 2. sudo rm 패턴
    if [[ "$COMMAND" =~ sudo.*rm ]]; then
        show_alert "$COMMAND" "시스템 수준 삭제(높은 권한)"

        echo "🚫 sudo rm 명령은 실행을 차단합니다"
        echo "💡 시스템 파일 삭제를 수동으로 신중하게 수행하십시오"
        log_event "BLOCKED: $COMMAND (sudo rm)"
        exit 1
    fi

    # 3. chmod 777 패턴
    if [[ "$COMMAND" =~ chmod.*777 ]]; then
        show_alert "$COMMAND" "보안 위험(모든 권한 부여)"

        echo "🔒 chmod 777은 심각한 보안 위험입니다"
        read -p "🤔 정말 실행하시겠습니까? (yes/No): " confirm

        if [[ "$confirm" == "yes" ]]; then
            echo "⚠️  사용자 확인 및 실행"
            log_event "DANGEROUS_CONFIRMED: $COMMAND (chmod 777)"
            eval "$COMMAND"
        else
            echo "✅ 안전을 위해 실행을 취소했습니다"
            log_event "CANCELLED: $COMMAND (chmod 777)"
            exit 1
        fi
    fi

    # 4. curl | bash 패턴
    if [[ "$COMMAND" =~ curl.*\|.*bash|wget.*\|.*bash ]]; then
        show_alert "$COMMAND" "확인되지 않은 스크립트 실행"

        echo "🔍 스크립트의 내용을 미리 확인하는 것이 좋습니다"
        read -p "🤔 스크립트를 확인하셨습니까? (yes/No): " confirmed

        if [[ "$confirmed" == "yes" ]]; then
            echo "✅ 확인됨으로 실행"
            log_event "PIPE_CONFIRMED: $COMMAND"
            eval "$COMMAND"
        else
            echo "📋 먼저 스크립트의 내용을 확인하십시오:"
            local url=$(echo "$COMMAND" | grep -oE 'https?://[^ ]+')
            echo "🔗 $url"
            log_event "CANCELLED: $COMMAND (미확인 스크립트)"
            exit 1
        fi
    fi

    # 안전한 명령은 일반적으로 실행됩니다
    log_event "SAFE_EXECUTION: $COMMAND"
    eval "$COMMAND"

}

# 스크립트 실행

main "$@"

# settings.json 기반 Claude Code 안전 설정

## 🎯 개요

Cursor/VSCode의 `settings.json` 을 사용하여 Claude Code 사용시 위험 명령 감지 및 대체 시스템을 통합적으로 관리합니다.

## 📁 파일 구성

```
.vscode/
├── settings.json # 메인 설정 파일
├── tasks.json # 사용자 지정 작업 정의
└── keybindings.json # 키 바인딩 설정

scripts/
├── check-dangerous-command.sh # 위험 명령 체크 스크립트
├── setup-safety-hooks.sh # 초기 설정 스크립트
└── claude-terminal-wrapper.sh # 터미널 래퍼
```

## 🚀 Step 1: 위험 명령 체크 스크립트 설치

### scripts/check-dangerous-command.sh 만들기

이전 섹션에서 만든 스크립트를 배치하고 실행 권한을 부여합니다.

```bash
# 스크립트 디렉토리 작성
mkdir -p scripts

# 실행 권한 부여
chmod +x scripts/check-dangerous-command.sh

# 경로 확인
which check-dangerous-command.sh
```

## 🛠️ Step 2: settings.json 설정

### .vscode/settings.json

```json
{
  "// ==========================================": "",
  "// Claude Code 안전 설정": "",
  "// ==========================================": "",

  "claude.safety": {
    "enabled": true,
    "hookScript": "${workspaceFolder}/scripts/check-dangerous-command.sh",
    "logFile": "${env:HOME}/.claude_safety.log",
    "level": "strict"
  },

  "// 터미널 통합 설정": "",
  "terminal.integrated.profiles.osx": {
    "Claude-Safe-Bash": {
      "path": "/bin/bash",
      "args": [
        "--rcfile",
        "${workspaceFolder}/scripts/claude-terminal-wrapper.sh"
      ],
      "icon": "shield",
      "color": "terminal.ansiGreen"
    },
    "Claude-Safe-Zsh": {
      "path": "/bin/zsh",
      "args": [
        "-c",
        "source ${workspaceFolder}/scripts/claude-terminal-wrapper.sh && exec zsh"
      ],
      "icon": "shield",
      "color": "terminal.ansiGreen"
    }
  },

  "terminal.integrated.profiles.linux": {
    "Claude-Safe-Bash": {
      "path": "/bin/bash",
      "args": [
        "--rcfile",
        "${workspaceFolder}/scripts/claude-terminal-wrapper.sh"
      ],
      "icon": "shield",
      "color": "terminal.ansiGreen"
    }
  },

  "// 기본 프로필": "",
  "terminal.integrated.defaultProfile.osx": "Claude-Safe-Zsh",
  "terminal.integrated.defaultProfile.linux": "Claude-Safe-Bash",

  "// 터미널 작동 설정": "",
  "terminal.integrated.confirmOnExit": "hasChildProcesses",
  "terminal.integrated.enableBell": true,
  "terminal.integrated.bellDuration": 1000,

  "// Claude Code 고유 설정": "",
  "claude.commands": {
    "preExecutionHook": "${workspaceFolder}/scripts/check-dangerous-command.sh",
    "safeMode": true,
    "autoGomiSuggestion": true
  },

  "// 보안 설정": "",
  "security.workspace.trust.untrustedFiles": "prompt",
  "security.workspace.trust.banner": "always",

  "// 작업공간별": "",
  "files.watcherExclude": {
    "**/.claude_safety.log": true
  },

  "// 탐색기 설정": "",
  "explorer.decorations.badges": true,
  "explorer.decorations.colors": true,

  "// 편집기 설정": "",
  "editor.rulers": [80, 120],
  "editor.bracketPairColorization.enabled": true,

  "// 위험 패턴 하이라이트": "",
  "editor.tokenColorCustomizations": {
    "textMateRules": [
      {
        "scope": "comment.line.danger",
        "settings": {
          "foreground": "#ff6b6b",
          "fontStyle": "bold"
        }
      }
    ]
  }
}
```

## 📋 Step 3: 태스크 정의(tasks.json）

### .vscode/tasks.json

```json
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "🛡️ Claude Safety Check",
      "type": "shell",
      "command": "${workspaceFolder}/scripts/check-dangerous-command.sh",
      "args": ["${input:commandToCheck}"],
      "group": "build",
      "presentation": {
        "echo": true,
        "reveal": "always",
        "focus": false,
        "panel": "shared",
        "showReuseMessage": true,
        "clear": false
      },
      "problemMatcher": []
    },
    {
      "label": "🚀 Claude Code Session Start",
      "type": "shell",
      "command": "echo",
      "args": [
        "🤖 Claude Code 세션 시작\n🛡️ 안전 훅이 활성화되었습니다\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
      ],
      "group": "build",
      "presentation": {
        "echo": false,
        "reveal": "always",
        "focus": false,
        "panel": "shared"
      }
    },
    {
      "label": "📊 Safety Log Analysis",
      "type": "shell",
      "command": "tail",
      "args": ["-n", "50", "$HOME/.claude_safety.log"],
      "group": "test",
      "presentation": {
        "echo": true,
        "reveal": "always",
        "focus": true,
        "panel": "new"
      }
    },
    {
      "label": "🧹 Safety Environment Setup",
      "type": "shell",
      "command": "${workspaceFolder}/scripts/setup-safety-hooks.sh",
      "group": "build",
      "presentation": {
        "echo": true,
        "reveal": "always",
        "focus": true
      },
      "dependsOn": [],
      "runOptions": {
        "runOn": "folderOpen"
      }
    }
  ],
  "inputs": [
    {
      "id": "commandToCheck",
      "description": "확인할 명령을 입력하세요",
      "default": "rm -rf test/",
      "type": "promptString"
    }
  ]
}
```

## ⌨️ Step 4: 키 바인딩 설정

### .vscode/keybindings.json

```json
[
  {
    "key": "ctrl+shift+s",
    "command": "workbench.action.tasks.runTask",
    "args": "🛡️ Claude Safety Check",
    "when": "terminalFocus"
  },
  {
    "key": "ctrl+shift+c",
    "command": "workbench.action.tasks.runTask",
    "args": "🚀 Claude Code Session Start"
  },
  {
    "key": "ctrl+shift+l",
    "command": "workbench.action.tasks.runTask",
    "args": "📊 Safety Log Analysis"
  },
  {
    "key": "ctrl+alt+t",
    "command": "workbench.action.terminal.newWithProfile",
    "args": {
      "profileName": "Claude-Safe-Zsh"
    }
  }
]
```

## 🔧 Step 5: 터미널 래퍼 스크립트

### scripts/claude-terminal-wrapper.sh

```bash
#!/bin/bash

# ===========================================
# Claude Code 터미널 래퍼
# ===========================================

# 원래 쉘 설정 로드
if [ -f "$HOME/.bashrc" ]; then
    source "$HOME/.bashrc"
fi

if [ -f "$HOME/.zshrc" ]; then
    source "$HOME/.zshrc"
fi

# Claude Code안전 설정
export CLAUDE_SAFETY_ENABLED=true
export CLAUDE_SAFETY_HOOK="$(dirname "$0")/check-dangerous-command.sh"
export CLAUDE_SAFETY_LOG="$HOME/.claude_safety.log"

# 명령 인터셉트 함수
claude_safe_exec() {
    local cmd="$*"

    # 위험 명령 또는 확인
    if [[ "$cmd" =~ rm.*-.*r.*f|sudo.*rm|chmod.*777|curl.*\|.*bash ]]; then
        echo "🛡️ Claude Safety: 危険コマンドを検知しました"
        "$CLAUDE_SAFETY_HOOK" "$cmd"
    else
        # 안전한 명령은 그대로 실행
        eval "$cmd"
    fi
}

# rm 명령 재정의
rm() {
    claude_safe_exec "rm $*"
}

# sudo 명령 재정의
sudo() {
    if [[ "$1" == "rm" ]]; then
        claude_safe_exec "sudo $*"
    else
        command sudo "$@"
    fi
}

# chmod 명령 재정의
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

# gomi 가용성 확인
if command -v gomi >/dev/null 2>&1; then
    echo "✅ gomi (안전 삭제) 사용 가능"
else
    echo "⚠️  gomi설치되지 않음 - 'brew install gomi' 권장"
fi

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
```

## 🔄 Step 6: 자동 설정 스크립트

### scripts/setup-safety-hooks.sh

```bash
#!/bin/bash

# ===========================================
# Claude Code 안전 설정 자동 설정
# ===========================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(dirname "$SCRIPT_DIR")"

echo "🛡️ Claude Code 안전 설정 설정 중..."

# 1. gomi설치 확인
if ! command -v gomi >/dev/null 2>&1; then
    echo "📥 gomi설치 중...."
    if command -v brew >/dev/null 2>&1; then
        brew install gomi
    else
        echo "❌ Homebrew를 찾을 수 없습니다. 수동으로 gomi를 설치하십시오."
        echo "   https://github.com/b4b4r07/gomi"
    fi
fi

# 2. 실행 권한 부여
chmod +x "$SCRIPT_DIR/check-dangerous-command.sh"
chmod +x "$SCRIPT_DIR/claude-terminal-wrapper.sh"

# 3. .vscode 디렉토리 만들기
mkdir -p "$WORKSPACE_ROOT/.vscode"

# 4. 설정 파일의 존재 확인
if [ ! -f "$WORKSPACE_ROOT/.vscode/settings.json" ]; then
    echo "⚠️  settings.json을 찾을 수 없습니다. 샘플 설정을 확인하십시오."
fi

# 5. 로그 파일 초기화
touch "$HOME/.claude_safety.log"

# 6. 동작 테스트
echo "🧪 동작 테스트 실행 중..."
echo "test content" > /tmp/test_safety_file.txt

# 테스트 명령 실행
if "$SCRIPT_DIR/check-dangerous-command.sh" "ls /tmp/test_safety_file.txt" >/dev/null 2>&1; then
    echo "✅ 안전 명령 테스트: 정상"
else
    echo "❌ 안전 명령 테스트: 실패"
fi

# 정리
rm -f /tmp/test_safety_file.txt

echo "🎉 Claude Code 안전 설정 설정이 완료되었습니다!"
echo ""
echo "📋 다음 단계:"
echo "1. Cursor/VSCode를 다시 시작하십시오"
echo "2. Ctrl+Shift+C로 Claude Code 세션 시작"
echo "3. 새로운 터미널에서 안전 기능 테스트"
echo ""
echo "🔗 상세: https://your-repo.com/claude-safety-guide"
```

## 🧪 Step 7: 동작 테스트

### 기본 동작 확인

```bash
# 1. 설치 스크립트 실행
./scripts/setup-safety-hooks.sh

# 2. Cursor/VSCode재부팅

# 3. 새로운 터미널 열기 (안전 프로필 사용)

# 4. 위험 명령 테스트
rm -rf test_directory  # 경고가 표시되어야 합니다.

# 5. 작업 실행 테스트
# Ctrl+Shift+P → "Tasks: Run Task" → "🛡️ Claude Safety Check"
```

### 예상되는 동작

```
🛡️ Claude Code 안전 터미널 시작
✅ 위험 명령 감지 기능이 유효합니다.
✅ gomi (안전 삭제) 사용 가능
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

$ rm -rf test_directory

🚨 ========================================
   CLAUDE CODE 안전 경고
🚨 ========================================

⚠️  위험한 명령이 감지되었습니다.

💀 검색 명령: rm -rf test_directory
🔍 위험 이유: 완전 삭제 명령(복원 불가능)

✅ 권장되는 안전 명령:
🛡️  gomi test_directory

💡 gomi는 삭제 된 파일을 복원 할 수 있습니다

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🤔 어느 것을 실행 하시겠습니까?

1) 🛡️  안전한 명령: gomi test_directory
2) ⚠️  원래 명령: rm -rf test_directory
3) ❌ 취소

선택 (1/2/3):
```

## 🔧 사용자 정의 및 확장

### 위험 패턴 추가

`check-dangerous-command.sh` 에 새로운 패턴 추가 :

```bash
# Docker 관련 위험 명령
if [[ "$COMMAND" =~ docker.*rmi.*-f|docker.*system.*prune.*-f ]]; then
    show_alert "$COMMAND" "Docker強制削除"
    # 처리 계속 ...
fi

# Git 관련 위험 명령
if [[ "$COMMAND" =~ git.*reset.*--hard.*HEAD~|git.*clean.*-fd ]]; then
    show_alert "$COMMAND" "Git 히스토리 및 파일 강제 삭제"
    # 처리 계속 ...
fi
```

### 설정 레벨 조정

`settings.json` 의 레벨 조정:

```json
{
  "claude.safety": {
    "level": "strict", // strict/normal/loose
    "autoBlock": ["sudo rm", "chmod 777"],
    "warnOnly": ["git reset --hard"],
    "ignore": ["rm -rf .git/", "rm -rf node_modules/"]
  }
}
```

## 📊 로그 분석 및 통계

### 안전 통계 표시

```bash
# 로그 분석 명령
grep "BLOCKED" ~/.claude_safety.log | wc -l          # 블록 횟수
grep "DANGEROUS_CONFIRMED" ~/.claude_safety.log | wc -l  # 위험 실행 횟수
grep "SAFE_EXECUTION" ~/.claude_safety.log | wc -l   # 안전 실행 횟수
```

### 통계 작업 추가

`tasks.json`에 통계 표시 작업 추가 :

```json
{
  "label": "📈 Safety Statistics",
  "type": "shell",
  "command": "bash",
  "args": [
    "-c",
    "echo '📊 Claude Code안전 통계:' && echo '🚫 블록: '$(grep 'BLOCKED' ~/.claude_safety.log | wc -l) && echo '⚠️ 경고: '$(grep 'DANGEROUS_CONFIRMED' ~/.claude_safety.log | wc -l) && echo '✅ 안전 실행: '$(grep 'SAFE_EXECUTION' ~/.claude_safety.log | wc -l)"
  ]
}
```

## 🚨 문제 해결

### 일반적인 문제 및 해결 방법

#### 1. 스크립트가 실행되지 않음

```bash
# 실행 권한 확인
ls -la scripts/check-dangerous-command.sh

# 권한 부여
chmod +x scripts/check-dangerous-command.sh
```

#### 2. 터미널 프로필이 표시되지 않음

```bash
# Cursor/VSCode재부팅
# settings.json의 구문 확인
jq . .vscode/settings.json
```

#### 3. 후크가 작동하지 않음

```bash
# 환경 변수 확인
echo $CLAUDE_SAFETY_ENABLED
echo $CLAUDE_SAFETY_HOOK

# 래퍼 스크립트 확인
source scripts/claude-terminal-wrapper.sh
```

## 📖 참고 자료

- [VSCode Tasks Documentation](https://code.visualstudio.com/docs/editor/tasks)
- [VSCode Terminal Profiles](https://code.visualstudio.com/docs/terminal/profiles)
- [VSCode Settings Reference](https://code.visualstudio.com/docs/getstarted/settings)
- [Cursor IDE Settings](https://cursor.sh/docs)

---

**🛡️ settings.json 기반의 통합 안전 설정으로 Claude Code를 안심하고 활용하세요!**

이 설정을 사용하면 IDE 레벨에서 위험 명령을 감지하고 교체할 수 있어 중앙 집중식 안전 관리가 가능합니다.

---

최종업데이트: 2025-08-01 18:55:00 KST
