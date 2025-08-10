#!/bin/bash
# MCP 타임 서버 Python 직접 실행 스크립트

# 컬러 출력 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🐍 MCP 타임 서버를 Python 직접 실행 모드로 시작합니다...${NC}"

# 가상 환경 확인
VENV_DIR="$(dirname "$0")/../env/mcp-time"
if [ -d "$VENV_DIR" ]; then
    echo -e "${GREEN}✅ 가상 환경을 사용합니다${NC}"
    source "$VENV_DIR/bin/activate"
else
    echo -e "${YELLOW}⚠️  가상 환경을 찾을 수 없습니다. 전역 환경을 사용합니다${NC}"
    
    # 필요한 패키지가 설치되어 있는지 확인
    if ! python3 -c "import fastmcp, pytz" 2>/dev/null; then
        echo -e "${RED}❌ 필요한 패키지가 설치되어 있지 않습니다${NC}"
        echo -e "${YELLOW}💡 다음 명령을 실행하세요:${NC}"
        echo "bash scripts/install-mcp-requirements.sh"
        exit 1
    fi
fi

# MCP 서버를 직접 실행
echo -e "${GREEN}🚀 MCP 타임 서버를 시작합니다...${NC}"
cd "$(dirname "$0")/../mcp-time/mcp-time/src"
python3 main.py 