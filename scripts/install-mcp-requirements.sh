#!/bin/bash
# MCP 타임 서버 종속성 설치 스크립트

# 컬러 출력 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}📦 MCP 타임 서버 종속성을 설치합니다...${NC}"

# Python 환경 확인
if ! command -v python3 &> /dev/null; then
    echo -e "${RED}❌ Python3가 설치되어 있지 않습니다${NC}"
    echo -e "${YELLOW}💡 해결 방법:${NC}"
    
    if [[ "$OSTYPE" == "darwin"* ]]; then
        echo "macOS: brew install python3"
        echo "또는: https://www.python.org/downloads/ 에서 설치"
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        echo "Ubuntu/Debian: sudo apt-get install python3 python3-pip"
        echo "CentOS/RHEL: sudo yum install python3 python3-pip"
    else
        echo "https://www.python.org/downloads/ 에서 설치"
    fi
    exit 1
fi

# pip 확인
if ! command -v pip3 &> /dev/null && ! command -v pip &> /dev/null; then
    echo -e "${RED}❌ pip이 설치되어 있지 않습니다${NC}"
    echo -e "${YELLOW}💡 해결 방법:${NC}"
    echo "python3 -m ensurepip --upgrade"
    exit 1
fi

# 가상 환경 생성(권장)
VENV_DIR="$(dirname "$0")/../env/mcp-time"
if [ ! -d "$VENV_DIR" ]; then
    echo -e "${BLUE}🔧 가상 환경을 생성합니다...${NC}"
    python3 -m venv "$VENV_DIR"
fi

# 가상 환경 활성화
echo -e "${BLUE}🔄 가상 환경을 활성화합니다...${NC}"
source "$VENV_DIR/bin/activate"

# 필요한 패키지 설치
echo -e "${BLUE}📦 필요한 패키지를 설치합니다...${NC}"
pip install --upgrade pip
pip install fastmcp pytz

echo -e "${GREEN}✅ 종속성 설치가 완료되었습니다${NC}"
echo -e "${YELLOW}💡 다음에는 다음 명령으로 MCP 서버를 시작할 수 있습니다:${NC}"
echo "source $VENV_DIR/bin/activate && python $(dirname "$0")/../mcp-time/mcp-time/src/main.py" 