# 번역 앱 실례 - 3단계 번역 앱

## 🎯 프로젝트 개요

이 예제에서는 **AI 협력 개발 워크플로**를 사용하여 일본어 텍스트를 "공식, 캐주얼, 보통"의 세 가지 톤으로 영어 번역하는 웹 응용 프로그램을 구축합니다.

### 기술 스택

- **Frontend**: Next.js 15 + TypeScript + shadcn/ui + Tailwind CSS
- **AI**: OpenAI GPT-4 / Anthropic Claude
- **Tools**: Cursor + Tmux + Claude Code

### 완성된 애플리케이션의 특징

- ✅ 3단계 번역(포멀·캐주얼·보통)
- ✅ LLM 공급자 선택(OpenAI/Claude)
- ✅ Demo 기능(API 키가 필요 없어 동작 확인)
- ✅ 에러 핸들링 폴백 기능
- ✅ 아름다운 UI(shadcn/ui 사용)
- ✅ 복사 기능 · UX 배려

## 📁 파일 구성

```
translation_app_example/
├── README.md                           # 이 파일
├── requirements_definition.md          # 요구 사항 정의
├── implementation_prompt.md            # Claude Code 구현 프롬프트
├── workflow_steps.md                   # 워크플로우 실습 절차
├── source_code/                        # 완성 소스 코드
│   ├── src/
│   │   ├── app/
│   │   │   ├── page.tsx
│   │   │   └── api/translate/route.ts
│   │   ├── components/
│   │   │   └── TranslationForm.tsx
│   │   └── lib/
│   │       ├── prompts.ts
│   │       └── llm-service.ts
│   ├── package.json
│   ├── components.json
│   └── demo-test.html
└── lessons/                            # 단계별 학습 가이드
    ├── lesson1_requirements.md
    ├── lesson2_tmux_setup.md
    ├── lesson3_claude_implementation.md
    ├── lesson4_cursor_review.md
    └── lesson5_hitl_qa.md
```

## 🚀 학습 진행 방법

### Step 1: 요구 사항 정의 이해

[requirements_definition.md](requirements_definition.md)를 읽고 프로젝트의 전체 이미지를 파악합니다.

### Step 2: 워크플로우 연습

[workflow_steps.md](workflow_steps.md)에 따라 실제 AI 협력 개발 프로세스를 경험합니다.

### Step 3: 단계별 학습

`lessons/` 디렉토리의 각 레슨을 차례로 진행합니다.

### Step 4: 구현 경험

[implementation_prompt.md](implementation_prompt.md)를 사용하여 Claude Code에서 구현을 경험합니다.

### Step 5: 소스 코드 분석

`source_code/` 의 완성판 코드를 분석해, 이해를 깊게 합니다.

## 📊 학습 효과 증명

이 예제를 통해 다음과 같은 효과를 느낄 수 있습니다.

### 개발 효율 향상

```
기존 기술:
- 요구 사항 정의: 2-4 시간
- 구현: 8-12 시간
- 리뷰·수정: 2-4시간
- 합계: 12-20 시간

AI 협력 개발:
- 요구사항 정의: 30분(Cursor 활용)
- 구현: 2-3시간(Claude Code 활용)
- 리뷰·수정: 1시간(AI협조 리뷰)
- 합계: 3.5-4.5 시간

효율성: 75-80% 단축
```

### 품질 향상

- **TypeScript 형식 안전성**: 엄격한 형식 정의
- **오류 처리**: 포괄적인 예외 처리
- **사용성**: Demo 기능/복사 기능
- **보수성**: 명확한 아키텍처

### 스킬 습득

- **AI 협력 개발 프로세스**: 현대적인 개발 기법
- **복수 AI 도구 연계**: Cursor ⟷ Claude Code
- **세션 관리**: Tmux를 통한 효율성
- **품질 보증**: HITL(Human-in-the-Loop)

## 💡 연습의 포인트

### 성공 요인

1. **명확한 요구사항 정의**: Cursor와의 대화적 상세화
2. **단계적 구현**: Claude Code의 특성 활용
3. **계속적인 검토**: AI 협력을 통한 품질 향상
4. **HITL 확인**: 인간 중심의 최종 품질 보증

### 주의사항

- API 키의 적절한 관리(배포 시)
- 보안 고려 사항 준수
- 프롬프트의 지속적인 개선
- 팀 개발 시 표준화

## 🔄 응용 · 발전

### 향상된 기능 아이디어

1. **다국어 대응**: 중국어·한국어 번역
2. **오디오 입력**: Web Speech API 통합
3. **이력 기능**: LocalStorage 활용
4. **API 관리**: 사용량 제한 및 키 관리

### 다른 프로젝트에 적용

- 웹 애플리케이션 일반
- API 서버 개발
- 데이터 처리 도구
- 자동화 스크립트

## 📚 관련 자료

### 이 프로젝트에서 참조

- [../tmux_setup_guide.md](../tmux_setup_guide.md)
- [../claude_code_basics.md](../claude_code_basics.md)
- [../workflow_practice.md](../workflow_practice.md)

### 외부 리소스

- [Next.js 공식문서](https://nextjs.org/docs)
- [shadcn/ui 컴포넌트](https://ui.shadcn.com/)
- [OpenAI API](https://platform.openai.com/docs)
- [Anthropic Claude API](https://docs.anthropic.com/)

---

**🎯 실제 프로젝트를 통해 AI 협력 개발의 실천력을 습득합시다!**

먼저 [requirements_definition.md](requirements_definition.md)부터 시작하여 단계적으로 학습을 진행하십시오.

---

최종 업데이트: 2025-05-28 19:05:00 KST
