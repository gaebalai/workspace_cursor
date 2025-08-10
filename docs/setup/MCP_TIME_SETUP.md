# MCP타임 서버 설정 가이드

## 개요

이 가이드에서는 Cursor에서 현재 시간을 정확하게 얻기 위해 MCP 서버를 설정하는 방법을 설명합니다.

## 전제 조건

- Docker Desktop이 설치되어 있어야 합니다.
- Cursor 0.45 이상이 설치되어 있어야 함

## 설정 절차

### 1. Docker 컨테이너 시작

```bash
# 프로젝트 루트에서 실행
cd mcp-time
docker compose up -d
```

컨테이너가 성공적으로 시작되었는지 확인:

```bash
docker ps
# "mcp-time" 컨테이너가 표시되는지 확인
```

### 2. Cursor 설정

#### 2.1 설정 화면 열기

1. Cursor 명령 팔레트 열기
   - Mac: `Cmd + Shift + P`
   - Windows/Linux: `Ctrl + Shift + P`
2. `Cursor Settings` 를 입력하여 선택

#### 2.2 MCP 서버 추가

1. 설정 화면에서 `MCP` 섹션 찾기
2. `Add new global MCP Server`를 클릭
3. 열린 `mcp.json`에 다음을 추가 :

```json
{
  "mcpServers": {
    "time": {
      "command": "docker",
      "args": [
        "compose",
        "-f",
        "/Users/gaebalai/WorkSpace/SampleCursorProject/mcp-time/docker-compose.yml",
        "exec",
        "-i",
        "mcp-time",
        "poetry",
        "run",
        "python",
        "src/main.py"
      ]
    }
  }
}
```

**중요**: `-f` 뒤의 경로는 **절대 경로**로 지정하십시오. 위의 예를 자신의 환경에 맞게 변경하십시오.

### 3. 커서 재부팅

설정을 반영하려면 커서를 완전히 종료하고 다시 시작합니다.

### 4. 동작 확인

커서 채팅에서 다음을 시도해 보세요:

```
현재 시간을 알려주세요.
```

제대로 한국 시간이 표시되면 성공입니다.

## 제공된 기능

MCP 서버는 다음 기능을 제공합니다.

| 함수명                      | 설명               | 반환값의 예                                |
| --------------------------- | ------------------ | ------------------------------------------ |
| `get_current_time()`        | 현재 한국시간      | `2025-07-10 14:35:45`                      |
| `get_formatted_timestamp()` | 문서용 타임 스탬프 | `마지막 업데이트: 2025-07-10 14:39:45 KST` |
| `get_iso_timestamp()`       | ISO 8601형식       | `2025-06-10T14:30:45+09:00`                |
| `get_date_only()`           | 날짜전용           | `2025-07-10`                               |
| `get_time_only()`           | 시간전용           | `14:30:45`                                 |

## 사용 예

### 문서에 최종 업데이트 시간 추가

```
이 README에 최종 업데이트 시간을 추가하여
```

### 파일 이름에 날짜 포함

```
오늘 날짜로 로그 파일을 만들고
```

### 작업 기록 만들기

```
현재 시간에 작업 시작 기록을 만들고
```

## 문제 해결

### Docker 컨테이너가 시작되지 않음

```bash
# 컨테이너 로그 확인
docker compose logs mcp-time

# 컨테이너 재빌드
docker compose down
docker compose build --no-cache
docker compose up -d
```

### MCP 서버에 연결할 수 없음

1. Docker 컨테이너가 시작되었는지 확인
2. `mcp.json`의 경로가 올바른지 확인
3. 커서를 완전히 재부팅

### 시간이 잘못되었습니다

컨테이너의 시간대 설정 확인:

```bash
docker compose exec mcp-time date
# KST 시간이 표시되는지 확인
```

## 유지 보수

### 컨테이너 중지

```bash
cd mcp-time
docker compose down
```

### 컨테이너 업데이트

```bash
cd mcp-time
docker compose down
docker compose build --no-cache
docker compose up -d
```

### 로그 확인

```bash
docker compose logs -f mcp-time
```

## 주의사항

- Docker 컨테이너는 항상 시작되어야 합니다.
- 시스템 부팅 시 자동 부팅하려면 Docker Desktop 설정에서 자동 부팅을 활성화합니다.
- 여러 프로젝트에서 사용하는 경우 포트 번호 충돌에 유의하십시오

---

최종업데이트: 2025-08-01 18:55:00 KST
