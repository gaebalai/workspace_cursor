#!/bin/bash

# ===========================================
# Claude Code 안전 설정 자동 설정
# ===========================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(dirname "$SCRIPT_DIR")"

echo "🛡️ Claude Code 안전 설정을 설정 중..."

# 1. gomi 설치 확인
if ! command -v gomi >/dev/null 2>&1; then
    echo "📥 gomi 설치 중..."
    if command -v brew >/dev/null 2>&1; then
        brew install gomi
    else
        echo "❌ Homebrew 없음. 수동으로 gomi 설치해주세요."
        echo "   https://github.com/b4b4r07/gomi"
    fi
fi

# 2. 실행 권한 부여
chmod +x "$SCRIPT_DIR/check-dangerous-command.sh"
chmod +x "$SCRIPT_DIR/claude-terminal-wrapper.sh"

# 3. .vscode 디렉토리 생성
mkdir -p "$WORKSPACE_ROOT/.vscode"

# 4. settings.json 샘플 생성
if [ ! -f "$WORKSPACE_ROOT/.vscode/settings.json" ]; then
    echo "📝 settings.json 샘플 생성 중..."
    cat > "$WORKSPACE_ROOT/.vscode/settings.json" << 'EOF'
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
  
  "// 보안 설정": "",
  "security.workspace.trust.untrustedFiles": "prompt",
  "security.workspace.trust.banner": "always"
}
EOF
fi

# 5. tasks.json 샘플 생성
if [ ! -f "$WORKSPACE_ROOT/.vscode/tasks.json" ]; then
    echo "📋 tasks.json 샘플 생성 중..."
    cat > "$WORKSPACE_ROOT/.vscode/tasks.json" << 'EOF'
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
        "panel": "shared"
      }
    },
    {
      "label": "🚀 Claude Code Session Start",
      "type": "shell",
      "command": "echo",
      "args": [
        "🤖 Claude Code 세션 시작\\n🛡️ 안전 훅이 활성화되었습니다\\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
      ],
      "group": "build",
      "presentation": {
        "echo": false,
        "reveal": "always",
        "focus": false,
        "panel": "shared"
      }
    }
  ],
  "inputs": [
    {
      "id": "commandToCheck",
      "description": "확인할 명령을 입력해주세요",
      "default": "rm -rf test/",
      "type": "promptString"
    }
  ]
}
EOF
fi

# 6. 로그 파일 초기화
touch "$HOME/.claude_safety.log"

# 7. 작동 테스트
echo "🧪 작동 테스트 실행 중..."
echo "test content" > /tmp/test_safety_file.txt

# 테스트 명령 실행
if "$SCRIPT_DIR/check-dangerous-command.sh" "ls /tmp/test_safety_file.txt" >/dev/null 2>&1; then
    echo "✅ 안전 명령 테스트: 정상"
else
    echo "❌ 안전 명령 테스트: 실패"
fi

# 청소
rm -f /tmp/test_safety_file.txt

echo ""
echo "🎉 Claude Code 안전 설정 설정이 완료되었습니다!"
echo ""
echo "📋 다음 단계:"
echo "1. Cursor/VSCode를 다시 시작해주세요"
echo "2. 'Ctrl+Shift+P' → 'Tasks: Run Task' → '🚀 Claude Code Session Start'"
echo "3. 새로운 터미널에서 안전 기능 테스트:"
echo "   $ rm -rf test_directory  # 알림이 표시됩니다"
echo ""
echo "🔧 키보드 단축키:"
echo "- Ctrl+Alt+T: 안전 터미널 시작" 
echo "- Ctrl+Shift+S: 위험 명령 확인 (터미널 내)"
echo ""
echo "📊 로그 확인:"
echo "$ tail -f ~/.claude_safety.log"
echo ""
echo "🔗 자세한 가이드: CursorCourse/Chapter3_ClaudeCodeTmux/settings_json_safety.md" 