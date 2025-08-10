# 📅 타임스탬프 기능 사용 가이드

## 개요

이 프로젝트는 문서의 마지막 업데이트 시간을 자동으로 관리하는 타임스탬프 기능을 제공합니다.

## 🔧 제공 기능

### 1. 타임스탬프 획득 스크립트

- **파일**: `scripts/get_timestamp.py`
- **목적**: 한국 시간(KST)에서 타임스탬프를 다양한 형식으로 획득

### 2. global.mdc 자동 업데이트 스크립트

- **파일**: `scripts/update_global_timestamp.sh`
- **목적**: `.cursor/rules/global.mdc` 파일의 타임스탬프 자동 업데이트

### 3. MCP 타임 서버

- **디렉토리**: `mcp-time/`
- **목적**: MCP 프로토콜을 통해 타임스탬프 제공

## 📝 사용법

### 타임 스탬프 얻기

```bash
# 포맷 된 타임 스탬프 (기본값)
python3 scripts/get_timestamp.py
# 출력 예: 최종 업데이트: 2025-08-05 20:38:05 KST

# 다양한 형식
python3 scripts/get_timestamp.py formatted    # 마지막 업데이트: YYYY-MM-DD HH:MM:SS KST
python3 scripts/get_timestamp.py current      # YYYY-MM-DD HH:MM:SS
python3 scripts/get_timestamp.py iso          # ISO 8601형식
python3 scripts/get_timestamp.py date         # YYYY-MM-DD
python3 scripts/get_timestamp.py time         # HH:MM:SS
```

### global.mdc 파일 업데이트

```bash
# 자동 업데이트(대화식)
bash scripts/update_global_timestamp.sh

# 자동 업데이트 (백업 삭제 자동 승인)
echo "y" | bash scripts/update_global_timestamp.sh
```

### MCP 서버 시작

```bash
# 자동 시작 스크립트 사용
bash scripts/start-mcp-time.sh

# 직접 시작
cd mcp-time/mcp-time && python3 src/main.py
```

## 🎯 문서 작성시 규칙

프로젝트 규칙에 따라 모든 문서를 만들고 업데이트 할 때 다음 형식으로 타임 스탬프를 작성하십시오:

### Markdown 파일

```markdown
---

최종 업데이트: YYYY-MM-DD HH:MM:SS KST
```

### HTML 파일

```html
<!-- 최종 업데이트: YYYY-MM-DD HH:MM:SS KST -->
```

### 기타 텍스트 파일

```
# 마지막 업데이트: YYYY-MM-DD HH:MM:SS KST
```

## 🔧 문제 해결

### MCP 서버가 작동하지 않는 경우

1. **필요한 패키지 설치**

   ```bash
   pip3 install fastmcp pytz
   ```

2. **Python 경로 확인**

   ```bash
   which python3
   python3 --version
   ```

3. **포트 충돌 확인**

   ```bash
   lsof -i :3000  # 또는 사용 중인 포트
   ```

### 타임 스탬프가 업데이트되지 않는 경우

1. **스크립트 실행 권한 확인**

   ```bash
   ls -la scripts/get_timestamp.py
   ls -la scripts/update_global_timestamp.sh
   ```

2. **수동 실행 테스트**

   ```bash
   python3 scripts/get_timestamp.py formatted
   ```

3. **파일 경로 확인**

   ```bash
   ls -la .cursor/rules/global.mdc
   ```

## 🚀 자동화 제안

### Git 후크에서 자동 업데이트

```bash
# .git/hooks/pre-commit에 추가
#!/bin/bash
echo "y" | bash scripts/update_global_timestamp.sh
git add .cursor/rules/global.mdc
```

### VS Code/Cursor에서 자동 실행

- 작업 러너 설정
- 저장 시 자동 실행
- 바로 가기 키 설정

## 📊 MCP 서버 기능

MCP 서버는 다음 기능을 제공합니다:

- `get_current_time()`: 현재 한국 시간
- `get_formatted_timestamp()`: 포맷된 타임스탬프
- `get_iso_timestamp()`: ISO 8601 형식
- `get_date_only()`: 날짜만
- `get_time_only()`: 시간만

## 🎓 학습 포인트

### 초보자용

- Python에서 날짜 및 시간 처리
- 쉘 스크립트의 기본
- 파일 조작 자동화

### 중급자 용

- MCP 프로토콜 이해
- 비동기 처리 구현
- 오류 처리 구현

### 상급자용

- 분산 시스템에서 시간 동기화
- 시간대 처리 최적화
- 성능 개선

## 🔒 보안 고려 사항

- 타임스탬프 변조 방지
- 파일 액세스 권한 관리
- 백업 파일의 적절한 삭제

---

최종업데이트: 2025-08-01 18:55:00 KST
