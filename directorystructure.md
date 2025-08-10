# 📁 디렉터리 구조

```
SampleCursorProject/
├── 📂 .cursor/                    # Cursor IDE 설정
│   ├── 📄 mcp.json               # MCP 서버 설정
│   ├── 📂 rules/                 # Project Rules
│   │   └── 📄 global.mdc         # 통합 규칙 (gaebalai v2 기반)
│   └── 📄 indexing-docs.json     # 문서 인덱스 설정
│
├── 📂 .vscode/                    # VSCode/Cursor확장 기능 설정
│   ├── 📄 settings.json          # 에디터 환경 설정
│   └── 📄 extensions.json        # 권장 확장 기능 목록
│
├── 📂 config/                     # 각종 설정 파일
│   ├── 📄 env.local.template     # 환경 변수 템플릿
│   └── 📄 .marprc.yml            # Marp CLI설정
│
├── 📂 docs/                       # 프로젝트 문서
│   └── 📂 setup/                 # 환경 셋업 관련 가이드
│       ├── 📄 MCP_SERVERS_SETUP.md    # MCP 서버 설정 가이드
│       ├── 📄 MCP_TIME_SETUP.md       # MCP 타임 서버 가이드
│       └── 📄 SECURITY_CHECK.md       # 보안 점검 체크리스트
│
├── 📂 samples/                    # 예제 파일 모음
│   ├── 📂 marp/                  # Marp 슬라이드 예제
│   │   └── 📄 marp_preview_sample.md
│   └── 📂 jupyter/               # Jupyter Notebook 예제
│       └── 📄 jupyter_sample.ipynb
│
├── 📂 CursorCourse/              # Cursor 학습 콘텐츠
│   ├── 📂 Chapter1_Documentation/
│   ├── 📂 Chapter2_LiveCoding/
│   └── 📄 README.md
│
├── 📂 ObsidianVault/             # Obsidian 기반 문서
│   ├── 📂 Templates/             # 템플릿 모음 (0001~0013)
│   ├── 📂 Documents/
│   └── 📂 WorkLog/
│
├── 📂 mcp-time/                  # MCP 타임 서버
│   ├── 📄 docker-compose.yml
│   ├── 📄 Dockerfile
│   └── 📂 mcp-time/
│       └── 📂 src/
│
├── 📂 scripts/                   # 유틸리티 스크립트 모음
│   ├── 📄 build_slides.sh        # Marp 슬라이드 빌드 스크립트
│   └── 📂 utils/
│
├── 📂 setup-web/                 # 웹 기반 셋업 도구
│
├── 🔧 셋업스크립트
│   ├── 📄 setup_complete_environment.sh  # 전체 환경 셋업
│   ├── 📄 setup_cursor_environment.sh    # 기본 Cursor 환경 셋업
│   ├── 📄 setup.sh                       # 레거시 셋업 스크립트
│   └── 📄 start-setup-web.sh             # 웹 셋업 도구 실행
│
├── 📄 README.md                  # 프로젝트 개요
├── 📄 .cursorrules              # 레거시 Cursor 규칙
├── 📄 .gitignore                # Git 제외 설정
├── 📄 package.json              # Node.js 프로젝트 설정
├── 📄 technologystack.md        # 기술 스택 정의서
└── 📄 안전가이드라인.md        # 안전 사용 가이드
```

## 📌 주요 디렉터리 설명

### 🎯 설정 관련

- **`.cursor/`**: Cursor IDE 프로젝트 설정 (MCP 서버, 규칙, 문서 인덱스 포함)
- **`.vscode/`**: VSCode 및 Cursor용 에디터 설정과 권장 확장 기능 목록
- **`config/`**: 환경 변수 템플릿, Marp CLI 등 프로젝트 전역 설정 파일

### 📚 문서

- **`docs/setup/`**: 환경 셋업 가이드, MCP 서버 및 타임 서버 설정 문서, 보안 점검 문서
- **`samples/`**: Marp 및 Jupyter 예제 파일
- **`ObsidianVault/Templates/`**: 문서 작성용 템플릿(0001~0013번)

### 🛠️ 개발 환경

- **`mcp-time/`**: 타임스탬프 제공 MCP 서버 (Docker 기반)
- **`scripts/`**: 프로젝트 관리 및 자동화를 위한 유틸리티 스크립트
- **`setup-web/`**: 브라우저 기반 설치·환경 구성 도구

### 🎓 학습 콘텐츠

- **`CursorCourse/`**: 단계별 Cursor 학습 자료 (문서화, 라이브 코딩 포함)
- **`ObsidianVault/`**: 프로젝트 지식 베이스(문서 및 작업 로그 포함)

## 🚀 빠른 시작 (Quick Start)

1. **프로젝트 클론**
2. **`bash setup_complete_environment.sh`실행**
3. **`config/env.local.template`을 `.env.local`에 복사하고 설정**
4. **Cursor 재시작**

---

최종업데이트: 2025-08-01 18:55:00 KST
