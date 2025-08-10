# Claude Code 기초

## 🎯 Claude Code란?

**Claude Code**는 Anthropic의 Claude AI를 활용한 코딩 어시스턴트입니다. 자연언어에 의한 지시로, 고품질의 코드를 생성·수정할 수 있습니다.

### Claude Code의 특징

1. **고품질 코드 생성**: 최신 모범 사례 준수
2. **컨텍스트 이해**: 전체 프로젝트를 고려한 구현
3. **단계적 구현**: 복잡한 기능을 단계적으로 구축
4. **오류 처리**: 강력한 오류 처리 자동 생성
5. **문서 생성**: 코멘트나 README도 동시 작성

### Cursor와의 차이

| 특징            | Cursor                        | Claude Code                  |
| --------------- | ----------------------------- | ---------------------------- |
| **특기 분야**   | 대화적 요구 사항 정의 및 검토 | 집중적 구현 및 프로토 타이핑 |
| **작업 스타일** | 대화 형                       | 일괄 처리                    |
| **코드 품질**   | 고품질·보수적                 | 고품질·실험적                |
| **사용 장면**   | 요구사항 정리·코드 리뷰       | 기능 구현·테스트 작성        |

## 🚀 기본 사용법

### 액세스 방법

Claude Code는 다음과 같은 방법으로 액세스할 수 있습니다:

1. **Claude.ai 웹 인터페이스**
2. **API 경유**(개발자용)
3. **VSCode 확장 기능**(타사)

### 기본적인 상호 작용 패턴

```
1. 요구의 명확화
2. 단계적 구현
3. 테스트 및 검증
4. 개선·최적화
```

## 💡 효과적인 프롬프트 기법

### 1. 구체적인 요청 지정

**❌ 나쁜 예:**

```
번역 앱 만들기
```

**✅ 좋은 예:**

```
Next.js + TypeScript + shadcn/ui를 사용하여,
일본어 텍스트를 「포멀 캐주얼 보통」의 3 개의 톤으로
영어로 번역할 웹 응용 프로그램을 만듭니다.

요구 사항:
- OpenAI API / Claude API 지원
- 오류 처리 및 데모 기능
- 반응형 대응
- TypeScript에서 형식 안전한 구현
```

### 2. 단계적 구현 요청

```
다음 단계에서 구현을 진행하십시오:

Phase 1: 프로젝트 기반 구축
- Next.js 프로젝트 생성
- 필요한 종속성 설치
- 기본 디렉토리 구성

Phase 2: 핵심 기능 구현
- LLM 서비스 클래스
- 번역 프롬프트 정의
- API Route 구현

Phase 3: UI 구현
- 메인 컴포넌트
- shadcn/ui 통합
- 반응형 대응

Phase 4: 품질 향상
- 오류 처리
- 데모 기능
- 테스트 작성

각 Phase가 완료되면 다음 Phase로 진행하기 전에 확인을 부탁합니다.
```

### 3. 컨텍스트 제공

```
프로젝트 정보:
- 기술 스택: Next.js 15, TypeScript, shadcn/ui, Tailwind CSS
- API: OpenAI GPT-4, Anthropic Claude
- 대상 사용자: 개인 이용자
- 실행 환경: 로컬 개발 → Vercel 배포

제약:
- API 키 미설정에서도 Demo 기능으로 동작하는 것
- 모바일 대응 불필요
- 사용자 인증 필요 없음
- 데이터 지속성 필요 없음(로컬 전용)

품질 요구 사항:
- TypeScript형 안전성 확보
- 적절한 오류 처리
- 성능 고려
- 유지하기 쉬운 코드 구성
```

### 4. 예상 출력 형식 지정

````
출력 형식:
1. 구현 코드를 파일 단위로 제시
2. 각 파일의 역할과 중요한 포인트를 설명
3. 설치나 설정이 필요한 명령을 명기
4. 동작 확인 방법 포함
5. 예상되는 문제와 그 대처법

코드 블록은 언어를 지정합니다:
```typescript
// TypeScript코드
````

```bash
# 터미널 명령
```

````

## 🛠️ 구현 품질 향상 방법

### 코드 품질 체크 포인트

#### 1. TypeScript 유형 안전성
```typescript
// ✅ 좋은 예 : 명확한 유형 정의
interface TranslationResult {
  formal: string;
  casual: string;
  normal: string;
}

// ❌ 나쁜 예: any 형식 사용
const result: any = await translate(text);
````

#### 2. 오류 처리

```typescript
// ✅ 좋은 예 : 단계적 오류 처리
try {
  const result = await llmService.translate(text);
  return { success: true, data: result };
} catch (error) {
  if (error instanceof APIError) {
    return { success: false, error: "API 호출에 실패했습니다" };
  } else if (error instanceof NetworkError) {
    return { success: false, error: "네트워크 오류가 발생했습니다" };
  } else {
    return { success: false, error: "예기치 않은 오류가 발생했습니다" };
  }
}
```

#### 3. 성능 고려

```typescript
// ✅ 좋은 예 : 병렬 처리
const translations = await Promise.all([
  translateFormal(text),
  translateCasual(text),
  translateNormal(text),
]);

// ❌ 나쁜 예 : 순차 처리
const formal = await translateFormal(text);
const casual = await translateCasual(text);
const normal = await translateNormal(text);
```

### Claude Code에 대한 품질 지침

```
구현시 품질 요구 사항:
1. TypeScript 엄격 모드에서의 형 안전성 확보
2. 각 함수에 JSDoc 주석 부여
3. 에러 케이스를 모두 고려한 핸들링
4. 성능을 고려한 비동기 처리
5. 테스터빌리티를 고려한 설계
6. 미래의 확장성을 고려한 아키텍처

코딩 규칙:
- 함수 이름: 낙타 케이스
- 상수: UPPER_SNAKE_CASE
- 파일 이름: kebab-case
- 구성 요소 이름: PascalCase
```

## 🔄 반복 개선 프로세스

### 1. 최초 구현

```
첫 번째 구현 요청:
"번역 앱 프로토타입 만들기"
```

### 2. 리뷰 및 개선

```
구현 내용을 검토하고 개선점을 지적 :
"다음 사항을 개선하세요.
1. 데모 기능이 불완전합니다.
2. 오류 메시지는 영어 전용입니다.
3. 로딩 상태 표시가 부자연스럽습니다"
```

### 3. 기능 추가

```
새로운 기능 추가 요청 :
"다음 기능을 추가하세요.
1. 번역 결과 복사 기능
2. 문자 수 제한 표시
3. 번역 이력의 일시저장"
```

### 4. 최적화

```
성능 최적화 요청 :
"다음 관점에서 최적화하세요.
1. API 호출 횟수 감소
2. UI 응답성 향상
3. 메모리 누수 방지"
```

## 📊 Claude Code 활용 패턴

### 패턴 1: 프로토타이핑

```
용도: 아이디어의 신속한 구현
특징: 완벽보다 속도 중시
적용 장면: 개념 검증, 데모 작성
```

### 패턴 2: 기능 구현

```
용도: 구체적인 기능 구현
특징: 품질과 유지 보수성 중시
적용 장면: 본격적인 개발, 리팩토링
```

### 패턴 3: 문제 해결

```
용도: 특정 기술적 문제 해결
특징 : 원인 분석 및 솔루션 제시
적용 장면: 디버깅, 성능 개선
```

### 패턴 4: 문서 생성

```
용도: 코드에서 문서 생성
특징: 기술 사양서, API 사양서
적용 장면: 프로젝트 완료 후 인계
```

## 🎯 연습 연습

### 연습 1: 기본 프롬프트 만들기

**과제**: 간단한 Todo 앱을 만드는 프롬프트를 작성해 보세요.

**포인트**:

- 기술 스택을 명확하게 지정
- 기능 요구 사항을 구체적으로 설명
- 품질 요구 사항 포함

### 연습 2: 단계적 구현 지침

**과제**: 연습 1의 Todo 앱을 단계적으로 구현하는 지침을 만드세요.

**포인트**:

- 논리적 구현 순서
- 각 단계의 완료 조건
- 다음 단계로의 전환 조건

### 연습 3: 품질 개선 지침

**이슈**: 구현된 코드에 대한 개선 지침을 작성하세요.

**포인트**:

- 구체적인 문제점 지적
- 개선 후 기대 상태
- 검증 방법 제시

## 🛡️ 주의점과 모범 사례

### 하지 말아야 할 일

- ❌ 너무 애매한 지시
- ❌ 한 번에 너무 많은 요청
- ❌ 문맥없는 질문
- ❌ 출력 확인 없이 다음 단계 진행

### 추천

- ✅ 명확하고 구체적인 지시
- ✅ 단계적인 구현 진행
- ✅ 충분한 컨텍스트 제공
- ✅ 각 단계에서의 확인·검증

### 보안 고려 사항

```
기밀 정보 취급:
- API 키 등의 비밀 정보는 공유하지 않음
- 개인정보가 포함된 데이터는 사용하지 않음
- 프로덕션 환경의 설정 정보는 별도 관리
```

## 📚 참고 자료

- [Claude API Documentation](https://docs.anthropic.com/)
- [프롬프트 엔지니어링 가이드](https://docs.anthropic.com/claude/docs/prompt-engineering)
- [Claude Best Practices](https://docs.anthropic.com/claude/docs/best-practices)

---

**🤖 Claude Code를 효과적으로 활용하여 고품질의 구현을 실현하세요!**

다음은 [연습 워크플로](workflow_practice.md)에서 Cursor + Tmux + Claude Code의 연동 기술을 학습합니다.

---

최종업데이트: 2025-08-01 18:55:00 KST
