# Cursor to Marp - 프로젝트 버전

Cursor의 AI 어시스턴트를 사용하여 Markdown 파일에서 Marp 슬라이드를 쉽게 생성하는 워크플로입니다.

## 📁 파일 구조

```
SampleCursorProject/
├── .cursor/
│   ├── rules/
│   │   └── global.mdc                 # 글로벌 규칙
│   └── settings.json                  # Cursor설정
├── ObsidianVault/
│   └── Templates/                     # 템플릿 파일군
│       ├── 0004_Marp템플릿기본.md
│       ├── 0005_Marp슬라이드생성규칙.md
│       ├── 0006_Marp제작가이드_CursorAI버전.md
│       ├── 0007_Marp작성가이드_ObsidianVault버전.md
│       └── 0008_프레젠테이션예시_멀티에이전트연구.md
├── CursorCourse/
│   └── Chapter1_Documentation/
│       ├── marp_template.md           # Marp템플릿
│       ├── marp_creation_guide.md     # 이 파일
│       ├── slide_rules.md             # 슬라이드 생성규칙
│       └── presentation_example.md    # 프레젠테이션 예시
├── SmapleFile_input/                  # 입력파일용 디렉토리
│   └── *.md                          # 변환할 Markdown파일
└── README.md                          # 프로젝트 설명
```

## 🚀 설정

### 1. 전제 조건

- [Cursor](https://cursor.sh/)설치
- VS Code 확장 기능 "Marp for VS Code" 추가
- 추천 테마 설정(선택 사항)

### 2. 테마 설정(선택 사항)

VS Code의 Settings > Markdown > Marp: Themes에 다음을 추가:

```
https://cunhapaulo.github.io/style/freud.css
```

### 3. 인기 테마

- gradient
- beamer
- border
- dracula
- speee
- plato
- heidegger

## 🎯 기본 사용법

### Step 1: 입력 파일 준비

1. `SmapleFile_input/`로 변환하고 싶은 Markdown 파일을 배치
2. 또는 임의의 위치에 있는 Markdown 파일 사용

### Step 2: 규칙 적용

Cursor AI 채팅에서 다음과 같이 규칙을 설정합니다:

```
@0005_Marp슬라이드생성규칙.md를 사용하여 슬라이드를 생성하십시오.
```

또는

```
@slide_rules.md를 사용하여 슬라이드를 생성하십시오.
```

### Step 3: 슬라이드 생성

Cursor의 AI 채팅에 다음과 같이 지시 :

```
@[대상파일명].md를 기준으로 슬라이드 생성
```

## 📋 생성되는 슬라이드의 특징

- **형식**: 16:9 와이드 형식
- **스타일**: 상하 검정 테두리 + 포인트(강조) 라인
- **폰트**: Noto Sans KR（한국어 최적화）
- **구성**: 제목 → 의제 → 본문 → 요약
- **문자수**: 제목 13자 이내, 적절한 정보량

## 🖼️ 이미지 사용

1. 이미지 파일을 적절한 디렉토리에 배치
   - `CursorCourse/Chapter1_Documentation/images/`
   - 또는 상대 경로에서 참조 가능한 위치
2. 슬라이드에서는 상대 경로 `./images/filename.png`에서 참조
3. 로고 이미지는 권장

## ⚠️ 주의사항

### 한국어 대응

- 글꼴: 'Noto Sans KR'사용
- 문자 깨짐 방지를 위한 인코딩 대응

### 슬라이드 품질

- 슬라이드당 최대 5개의 요점
- 표는 4열 이내
- 글머리 기호는 2계층까지

### 파일 명명

- 자동 생성되는 파일명: `YYYYMMDD_타이틀.md`
- 수동 조정도 가능

## 🛠️ 사용자 정의

### 템플릿 편집

- `marp_template.md`: 기본 구조 사용자 정의
- `0004_Marp템플릿_본문.md`: 더 자세한 템플릿

### 규칙 조정

- `slide_rules.md`: Chapter1에 대한 생성 규칙
- `0005_Marp슬라이드생성규칙.md`: ObsidianVault용생성규칙

## 📊 활용 예시

### 기술 프리젠테이션

- 엔지니어를 위한 스터디그룹
- 팀내 기술공유
- 컨퍼런스 발표

### 비즈니스 프레젠테이션

- 기획 제안
- 진행 보고
- 연수 자료

## 🔗 참고 링크

- [Marp for VS Code](https://marketplace.visualstudio.com/items?itemName=marp-team.marp-vscode)
- [Marp 공식문서](https://marp.app/)

---

최종업데이트: 2025-08-01 18:55:00 KST
