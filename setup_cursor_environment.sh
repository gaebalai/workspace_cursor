#!/bin/bash

# ========================================
# Cursor 환경 설정 스크립트
# 초보자를위한 자동 설정 도구
# ========================================

echo "🚀 Cursor 환경 설정 시작..."
echo ""

# 색상 설정
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 프로젝트 루트 확인
if [ ! -f ".cursorrules" ]; then
    echo -e "${RED}오류: 프로젝트 루트에서 실행해주세요${NC}"
    echo "사용법: cd SampleCursorProject_NEW && bash setup_cursor_environment.sh"
    exit 1
fi

echo -e "${GREEN}✓ 프로젝트 루트를 확인했습니다${NC}"
echo ""

# ========================================
# 1. Cursor 설정 디렉토리 생성
# ========================================
echo "📁 Cursor 설정 디렉토리 준비 중..."

# .cursor 디렉토리가 존재하지 않으면 생성
if [ ! -d ".cursor" ]; then
    mkdir -p .cursor/rules
    echo -e "${GREEN}✓ .cursor 디렉토리를 생성했습니다${NC}"
else
    echo -e "${YELLOW}! .cursor 디렉토리는 이미 존재합니다${NC}"
fi

# ========================================
# 2. Indexing Docs 설정
# ========================================
echo ""
echo "📚 Indexing Docs 설정 중..."

# indexing-docs.json 생성
cat > .cursor/indexing-docs.json << 'EOF'
{
  "version": "1.0",
  "documents": [
    {
      "name": "프로젝트 개요",
      "path": "README.md",
      "description": "SampleCursorProject 전체 개요"
    },
    {
      "name": "Cursor 초보자 가이드",
      "path": "cursor_beginner_guide.md",
      "description": "Cursor AI의 기본 사용 방법"
    },
    {
      "name": "보안 가이드라인",
      "path": "보안 가이드라인.md",
      "description": "초보자를 위한 안전한 작업 가이드"
    },
    {
      "name": "의사록 템플릿",
      "path": "ObsidianVault/Templates/0002_의사록작성템플릿.md",
      "description": "의사록 작성 표준 템플릿"
    },
    {
      "name": "Marp 작성 가이드",
      "path": "CursorCourse/Chapter1_Documentation/marp_creation_guide.md",
      "description": "Marp 슬라이드 작성 방법"
    },
    {
      "name": "요구사항 정의 가이드라인",
      "path": "ObsidianVault/Templates/0003_요구사항정의가이드라인.md",
      "description": "요구사항 정의서 작성 가이드"
    },
    {
      "name": "MCP 시간 서버",
      "path": "mcp-time/README.md",
      "description": "시간 스탬프 제공 MCP 서버"
    }
  ]
}
EOF

echo -e "${GREEN}✓ Indexing Docs 설정을 생성했습니다${NC}"

# ========================================
# 3. MCP 설정 확인 및 생성
# ========================================
echo ""
echo "🔧 MCP 서버 설정 중..."

# mcp.json 확인 및 설정
if [ -f ".cursor/mcp.json" ]; then
    echo -e "${GREEN}✓ 기존 MCP 서버 설정 유지${NC}"
    echo -e "${YELLOW}! 기존 설정: $(jq -r '.mcpServers | keys | join(", ")' .cursor/mcp.json 2>/dev/null || echo "설정 확인 오류")${NC}"
else
    echo -e "${YELLOW}! mcp.json이 존재하지 않습니다. 기본 설정을 생성합니다${NC}"
    
    # 기본 mcp-time 서버만 생성
    cat > .cursor/mcp.json << 'EOF'
{
  "mcpServers": {
    "mcp-time": {
      "command": "bash",
      "args": ["scripts/start-mcp-time.sh"],
      "env": {},
      "description": "한국 시간의 시간 스탬프를 제공하는 MCP 서버(Docker/Python 자동 선택)",
      "autoStart": true
    }
  }
}
EOF
    echo -e "${GREEN}✓ 기본 MCP 서버 설정을 생성했습니다${NC}"
fi

# ========================================
# 4. Project Rules 설정
# ========================================
echo ""
echo "📋 Project Rules 설정 중..."

# global.mdc가 존재하지 않으면 .cursorrules에서 복사
if [ ! -f ".cursor/rules/global.mdc" ]; then
    if [ -f ".cursorrules" ]; then
        # 헤더 추가 후 복사
        echo "---" > .cursor/rules/global.mdc
        echo "alwaysApply: true" >> .cursor/rules/global.mdc
        echo "description: Cursor 초보자를 위한 학습 프로젝트의 통합 규칙. gaebalai/cursorrules v2 기반 + 프로젝트 고유 규칙" >> .cursor/rules/global.mdc
        echo "---" >> .cursor/rules/global.mdc
        echo "" >> .cursor/rules/global.mdc
        echo "<!-- Description: Cursor 초보자를 위한 학습 프로젝트의 기본 규칙. 일본어 지원, 보안 우선, 문서 최종 업데이트 시간 자동 기록 포함. -->" >> .cursor/rules/global.mdc
        echo "" >> .cursor/rules/global.mdc
        cat .cursorrules >> .cursor/rules/global.mdc
        echo -e "${GREEN}✓ Project Rules 설정을 생성했습니다${NC}"
    fi
else
    echo -e "${YELLOW}! Project Rules 설정은 이미 존재합니다${NC}"
fi

# ========================================
# 5. Docker 환경 확인
# ========================================
echo ""
echo "🐳 Docker 환경 확인 중..."

if command -v docker &> /dev/null; then
    echo -e "${GREEN}✓ Docker가 설치되어 있습니다${NC}"
    
    # Docker Compose 확인
    if docker compose version &> /dev/null || docker-compose --version &> /dev/null; then
        echo -e "${GREEN}✓ Docker Compose가 사용 가능합니다${NC}"
        
        # MCP 시간 서버 빌드
        echo ""
        echo "🔨 MCP 시간 서버 빌드 중..."
        cd mcp-time
        if docker compose build &> /dev/null; then
            echo -e "${GREEN}✓ MCP 시간 서버 빌드가 완료되었습니다${NC}"
        else
            echo -e "${YELLOW}! MCP 시간 서버 빌드에 실패했습니다（나중에 수동으로 실행해주세요）${NC}"
        fi
        cd ..
    else
        echo -e "${RED}✗ Docker Compose가 설치되어 있지 않습니다${NC}"
        echo "  MCP 서버를 사용하려면 Docker Compose가 필요합니다"
    fi
else
    echo -e "${RED}✗ Docker가 설치되어 있지 않습니다${NC}"
    echo "  MCP 서버를 사용하려면 Docker가 필요합니다"
    echo "  설치 방법: https://docs.docker.com/get-docker/"
fi

# ========================================
# 6. 완료 메시지
# ========================================
echo ""
echo "========================================="
echo -e "${GREEN}✅ 설정이 완료되었습니다!${NC}"
echo "========================================="
echo ""
echo "📝 다음 단계:"
echo ""
echo "1. Cursor를 다시 시작해주세요"
echo "   - Cursor를 완전히 종료"
echo "   - 프로젝트 폴더를 다시 열기"
echo ""
echo "2. 설정 확인"
echo "   - Cmd/Ctrl + , 로 설정 화면 열기"
echo "   - 'Indexing' 섹션에서 문서가 등록되어 있는지 확인"
echo "   - 'MCP' 섹션에서 mcp-time 서버가 표시되어 있는지 확인"
echo ""
echo "3. Project Rules 확인"
echo "   - 설정 화면의 'Rules' 섹션"
echo "   - 'global.mdc' 가 표시되어 있는지 확인"
echo ""

if ! command -v docker &> /dev/null; then
    echo -e "${YELLOW}⚠️  주의: Docker가 설치되어 있지 않아 MCP 서버를 사용할 수 없습니다${NC}"
    echo ""
fi

echo "자세한 문서:"
echo "- Cursor 초보자 가이드: cursor_beginner_guide.md"
echo "- MCP 설정: mcp-time/MCP_CURSOR_SETUP.md"
echo ""
echo "Happy Coding! 🎉"

# 최종 업데이트 시간
echo ""
echo "---"
echo "스크립트 최종 업데이트: 2025-08-02 13:15:00 KST" 