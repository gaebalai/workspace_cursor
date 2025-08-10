# Chapter 3: Claude Code + Tmux 연습 개발

## 🎯 이 장에서 배우는 것

현대의 AI 개발 현장에서 실제로 사용되고 있는 **Claude Code와 Tmux를 조합한 실용적인 개발 워크플로**를 체험합니다.

### 🌟 학습 내용

- **Tmux 세션 관리**: 개발 환경의 지속성과 효율적인 멀티태스킹
- **Claude Code 구현**: AI를 통한 고속 프로토타이핑 기법
- **AI 협력 개발**: Cursor ⟷ Claude Code의 연계 기법
- **🛡️ 안전 보증**: 위험 명령 자동 감지 및 교체 시스템
- **실천 프로젝트**: 3단계 번역 앱 개발

### 🏗️ 실천 워크플로

```
1. Cursor(요구사항 정의·리뷰)
↓
2. Tmux (세션 관리·환경 통일)
↓
3. Claude Code (실장·프로토타이핑)
↓
4. 품질 확인·반복 개선
```

## 📚 콘텐츠 구성

### 🛡️ **필수**: [안전 Hooks 설정](safety_hooks_setup.md)

**Claude Code 사용하기 전에 반드시 설정해 주세요**

- 위험 명령(`rm -rf` 등) 자동 감지 및 경고
- 안전한 대체 수단 (`gomi`)에 대한 자동 대체 제안
- 초보자를 위한 안전 보호 시스템

### 1. [Tmux 설정 가이드](tmux_setup_guide.md)

- Tmux 설치 및 기본 설정
- 개발 세션 구성
- 실용적인 키 바인딩 설정

### 2. [Claude Code 기초](claude_code_basics.md)

- Claude Code의 특징과 사용법
- 효과적인 프롬프트 기법
- 구현 품질 향상 방법

### 3. [실천 워크플로](workflow_practice.md)

- AI 협력 개발의 구체적 절차
- 도구 간 협력의 모범 사례
- 효율화 기술

### 4. [번역 앱 실례](translation_app_example/)

- 실제 프로젝트를 통한 학습
- Next.js + shadcn/ui + LLM API
- 완벽하게 작동하는 샘플 코드

### 5. [연습문제](exercises/)

- 단계적 학습 과제
- 실력 확인 테스트
- 발전 과제

## 🚀 시작하는 방법

### 전제 조건

- Cursor IDE의 기본 조작(Chapter 1-2 완료 권장)
- Node.js v18+ 설치됨
- 터미널 조작의 기초 지식

### 🛡️ **Step 0: 안전 설정(필수)**

```bash
# 우선 안전 훅 설정
# 자세한 내용은 safety_hooks_setup.md를 참조하십시오.

# gomi 설치
brew install gomi

# 안전 후크 설정
curl -L https://raw.githubusercontent.com/your-repo/safety-hooks.sh | bash

# 설정 확인
claude-start
```

### Step 1: 설정

```bash
# Tmux 설치(macOS)
brew install tmux

# Tmux 설치(Ubuntu/Debian)
sudo apt install tmux

#이 장의 디렉토리로 이동
cd CursorCourse/Chapter3_ClaudeCodeTmux

# Cursor에서 열기
cursor .
```

## 🛡️ 안전성에 중점을 둔 학습 환경

### 초보자를위한 안전 보호 기능

- ✅ **위험 명령 자동 감지**: `rm -rf`, `sudo`, `chmod 777` 등
- ✅ **안전 대체 제안**: `gomi`에 의한 복원 가능 삭제
- ✅ **실행 전 확인**: 잠재적 위험 명령 사전 경고
- ✅ **로깅** : 위험 명령 실행 내역 추적

### 안전 학습의 흐름

```
1. 안전 후크 설정 → 2. 기초 학습 → 3. 실천 개발 → 4. 안전 확인
```

## 💡 학습 포인트

### 📝 실천 중심 학습

- 이론뿐만 아니라 실제로 손을 움직여
- 각 툴의 특성을 이해한 구분
- 프로젝트 완성까지 일련의 흐름을 체험

### 🤖 AI 협력 개발 습득

- AI의 특기·불특의를 이해
- 적절한 지시를 내는 방법을 마스터
- 인간과 AI의 역할 분담 학습

### ⚡ 효율화의 실감

- 기존 방법과의 개발 시간 비교
- 품질을 유지하면서 빠른 개발
- 지속적인 개선주기 체험

### 🛡️ 안전의 체득

- 위험조작 사전 회피
- 안전한 명령 선택 습관화
- 복원 가능성을 중시한 조작

## 📊 습득 목표

이 장을 완료하면 다음 기술을 습득합니다:

- [ ] **Tmux 마스터**: 세션 관리를 통한 효율적인 개발 환경 구축
- [ ] **Claude Code 활용**: AI를 이용한 고속 실장 기법
- [ ] **워크플로 설계**: AI 협력 개발 프로세스 구축 및 최적화
- [ ] **🛡️ 안전 조작**: 위험 회피와 안전한 명령 운용
- [ ] **실습 프로젝트** : 완벽하게 작동하는 웹 응용 프로그램 개발
- [ ] **품질 보증**: HITL(Human-in-the-Loop)을 통한 품질 관리

## ⏱️ 추정 학습 시간

- **🛡️ 안전 설정**: 30분(필수·최우선)
- **기본 학습**: 2-3시간(Tmux + Claude Code 기초)
- **실천 프로젝트**: 4-6시간(번역 앱 개발)
- **연습·발전**: 2-4시간(추가 과제)

**총**: 8.5-13.5 시간

## 🎯 다음 단계

이 장을 마쳤으면:

1. **[Chapter 4: MultiAgent](../Chapter4_MultiAgent/)**로 이동
2. 보다 복잡한 프로젝트에서 응용 연습
3. 팀 개발에서 워크플로우 공유
4. 기업·조직에서의 도입 검토

## 🚨 중요: 안전 우선 정책

### 학습 시작 전 필수 확인

```bash
# 안전 설정 확인
claude-start

# 위험 명령 테스트
rm -rf test_file # 경고가 표시되면 설정 완료

#gomi 동작 확인
gomi test_file # 안전 삭제가 작동하면 준비 완료
```

### 학습 중 참고 사항

- **Claude Code의 출력**은 반드시 내용을 확인한 후 실행
- **위험경고**가 나오면 반드시 내용을 이해한 후 판단
- **모르는 명령**은 실행하기 전에 조사하는 습관을 붙인다
- **정기 백업**으로 만일 준비

## 🔗 관련 리소스

- [Tmux 공식 문서](https://github.com/tmux/tmux/wiki)
- [Claude API 문서](https://docs.anthropic.com/)
- [Next.js 공식 가이드](https://nextjs.org/docs)
- [shadcn/ui 구성 요소](https://ui.shadcn.com/)
- [Gomi - 안전 삭제 도구](https://github.com/b4b4r07/gomi)

---

**🛡️🚀 안전성을 확보한 후, Claude Code + Tmux로 현대적인 AI 협조 개발을 체험하세요!**

**반드시 [안전 후크 설정](safety_hooks_setup.md)부터 시작하십시오**

---

최종업데이트: 2025-08-01 18:55:00 KST
