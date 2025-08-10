#!/bin/bash

# Web 설정 도구 시작 스크립트

# 컬러 출력 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🌐 Web 설정 도구를 시작합니다...${NC}"

# 현재 디렉토리 확인
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo -e "${GREEN}📁 프로젝트 디렉토리: ${SCRIPT_DIR}${NC}"

# Node.js 확인
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js가 설치되어 있지 않습니다${NC}"
    echo -e "${YELLOW}💡 Node.js를 설치해주세요:${NC}"
    echo "  macOS: brew install node"
    echo "  Windows: winget install OpenJS.NodeJS"
    echo "  Linux: curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash - && sudo apt-get install -y nodejs"
    exit 1
fi

# npm 확인
if ! command -v npm &> /dev/null; then
    echo -e "${RED}❌ npm이 설치되어 있지 않습니다${NC}"
    echo -e "${YELLOW}💡 Node.js와 함께 npm을 설치해주세요${NC}"
    exit 1
fi

# setup-web 디렉토리로 이동
cd "${SCRIPT_DIR}/setup-web"

# package.json 확인 및 생성
if [ ! -f "package.json" ]; then
    echo -e "${YELLOW}📦 package.json을 찾을 수 없습니다. 생성합니다...${NC}"
    
    cat > package.json << 'EOF'
{
  "name": "setup-web-tool",
  "version": "1.0.0",
  "description": "Cursor 환경 설정 Web 도구",
  "main": "server.js",
  "scripts": {
    "start": "node server.js",
    "dev": "node server.js"
  },
  "dependencies": {
    "express": "^4.18.2"
  },
  "keywords": ["cursor", "setup", "development"],
  "author": "SampleCursorProject",
  "license": "MIT"
}
EOF
    
    echo -e "${GREEN}✅ package.json을 생성했습니다${NC}"
fi

# 종속성 설치
if [ ! -d "node_modules" ]; then
    echo -e "${BLUE}📦 종속성을 설치 중...${NC}"
    npm install
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ 종속성 설치가 완료되었습니다${NC}"
    else
        echo -e "${RED}❌ 종속성 설치에 실패했습니다${NC}"
        exit 1
    fi
else
    echo -e "${GREEN}✅ 종속성이 이미 설치되어 있습니다${NC}"
fi

# 포트 확인
PORT=3000
if lsof -Pi :$PORT -sTCP:LISTEN -t >/dev/null; then
    echo -e "${YELLOW}⚠️  포트 $PORT가 이미 사용 중입니다${NC}"
    echo -e "${YELLOW}💡 기존 프로세스를 종료하거나 다른 포트를 사용해주세요${NC}"
    
    # 기존 프로세스 확인
    PID=$(lsof -Pi :$PORT -sTCP:LISTEN -t)
    if [ ! -z "$PID" ]; then
        echo -e "${BLUE}🔍 포트 $PORT를 사용 중인 프로세스: PID $PID${NC}"
        read -p "이 프로세스를 종료하시겠습니까? (y/N): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            kill $PID
            echo -e "${GREEN}✅ 프로세스를 종료했습니다${NC}"
            sleep 2
        else
            echo -e "${YELLOW}⚠️  다른 포트를 사용해주세요${NC}"
            exit 1
        fi
    fi
fi

# 서버 시작
echo -e "${BLUE}🚀 설정 Web 서버를 시작합니다...${NC}"
echo -e "${GREEN}📍 URL: http://localhost:$PORT${NC}"
echo -e "${YELLOW}💡 브라우저에서 위 URL에 접속해주세요${NC}"
echo -e "${YELLOW}💡 중지하려면 Ctrl+C를 눌러주세요${NC}"
echo ""

# 브라우저 자동 열기 (macOS의 경우)
if [[ "$OSTYPE" == "darwin"* ]]; then
    sleep 2
    open "http://localhost:$PORT" &
fi

# 서버 시작
node server.js 