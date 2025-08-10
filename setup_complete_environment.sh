#!/bin/bash

# 🎯 SampleCursorProject 전체 환경 설정 스크립트
# 이 스크립트는 커서, VSCode 확장, Marp, Jupyter, MCP 서버 등
# 모든 개발 환경을 자동으로 설정합니다.

set -e

echo "🚀 SampleCursorProject_NEW 전체 환경 설정 시작..."

# 프로젝트 루트 디렉토리 검색
PROJECT_ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$PROJECT_ROOT"

# 1. 기본 Cursor 환경 설정
echo "📦 기본 Cursor 환경 설정 중..."
if [ -f "setup_cursor_environment.sh" ]; then
    bash setup_cursor_environment.sh
else
    echo "⚠️  setup_cursor_environment.sh 파일을 찾을 수 없습니다"
fi

# 2. VSCode 확장 기능 설치
echo "🔧 VSCode 확장 기능 설치 중..."
if command -v code &> /dev/null; then
    # Marp 관련
    code --install-extension marp-team.marp-vscode
    
    # Markdown 관련
    code --install-extension yzhang.markdown-all-in-one
    code --install-extension bierner.markdown-mermaid
    
    # 한국어 지원
    code --install-extension MS-CEINTL.vscode-language-pack-ko
    
    # Git 관련
    code --install-extension eamodio.gitlens
    
    # Python/Jupyter
    code --install-extension ms-python.python
    code --install-extension ms-toolsai.jupyter
    
    # 개발 지원
    code --install-extension esbenp.prettier-vscode
    code --install-extension dbaeumer.vscode-eslint
    
    echo "✅ VSCode 확장 기능 설치 완료"
else
    echo "⚠️  VSCode 명령을 찾을 수 없습니다. 수동으로 설치해주세요"
fi

# 3. Marp CLI 설치
echo "📊 Marp CLI 설치 중..."
if command -v npm &> /dev/null; then
    npm install -g @marp-team/marp-cli
    echo "✅ Marp CLI 설치 완료"
    
    # Marp 설정 파일을 홈 디렉토리에 복사
    if [ -f "config/.marprc.yml" ]; then
        cp config/.marprc.yml ~/.marprc.yml
        echo "✅ Marp 설정 파일을 복사했습니다"
    fi
else
    echo "⚠️  npm을 찾을 수 없습니다. Node.js를 설치해주세요"
fi

# 4. Python 환경 설정(Jupyter 용)
echo "🐍 Python 환경 설정 중..."
if command -v python3 &> /dev/null; then
    # 가상 환경 생성
    if [ ! -d "env" ]; then
        python3 -m venv env
        echo "✅ Python 가상 환경을 생성했습니다"
    fi
    
    # 가상 환경을 활성화하고 필요한 패키지 설치
    source env/bin/activate
    pip install --upgrade pip
    pip install jupyter notebook ipykernel pandas numpy matplotlib seaborn
    
    # Jupyter 커널 등록
    python -m ipykernel install --user --name=cursor_project --display-name="Cursor Project"
    
    deactivate
    echo "✅ Python 환경 설정 완료"
else
    echo "⚠️  Python3을 찾을 수 없습니다"
fi

# 5. 환경 변수 템플릿 설정
echo "🔐 환경 변수 템플릿 설정 중..."
if [ -f "config/env.local.template" ] && [ ! -f ".env.local" ]; then
    cp config/env.local.template .env.local
    echo "✅ .env.local 파일을 생성했습니다"
    echo "⚠️  API 키를 설정해주세요: .env.local"
fi

# 6. Git hooks 설정(보안 검사)
echo "🔒 Git hooks 설정 중..."
if [ -d ".git" ]; then
    # pre-commit 훅 생성
    cat > .git/hooks/pre-commit << 'EOF'
#!/bin/bash
# 보안 검사: 큰 파일이나 민감 정보 감지

# 50MB 이상의 파일 확인
large_files=$(find . -type f -size +50M -not -path "./.git/*" -not -path "./env/*" -not -path "./node_modules/*")
if [ ! -z "$large_files" ]; then
    echo "⚠️  경고: 50MB 이상의 파일이 감지되었습니다:"
    echo "$large_files"
    echo "정말 커밋하시겠습니까? (y/N)"
    read response
    if [ "$response" != "y" ]; then
        exit 1
    fi
fi

# API 키 패턴 확인
if git diff --cached --name-only | xargs grep -E "(api_key|API_KEY|secret|SECRET|token|TOKEN)" 2>/dev/null; then
    echo "⚠️  경고: API 키나 민감 정보가 포함되어 있을 수 있습니다"
    echo "정말 커밋하시겠습니까? (y/N)"
    read response
    if [ "$response" != "y" ]; then
        exit 1
    fi
fi
EOF
    
    chmod +x .git/hooks/pre-commit
    echo "✅ Git hooks 설정 완료"
fi

# 7. 빌드 스크립트 권한 설정
echo "🔨 빌드 스크립트 권한 설정 중..."
if [ -f "scripts/build_slides.sh" ]; then
    chmod +x scripts/build_slides.sh
    echo "✅ 빌드 스크립트 권한 설정 완료"
fi

# 8. MCP 서버 추가 설정
echo "🌐 MCP 서버 추가 설정 중..."

# MCP 서버 설정 확인(프로젝트 내 설정 사용)
MCP_CONFIG_FILE=".cursor/mcp.json"
if [ -f "$MCP_CONFIG_FILE" ]; then
    echo "✅ MCP 서버 구성 파일이 존재합니다"
    echo "📋 현재 설정: $(jq -r '.mcpServers | keys | join(", ")' "$MCP_CONFIG_FILE" 2>/dev/null || echo "설정 확인 오류")"
    
    # 필요한 MCP 서버가 설치되어 있는지 확인
    echo "📦 필요한 MCP 서버를 설치 중..."
    
    # npm으로 설치 가능한 MCP 서버
    npm_servers=(
        "@modelcontextprotocol/server-filesystem"
        "@modelcontextprotocol/server-github" 
        "@modelcontextprotocol/server-slack"
        "@gongrzhe/server-gmail-autoauth-mcp"
        "@cocal/google-calendar-mcp"
        "@mcpservers/playwright"
        "@executeautomation/mcp-postgres"
    )
    
    for server in "${npm_servers[@]}"; do
        echo "  - $server 설치 중..."
        npm install -g "$server" || echo "    ⚠️  $server 설치 실패"
    done
    
    echo "✅ MCP 서버 설치 완료"
else
    echo "⚠️  MCP 서버 설정 파일을 찾을 수 없습니다"
fi

# 9. 최종 확인
echo ""
echo "🎉 설정이 완료되었습니다!"
echo ""
echo "📋 다음 단계:"
echo "1. .env.local 파일에 API 키를 설정해주세요"
echo "2. Cursor를 다시 시작해주세요"
echo "3. samples/ 디렉토리에서 샘플을 확인해주세요"
echo ""
echo "📚 문서:"
echo "- 설정 가이드: docs/setup/"
echo "- 템플릿: ObsidianVault/Templates/"
echo "- 샘플: samples/"
echo ""
echo "🚀 Happy Coding with Cursor!"

---
최종업데이트: 2025-08-01 18:55:00 KST 