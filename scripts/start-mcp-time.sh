#!/bin/bash
# MCP 타임 서버 시작 스크립트

# 컬러 출력 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🔍 MCP 타임 서버를 시작합니다...${NC}"

# Docker가 설치되어 있는지 확인
if ! command -v docker &> /dev/null; then
    echo -e "${RED}❌ Docker가 설치되어 있지 않습니다${NC}"
    echo -e "${YELLOW}📦 대안으로 Python을 직접 실행합니다...${NC}"
    
    # Python 환경 확인
    if ! command -v python3 &> /dev/null; then
        echo -e "${RED}❌ Python3도 설치되어 있지 않습니다${NC}"
        echo -e "${YELLOW}💡 해결 방법:${NC}"
        echo "1. Docker 설치: https://docs.docker.com/desktop/install/mac-install/"
        echo "2. 또는 Python3 설치: brew install python3"
        exit 1
    fi
    
    # Python 직접 실행 모드
    echo -e "${GREEN}🐍 Python 직접 실행 모드로 시작합니다...${NC}"
    
    # 필요한 패키지 설치
    echo -e "${BLUE}📦 필요한 패키지를 설치합니다...${NC}"
    pip3 install fastmcp pytz 2>/dev/null || {
        echo -e "${YELLOW}⚠️  pip3로 설치에 실패했습니다. pip를 시도합니다...${NC}"
        pip install fastmcp pytz 2>/dev/null || {
            echo -e "${RED}❌ 패키지 설치에 실패했습니다${NC}"
            echo "수동으로 설치하세요: pip3 install fastmcp pytz"
            exit 1
        }
    }
    
    # MCP 서버를 직접 실행
    echo -e "${GREEN}🚀 MCP 타임 서버를 시작합니다...${NC}"
    cd "$(dirname "$0")/../mcp-time/mcp-time/src"
    python3 main.py
    
else
    # Docker 실행 모드
    echo -e "${GREEN}🐳 Docker 실행 모드로 시작합니다...${NC}"
    
    # Docker가 실행되고 있는지 확인
    if ! docker info &> /dev/null; then
        echo -e "${RED}❌ Docker 데몬이 실행되고 있지 않습니다${NC}"
        echo -e "${YELLOW}💡 Docker Desktop을 시작해주세요${NC}"
        
        # macOS의 경우, Docker Desktop을 자동으로 시작하려고 시도
        if [[ "$OSTYPE" == "darwin"* ]]; then
            echo -e "${BLUE}🔄 Docker Desktop을 시작하는 중...${NC}"
            open -a Docker
            echo -e "${YELLOW}⏳ Docker Desktop을 시작하는 중입니다（30초）...${NC}"
            
            # 30초 동안 Docker 시작 대기
            for i in {1..30}; do
                if docker info &> /dev/null; then
                    echo -e "${GREEN}✅ Docker Desktop이 시작되었습니다${NC}"
                    break
                fi
                sleep 1
                echo -n "."
            done
            echo ""
            
            # 다시 확인
            if ! docker info &> /dev/null; then
                echo -e "${RED}❌ Docker Desktop 시작에 실패했습니다${NC}"
                echo -e "${YELLOW}💡 수동으로 Docker Desktop을 시작한 후 다시 실행해주세요${NC}"
                exit 1
            fi
        else
            echo -e "${YELLOW}💡 수동으로 Docker를 시작한 후 다시 실행해주세요${NC}"
            exit 1
        fi
    fi
    
    # Docker 컨테이너가 실행되고 있지 않으면 시작
    if ! docker ps | grep -q "mcp-time"; then
        echo -e "${BLUE}🚀 MCP 타임 서버 컨테이너를 시작합니다...${NC}"
        cd "$(dirname "$0")/../mcp-time"
        docker compose up -d
        echo -e "${GREEN}✅ 컨테이너가 시작되었습니다${NC}"
        
        # 종속성 설치 상태 확인
        if ! docker exec mcp-time python -c "import fastmcp, pytz" 2>/dev/null; then
            echo -e "${BLUE}📦 종속성을 설치합니다...${NC}"
            docker exec mcp-time bash -c "cd /app/mcp-time/mcp-time && pip install fastmcp pytz"
            echo -e "${GREEN}✅ 종속성 설치가 완료되었습니다${NC}"
        fi
    fi
    
    # MCP 서버 시작
    echo -e "${GREEN}🔄 MCP 타임 서버를 시작합니다...${NC}"
    docker exec -i mcp-time python /app/mcp-time/mcp-time/src/main.py
fi 