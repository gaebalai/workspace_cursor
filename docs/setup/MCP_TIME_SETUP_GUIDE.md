# MCP 타임 서버 설정 가이드

## 🎯 개요

MCP 타임 서버는 한국 시간 타임스탬프를 제공하는 MCP 서버입니다.
여러 가지 실행 방법을 지원하며 환경에 따라 최적의 방법을 선택할 수 있습니다.

## 🚀 자동 설정(권장)

### 방법 1: 자동 판정 스크립트

```bash
bash scripts/start-mcp-time.sh
```

이 스크립트는 다음을 자동으로 수행합니다.

- Docker의 유무를 확인
- Docker가 있는 경우: Docker를 통해 실행
- Docker가없는 경우 : 파이썬 직접 실행으로 전환
- 필요한 종속성 자동 설치

## 🐳 Docker 실행(권장)

### 전제 조건

- Docker Desktop이 설치되어 있습니다.
- Docker Desktop이 실행 중입니다.

### 장점

- 환경 분리
- 종속성 문제 없음
- 일관된 실행 환경

### 실행 방법

```bash
# 자동 시작 스크립트 사용
bash scripts/start-mcp-time.sh

# 또는 수동 실행
cd mcp-time
docker compose up -d
docker exec -i mcp-time python /app/mcp-time/mcp-time/src/main.py
```

## 🐍 Python 직접 실행

### 전제 조건

- 파이썬 3.11 이상
- pip 또는 pip3

### 설정

```bash
# 종속성 설치
bash scripts/install-mcp-requirements.sh

# MCP 서버 시작
bash scripts/start-mcp-time-python.sh
```

### 수동 설정

```bash
# 가상 환경 생성(권장)
python3 -m venv env/mcp-time
source env/mcp-time/bin/activate

# 종속성 설치
pip install fastmcp pytz

# MCP 서버 시작
cd mcp-time/mcp-time/src
python3 main.py
```

## ⚙️ Cursor 설정

### .cursor/mcp.json

```json
{
  "mcpServers": {
    "mcp-time": {
      "command": "bash",
      "args": ["scripts/start-mcp-time.sh"],
      "env": {},
      "description": "한국 타임스탬프를 제공하는 MCP 서버(Docker/Python 자동 선택)",
      "autoStart": true
    },
    "mcp-time-python": {
      "command": "bash",
      "args": ["scripts/start-mcp-time-python.sh"],
      "env": {},
      "description": "한국 타임스탬프를 제공하는 MCP 서버(Python 직접 실행)",
      "autoStart": false
    }
  }
}
```

### 설정 설명

- `mcp-time`: 자동 판정 (Docker 우선, Python 대체)
- `mcp-time-python`: 파이썬 직접 실행 전용

## 🔧 사용 가능한 도구

MCP 서버가 제공하는 시간 관련 도구:

### get_current_time()

현재 한국 시간을 반환합니다.

```
예: 2025-07-25 18:30:45
```

### get_formatted_timestamp()

문서용으로 포맷된 타임스탬프

```
예: 최종 업데이트: 2025-07-25 18:30:45 KST
```

### get_iso_timestamp()

ISO 8601 형식의 타임스탬프

```
예: 2025-05-28T15:30:45+09:00
```

### get_date_only()

현재 날짜만

```
예: 2025-06-28
```

### get_time_only()

현재 시간만

```
예: 19:24:45
```

## 🛠️ 문제 해결

### Docker 오류

```bash
# Docker 데몬이 시작되지 않았습니다.
❌ Docker 데몬이 시작되지 않았습니다.
💡 Docker Desktop을 시작하세요.

# 해결책
open -a Docker  # macOS의 경우
```

### Python 환경 오류

```bash
# Python3 없음
❌ Python3이 설치되지 않음
💡 해결 방법: brew install python3

# 종속성 없음
❌ 필요한 패키지가 설치되지 않았습니다.
💡 해결 방법: bash scripts/install-mcp-requirements.sh
```

### 권한 오류

``bash

# 스크립트를 실행할 수 없음

chmod +x scripts/start-mcp-time.sh
chmod +x scripts/start-mcp-time-python.sh
chmod +x scripts/install-mcp-requirements.sh

````

## 📋 동작 확인

### 1. 스크립트 테스트
```bash
# 자동 판정 스크립트 테스트
timeout 10 bash scripts/start-mcp-time.sh

# Python 직접 실행 테스트
timeout 10 bash scripts/start-mcp-time-python.sh
````

### 2. 커서에서 MCP 서버 확인

1. 커서 재부팅
2. 설정 화면에서 MCP 서버의 상태를 확인
3. 문서를 만들 때 타임스탬프 도구 사용

## 🎉 완료

MCP 타임 서버 설정이 완료되었습니다!
이제 모든 환경에서 안정적으로 MCP 서버를 사용할 수 있습니다.

---

최종업데이트: 2025-08-01 18:55:00 KST
