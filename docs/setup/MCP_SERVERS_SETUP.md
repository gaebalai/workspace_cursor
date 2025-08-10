# 🔌 MCP 서버 설정 가이드

## 🚨 중복 문제 해결

### 문제 개요

Cursor의 Tools & Integration의 MCP 설정에서 동일한 서버가 두 개 표시될 수 있습니다.
이것은 다음과 같은 이유로 발생합니다:

1. **설정 파일(`.cursor/mcp.json`)**에 의한 관리
2. **UI 설정**에 의한 수동 추가

### 해결 절차

#### 1. 현재 설정 지우기

1. Cursor > Settings > Tools & Integration > MCP
2. 중복 서버를 **모두 삭제**
3. Remove 버튼으로 UI 설정에서 서버 삭제

#### 2. 설정 파일에서 재구성

현재 구성 파일（`.cursor/mcp.json`）에는 다음 서버만 설정됩니다:

| 서버 이름 | 용도                       | 자동 시작 | 설정 방법 |
| --------- | -------------------------- | --------- | --------- |
| mcp-time  | 한국 시간 타임 스탬프 제공 | ✅        | 설정 파일 |

#### 3. 추가 서버 설정(필요한 경우)

아래 서버를 추가하려면 **UI 설정에서 추가**하세요:

**Filesystem 서버**

- Command: `npx`
- Args: `-y @modelcontextprotocol/server-filesystem /Users/kou1904/Documents`
- Description: 파일 시스템 조작을 위한 MCP 서버

**GitHub 서버**

- Command: `npx`
- Args: `-y @modelcontextprotocol/server-github`
- Environment Variables: `GITHUB_PERSONAL_ACCESS_TOKEN=${GITHUB_TOKEN}`
- Description: GitHub 연동용 MCP 서버

**Figma 서버**

- Command: `npx`
- Args: `-y figma-developer-mcp --stdio`
- Environment Variables: `FIGMA_API_KEY=${FIGMA_ACCESS_TOKEN}`
- Description: Figma 디자인 연계용 MCP 서버

## 📋 현재 설정

| 서버 이름 | 용도             | 자동 시작 | 필수 자격 증명 |
| --------- | ---------------- | --------- | -------------- |
| mcp-time  | 타임 스탬프 제공 | ✅        | 없음           |

## 🚀 설치 절차

### 1. 환경 변수 설정

`.env.local`파일을 만들어 필요한 자격 증명을 설정합니다.

```bash
# .env.local
GITHUB_TOKEN=your_github_personal_access_token
FIGMA_ACCESS_TOKEN=your_figma_access_token
```

### 2. 각 MCP 서버의 고급 설정

#### ⏰ MCP-Time 서버

- 한국 시간 타임스탬프 제공
- 자동 시작 설정됨
- Docker Compose에서 실행

**사용 예**:

- 정확한 한국 시간 획득
- 문서 타임 스탬프
- 로깅 시간

#### 📁 Filesystem MCP 서버(선택 사항)

- 파일 시스템 읽기/쓰기 작업
- 디렉토리 작성 및 삭제
- 파일 검색 및 이동

**사용 예**:

- 파일 작성 및 편집
- 디렉토리 구조 관리
- 파일 검색

#### 🐙 GitHub MCP서버(선택 사항)

1. GitHub에서 Personal Access Token만들기
2. 필요한 권한：`repo`, `read:user`
3. 환경 변수로 설정

**사용 예**:

- 리포지토리 생성 및 관리
- Issue/PR 조작
- 코드 검색

#### 🎨 Figma MCP서버(선택 사항)

1. Figma에서 Personal Access Token만들기
2. 필요한 권한: `file:read`

**사용 예**:

- 디자인 파일 얻기
- 컴포넌트 정보 추출
- 자산 내보내기

## 🔧 MCP서버 관리

### 시작 및 중지

```bash
# Cursor 설정 화면에서 개별적으로 시작/정지
# 또는 커서 명령 팔레트에서 조작
```

### 중복 방지 모범 사례

1. **설정 파일**과 **UI 설정**의 혼합을 피하십시오.
2. 기본 서버는 설정 파일로 관리
3. 추가 서버는 UI 설정으로 관리
4. 정기적으로 중복 검사 수행

### 문제 해결

#### 서버가 시작되지 않는 경우

1. 필요한 종속성이 설치되어 있는지 확인
2. 환경 변수가 올바르게 설정되어 있는지 확인
3. Cursor 로그 확인: View > Toggle Developer Tools > Console

#### 인증 오류의 경우

1. 토큰 만료일 확인
2. 필요한 권한이 부여되었는지 확인
3. 환경 변수 이름이 올바른지 확인

#### 중복이 발생한 경우

1. UI 설정에서 모든 서버 삭제
2. 커서 재부팅
3. 필요한 서버만 다시 추가

## 📚 사용 예

### 타임 스탬프 얻기

```typescript
// 한국 시간 타임 스탬프 획득
const timestamp = await getKoreanTimestamp();
```

### 파일 시스템 작업(선택 사항)

```typescript
// 파일 만들기
await createFile("example.txt", "Hello World");

// 디렉토리 만들기
await createDirectory("new_folder");
```

### GitHub리포지토리 작업(선택 사항)

```typescript
// Issue 만들기
await createIssue("Bug report", "Description...");

// PR 병합
await mergePullRequest(123);
```

### Figma 디자인 파일 작업(선택 사항)

```typescript
// 디자인 파일 얻기
await getFigmaFile("fileKey");

// 구성 요소 내보내기
await exportComponent("nodeId");
```

## 🛡️ 보안 공지

1. **자격 증명 관리**

   - `.env.local`은 반드시 `.gitignore`에 포함한다
   - 토큰은 정기적으로 갱신
   - 최소한의 권한만 부여

2. **액세스 제어**
   - 프로덕션 토큰은 사용하지 않음
   - 테스트용 환경 준비
   - 로그에 자격 증명을 출력하지 않음

## 🗑️ 삭제 된 서버

다음 서버는 사용 빈도가 낮기 때문에 설정에서 제거되었습니다.

- `filesystem` : 파일 시스템 조작 용 (필요한 경우 UI 설정으로 추가)
- `github`: GitHub 연계 용 (필요한 경우 UI 설정으로 추가)
- `figma-developer-mcp` : Figma 디자인 연계 용 (필요한 경우 UI 설정으로 추가)
- `postgres`: PostgreSQL 조작용 (필요한 경우 재추가 가능)
- `slack`: Slack 연계용 (필요시 재추가 가능)
- `playwright`: 브라우저 자동화 용 (필요한 경우 다시 추가 가능)
- `notion`: Notion 연계용 (필요시 재추가 가능)

필요한 경우 이러한 서버를 UI 설정에서 추가할 수 있습니다.

---

최종업데이트: 2025-08-01 18:55:00 KST
