#!/bin/bash
# global.mdc 파일의 타임스탬프를 자동으로 업데이트하는 스크립트

# 컬러 출력 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🔄 global.mdc 파일의 타임스탬프를 업데이트합니다...${NC}"

# 스크립트 실행 디렉토리 가져오기
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
GLOBAL_MDC_FILE="$PROJECT_ROOT/.cursor/rules/global.mdc"
TIMESTAMP_SCRIPT="$PROJECT_ROOT/scripts/get_timestamp.py"

# 파일 존재 확인
if [ ! -f "$GLOBAL_MDC_FILE" ]; then
    echo -e "${RED}❌ global.mdc 파일을 찾을 수 없습니다: $GLOBAL_MDC_FILE${NC}"
    exit 1
fi

if [ ! -f "$TIMESTAMP_SCRIPT" ]; then
    echo -e "${RED}❌ 타임스탬프 스크립트를 찾을 수 없습니다: $TIMESTAMP_SCRIPT${NC}"
    exit 1
fi

# 현재 타임스탬프 가져오기
echo -e "${YELLOW}📅 현재 타임스탬프를 가져오는 중...${NC}"
CURRENT_TIMESTAMP=$(python3 "$TIMESTAMP_SCRIPT" formatted)

if [ $? -ne 0 ]; then
    echo -e "${RED}❌ 타임스탬프 가져오기에 실패했습니다${NC}"
    exit 1
fi

echo -e "${GREEN}✅ 타임스탬프 가져오기 완료: $CURRENT_TIMESTAMP${NC}"

# 현재 타임스탬프 확인
OLD_TIMESTAMP=$(grep "최종 업데이트:" "$GLOBAL_MDC_FILE" | tail -1)
echo -e "${BLUE}📝 현재 파일: $OLD_TIMESTAMP${NC}"

# 백업 파일 생성
BACKUP_FILE="$GLOBAL_MDC_FILE.backup.$(date +%Y%m%d_%H%M%S)"
cp "$GLOBAL_MDC_FILE" "$BACKUP_FILE"
echo -e "${YELLOW}💾 백업 파일 생성: $BACKUP_FILE${NC}"

# 타임스탬프 업데이트
# sed 명령어로 파일 내의 마지막 업데이트 줄 교체
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS 용 sed 명령
    sed -i '' "s/최종 업데이트: [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9] [0-9][0-9]:[0-9][0-9]:[0-9][0-9] KST/$CURRENT_TIMESTAMP/" "$GLOBAL_MDC_FILE"
else
    # Linux용 sed 명령
    sed -i "s/최종 업데이트: [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9] [0-9][0-9]:[0-9][0-9]:[0-9][0-9] KST/$CURRENT_TIMESTAMP/" "$GLOBAL_MDC_FILE"
fi

# 업데이트 확인
if [ $? -eq 0 ]; then
    NEW_TIMESTAMP=$(grep "최종 업데이트:" "$GLOBAL_MDC_FILE" | tail -1)
    echo -e "${GREEN}✅ 타임스탬프 업데이트 완료: $NEW_TIMESTAMP${NC}"
    
    # 백업 파일 삭제 여부 확인
    echo -e "${YELLOW}🗑️  백업 파일을 삭제하시겠습니까？ (y/N)${NC}"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        rm "$BACKUP_FILE"
        echo -e "${GREEN}✅ 백업 파일을 삭제했습니다${NC}"
    else
        echo -e "${BLUE}📁 백업 파일을 유지합니다: $BACKUP_FILE${NC}"
    fi
else
    echo -e "${RED}❌ 타임스탬프 업데이트에 실패했습니다${NC}"
    echo -e "${YELLOW}💾 백업 파일에서 복원 중...${NC}"
    cp "$BACKUP_FILE" "$GLOBAL_MDC_FILE"
    echo -e "${GREEN}✅ 백업 파일에서 복원 완료${NC}"
    exit 1
fi

echo -e "${GREEN}🎉 global.mdc 파일의 타임스탬프 업데이트가 완료되었습니다！${NC}" 