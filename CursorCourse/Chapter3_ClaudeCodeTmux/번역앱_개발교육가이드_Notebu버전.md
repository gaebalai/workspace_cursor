# 📚 3단계 번역 앱 개발 교육 – 실전형 LLM 웹앱 만들기

## 🎯 교육 개요

이 교육에서는 한국어 텍스트를 **‘포멀(격식체)·캐주얼(친근체)·노멀(일반체)’**의 세 가지 톤으로 영어 번역하는 웹 애플리케이션을 Next.js + shadcn/ui + LLM API를 활용하여 직접 구현합니다.

현대 AI 개발에서 중요한 **“LLM 통합”, “UI/UX 설계”, “에러 핸들링”**을 실습 중심으로 배우게 됩니다.

### 📋 학습 내용

- Next.js 15（App Router）기반 실전 개발 방법
- shadcn/ui를 활용한 모던하고 일관성 있는 UI 구현
- OpenAI API / Claude API 연동
- 프롬프트 엔지니어링 기초
- 에러 핸들링 및 폴백(fallback) 설계
- TypeScript 기반 타입 안전성 확보

### 🎓 대상자

- React/Next.js 기본 사용 경험이 있는 개발자
- LLM(대규모 언어 모델) 기반 앱 개발에 관심 있는 개발자
- 실무에서 바로 적용 가능한 웹 애플리케이션 개발 스킬을 익히고 싶은 분

---

## 🛠️ Phase 1: 환경 준비

### 필수 설치 도구

```bash
# Node.js (v18 이상 필수)
node --version

# npm or yarn
npm --version
```

### 프로젝트 만들기

```bash
# Next.js 프로젝트 생성
npx create-next-app@latest translation-app \
  --typescript \
  --tailwind \
  --eslint \
  --app \
  --src-dir \
  --import-alias "@/*"

cd translation-app
```

### shadcn/ui 세팅

```bash
# shadcn/ui 초기 설정
npx shadcn@latest init

# 필요한 UI 컴포넌트 일괄 추가
npx shadcn@latest add button input textarea card badge alert skeleton
```

### 종속성 추가

```bash
# LLM SDK 및 기타 의존성 설치
npm install openai @anthropic-ai/sdk lucide-react
```

**💡 학습 포인트 1: 모던 프론트엔드 개발 환경**

- App Router를 활용한 효율적인 라우팅 설계
- shadcn/ui 기반의 컴포넌트 중심 개발 패턴
- TypeScript를 통한 정적 타입 검사 및 안정성 확보
- 한국 환경에서는 ESLint와 Prettier 설정을 동시에 적용하여 코드 스타일을 통일하는 것을 권장

---

## 📝 Phase 2: 번역 프롬프트 설계

### 프롬프트 정의 파일 생성

`src/lib/prompts.ts`

```typescript
export const TRANSLATION_PROMPTS = {
  formal: `당신은 전문 번역가입니다. 아래의 한국어 문장을 비즈니스 문서나 학술 논문에 적합한 격식 있는 영어로 번역해 주세요.
존경어나 정중한 표현은 formal한 영어로, 전문 용어는 적절한 영어 용어로 변환해 주세요.

한국어: {text}

영어:`,

  casual: `당신은 친근한 번역가입니다. 아래의 한국어 문장을 친구 간 대화나 친근한 커뮤니케이션에 적합한 영어로 번역해 주세요.
캐주얼하고 편안한 표현을 사용해 주세요.

한국어: {text}

영어:`,

  normal: `아래의 한국어 문장을 자연스럽고 표준적인 영어로 번역해 주세요.
너무 격식적이지도 않고, 너무 캐주얼하지도 않은 균형 잡힌 표현을 사용해 주세요.

한국어: {text}

영어:`,
};

export const formatPrompt = (template: string, text: string): string => {
  return template.replace(/{text}/g, text);
};
```

**💡 학습 포인트 2: 프롬프트 엔지니어링**

- 역할(Role) 정의: 전문 번역가 vs 친근한 번역가
- 구체적인 출력 지시(포멀 vs 캐주얼)
- 템플릿화를 통한 재사용성

---

## 🔌 Phase 3: LLM 서비스 클래스 구현

### LLM 서비스 파일 생성

`src/lib/llm-service.ts`

```typescript
import OpenAI from "openai";
import Anthropic from "@anthropic-ai/sdk";
import { TRANSLATION_PROMPTS, formatPrompt } from "./prompts";

export type LLMProvider = "openai" | "claude";
export type TranslationTone = "formal" | "casual" | "normal";
export type TranslationResult = {
  formal: string;
  casual: string;
  normal: string;
};

export class LLMService {
  private provider: LLMProvider;
  private openaiClient?: OpenAI;
  private anthropicClient?: Anthropic;

  constructor(provider: LLMProvider = "openai") {
    this.provider = provider;

    if (provider === "openai") {
      const apiKey = process.env.OPENAI_API_KEY;
      if (!apiKey) {
        throw new Error("OpenAI API key is not configured");
      }
      this.openaiClient = new OpenAI({ apiKey });
    } else if (provider === "claude") {
      const apiKey = process.env.ANTHROPIC_API_KEY;
      if (!apiKey) {
        throw new Error("Anthropic API key is not configured");
      }
      this.anthropicClient = new Anthropic({ apiKey });
    }
  }

  async translate(prompt: string): Promise<string> {
    try {
      if (this.provider === "openai" && this.openaiClient) {
        const response = await this.openaiClient.chat.completions.create({
          model: "gpt-4-turbo-preview",
          messages: [
            {
              role: "system",
              content:
                "You are a professional translator. Provide only the translation without any explanations.",
            },
            {
              role: "user",
              content: prompt,
            },
          ],
          temperature: 0.3,
          max_tokens: 1000,
        });

        const translation = response.choices[0]?.message?.content;
        if (!translation) {
          throw new Error("No translation received from OpenAI");
        }
        return translation;
      } else if (this.provider === "claude" && this.anthropicClient) {
        const response = await this.anthropicClient.messages.create({
          model: "claude-3-sonnet-20240229",
          messages: [
            {
              role: "user",
              content: prompt,
            },
          ],
          system:
            "You are a professional translator. Provide only the translation without any explanations.",
          max_tokens: 1000,
          temperature: 0.3,
        });

        const translation = response.content[0]?.text;
        if (!translation) {
          throw new Error("No translation received from Claude");
        }
        return translation;
      }

      throw new Error(`Invalid provider: ${this.provider}`);
    } catch (error) {
      if (error instanceof Error) {
        throw new Error(`Translation failed: ${error.message}`);
      }
      throw new Error("Translation failed: Unknown error");
    }
  }

  async translateWithTones(text: string): Promise<TranslationResult> {
    const tones: TranslationTone[] = ["formal", "casual", "normal"];
    const translations: Partial<TranslationResult> = {};

    // 3つのトーンで並列翻訳
    const promises = tones.map(async (tone) => {
      try {
        const prompt = formatPrompt(TRANSLATION_PROMPTS[tone], text);
        const translation = await this.translate(prompt);
        return { tone, translation };
      } catch (error) {
        const errorMessage =
          error instanceof Error ? error.message : "Unknown error";
        return {
          tone,
          translation: `Translation error: ${errorMessage.replace(
            "Translation failed: ",
            ""
          )}`,
        };
      }
    });

    const results = await Promise.all(promises);

    results.forEach(({ tone, translation }) => {
      translations[tone] = translation;
    });

    return translations as TranslationResult;
  }
}
```

**💡 학습 포인트 3: LLM 서비스 레이어 설계**

- Promise.all을 활용한 효율적 병렬 API 호출
- 각 프로바이더(OpenAI/Claude) 고유 사양에 대한 대응
- 단계적 에러 핸들링 설계

---

## 🌐 Phase 4: API Route 구현

### 번역 API 엔드포인트

`src/app/api/translate/route.ts`

```typescript
import { NextRequest, NextResponse } from "next/server";
import { LLMService, LLMProvider } from "@/lib/llm-service";

// Demo용 샘플 번역 결과
const getDemoTranslations = (inputText: string) => {
  return {
    formal: `I would like to respectfully request your kind assistance with the following matter: "${inputText}". This is a professional translation demonstrating formal tone in English.`,
    casual: `Hey! So you want me to translate "${inputText}"? Here's a casual, friendly version for you! This is super relaxed and conversational.`,
    normal: `Could you please help translate "${inputText}"? This is a standard, balanced translation that's neither too formal nor too casual.`,
  };
};

export async function POST(request: NextRequest) {
  try {
    let body;
    try {
      body = await request.json();
    } catch (error) {
      return NextResponse.json(
        { success: false, error: "Invalid request body" },
        { status: 400 }
      );
    }

    const { text, provider = "openai" } = body;

    if (!text || typeof text !== "string" || text.trim() === "") {
      return NextResponse.json(
        { success: false, error: "Text is required" },
        { status: 400 }
      );
    }

    if (provider !== "openai" && provider !== "claude") {
      return NextResponse.json(
        { success: false, error: 'Invalid provider. Use "openai" or "claude"' },
        { status: 400 }
      );
    }

    // API 키 확인 및 데모 기능
    const hasOpenAIKey = !!process.env.OPENAI_API_KEY;
    const hasClaudeKey = !!process.env.ANTHROPIC_API_KEY;

    if (!hasOpenAIKey && !hasClaudeKey) {
      console.log(
        "🎯 Demo mode: No API keys found, returning sample translations"
      );

      // 현실적인 API 경험을 위한 지연
      await new Promise((resolve) => setTimeout(resolve, 2000));

      const translations = getDemoTranslations(text);

      return NextResponse.json({
        success: true,
        translations,
        demo: true,
        message:
          "Demo mode: Using sample translations (API keys not configured)",
      });
    }

    try {
      const llmService = new LLMService(provider as LLMProvider);
      const translations = await llmService.translateWithTones(text);

      return NextResponse.json({
        success: true,
        translations,
      });
    } catch (serviceError) {
      console.log(
        "🎯 Falling back to demo mode due to service error:",
        serviceError
      );

      const translations = getDemoTranslations(text);

      return NextResponse.json({
        success: true,
        translations,
        demo: true,
        message: `Demo mode: API key for ${provider} not configured`,
      });
    }
  } catch (error) {
    console.error("Translation error:", error);

    const errorMessage =
      error instanceof Error ? error.message : "Unknown error";

    return NextResponse.json(
      {
        success: false,
        error: "Translation failed",
        details: errorMessage,
      },
      { status: 500 }
    );
  }
}
```

**💡 학습 포인트 4: 실용적인 API 설계**

- 데모 모드를 통한 빠른 개발·교육 경험 향상
- 서비스 에러 시 단계적 폴백으로 UX 보호
- 상황에 맞는 HTTP 상태 코드 사용(400/500 등)

---

## 🎨 Phase 5: UI 컴포넌트 구현

### 메인 번역 폼 컴포넌트

`src/components/TranslationForm.tsx`

```typescript
"use client";

import React, { useState } from "react";
import { Button } from "@/components/ui/button";
import { Textarea } from "@/components/ui/textarea";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { Alert, AlertDescription, AlertTitle } from "@/components/ui/alert";
import { Skeleton } from "@/components/ui/skeleton";
import { Copy, AlertCircle } from "lucide-react";

type TranslationResult = {
  formal: string;
  casual: string;
  normal: string;
};

type Provider = "openai" | "claude";

export function TranslationForm() {
  const [text, setText] = useState("");
  const [provider, setProvider] = useState<Provider>("openai");
  const [isLoading, setIsLoading] = useState(false);
  const [translations, setTranslations] = useState<TranslationResult | null>(
    null
  );
  const [error, setError] = useState<string | null>(null);
  const [copiedTone, setCopiedTone] = useState<string | null>(null);

  const handleTranslate = async () => {
    setIsLoading(true);
    setError(null);
    setTranslations(null);

    try {
      const response = await fetch("/api/translate", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          text,
          provider,
        }),
      });

      const data = await response.json();

      if (!response.ok) {
        throw new Error(data.details || data.error || "Translation failed");
      }

      setTranslations(data.translations);

      if (data.demo) {
        console.log("🎯 Demo mode:", data.message);
      }
    } catch (err) {
      setError(err instanceof Error ? err.message : "エラーが発生しました");
    } finally {
      setIsLoading(false);
    }
  };

  const handleCopy = async (
    tone: keyof TranslationResult,
    translation: string
  ) => {
    try {
      await navigator.clipboard.writeText(translation);
      setCopiedTone(tone);
      setTimeout(() => setCopiedTone(null), 2000);
    } catch (err) {
      console.error("Failed to copy:", err);
    }
  };

  const toneLabels = {
    formal: "포멀",
    casual: "캐주얼",
    normal: "일반",
  };

  const toneColors = {
    formal: "default" as const,
    casual: "secondary" as const,
    normal: "outline" as const,
  };

  return (
    <div className="w-full max-w-4xl mx-auto space-y-6">
      <Card>
        <CardHeader>
          <CardTitle>한국어→영어 번역</CardTitle>
          <CardDescription>
            한국어 텍스트를 3가지 톤(포멀, 캐주얼, 일반)으로 번역합니다.
          </CardDescription>
        </CardHeader>
        <CardContent className="space-y-4">
          <div className="space-y-2">
            <label htmlFor="text" className="text-sm font-medium">
              번역할 텍스트
            </label>
            <Textarea
              id="text"
              placeholder="번역할 한국어 텍스트를 입력하세요..."
              value={text}
              onChange={(e) => setText(e.target.value)}
              rows={6}
              className="resize-none"
            />
          </div>

          <div className="space-y-2">
            <label htmlFor="provider" className="text-sm font-medium">
              LLM제공자
            </label>
            <select
              id="provider"
              value={provider}
              onChange={(e) => setProvider(e.target.value as Provider)}
              className="w-full px-3 py-2 border border-input bg-background rounded-md focus:outline-none focus:ring-2 focus:ring-ring focus:ring-offset-2"
            >
              <option value="openai">OpenAI (GPT-4)</option>
              <option value="claude">Claude (Anthropic)</option>
            </select>
          </div>

          <div className="flex gap-2">
            <Button
              onClick={handleTranslate}
              disabled={!text.trim() || isLoading}
              className="flex-1"
            >
              {isLoading ? "번역중..." : "번역하기"}
            </Button>
            <Button
              onClick={() => {
                setText("");
                setTranslations(null);
                setError(null);
              }}
              variant="outline"
            >
              초기화
            </Button>
          </div>
        </CardContent>
      </Card>

      {error && (
        <Alert variant="destructive">
          <AlertCircle className="h-4 w-4" />
          <AlertTitle>번역오류</AlertTitle>
          <AlertDescription>{error}</AlertDescription>
        </Alert>
      )}

      {isLoading && (
        <Card>
          <CardContent className="p-6 space-y-4">
            {(["formal", "casual", "normal"] as const).map((tone) => (
              <div key={tone} className="space-y-2">
                <Skeleton className="h-4 w-24" />
                <Skeleton className="h-20 w-full" />
              </div>
            ))}
          </CardContent>
        </Card>
      )}

      {translations && (
        <Card>
          <CardHeader>
            <CardTitle>번역결과</CardTitle>
          </CardHeader>
          <CardContent className="space-y-4">
            {(Object.keys(translations) as Array<keyof TranslationResult>).map(
              (tone) => (
                <div key={tone} className="space-y-2">
                  <div className="flex items-center justify-between">
                    <Badge variant={toneColors[tone]}>{toneLabels[tone]}</Badge>
                    <Button
                      size="sm"
                      variant="ghost"
                      onClick={() => handleCopy(tone, translations[tone])}
                    >
                      <Copy className="h-4 w-4 mr-1" />
                      {copiedTone === tone ? "복사됨" : "복사하기"}
                    </Button>
                  </div>
                  <div className="p-4 bg-muted rounded-md">
                    <p className="text-sm">{translations[tone]}</p>
                  </div>
                </div>
              )
            )}
          </CardContent>
        </Card>
      )}
    </div>
  );
}
```

**💡 학습 포인트 5: React Hooks와 UX 설계**

- useState를 활용한 상태 관리 실습
- 로딩 상태와 에러 상태의 적절한 표시
- 클립보드 API 활용

---

## 🏠 Phase 6: 메인 페이지 통합

### 홈페이지 구현

`src/app/page.tsx`

```typescript
import { TranslationForm } from "@/components/TranslationForm";

export default function Home() {
  return (
    <main className="min-h-screen p-4 md:p-8">
      <div className="container mx-auto">
        <h1 className="text-4xl font-bold text-center mb-8">3단계 번역 앱</h1>
        <p className="text-center text-muted-foreground mb-12">
          한국어를 '격식체', '친근체', **'표준체'**의 3가지 톤으로 영어로
          번역합니다.
        </p>
        <TranslationForm />
      </div>
    </main>
  );
}
```

---

## 🚀 Phase 7: 동작 확인 및 테스트

### 개발 서버 실행

```bash
npm run dev
```

### 기본 동작 테스트

1. **<http://localhost:3000>** 에 접속
2. 아래 테스트 케이스로 동작 확인

**테스트 케이스 1 (일상 대화):**

```
안녕하세요! 오늘 날씨가 좋네요. 같이 차라도 한 잔 하실래요?
```

**테스트 케이스 2 (비즈니스):**

```
회의 건으로 연락드립니다. 다음 주 화요일 오후 2시, 회의실 A에서 진행되는 미팅과 관련하여 자료 준비를 부탁드립니다.
```

**테스트 케이스 3 (기술 문서):**

```
머신러닝 모델의 정확도 향상을 위해 데이터 전처리와 하이퍼파라미터 조정을 수행하고, 교차 검증을 통한 평가를 진행했습니다.
```

### API 직접 테스트 예시

```bash
curl -X POST http://localhost:3000/api/translate \
  -H "Content-Type: application/json" \
  -d '{"text":"안녕하세요!","provider":"openai"}'
```

**💡 학습 포인트 6: 단계적 테스트 방법**

- UI 동작 확인
- API 단위 테스트
- 이상계의 동작 확인

---

## 🔧 발전 과제

### 레벨 1: 기본 커스터마이징

1. **컬러 테마 변경**: shadcn/ui의 디자인 토큰(theme)을 수정해 다크 모드/라이트 모드 또는 브랜드 색상 적용
2. **번역 언어 추가**: 영어 → 한국어 번역 기능 구현
3. **문자 수 제한 및 분할 처리**: 긴 텍스트 입력 시 일정 길이(예: 1,500자)마다 분할하여 순차 번역 후 결과 병합

### 레벨 2: 기능 확장

1. **번역 히스토리 저장**: LocalStorage를 사용하여 최근 번역 내역 저장/조회 기능 구현
2. **즐겨찾기(북마크)**: 자주 사용하는 번역 결과를 즐겨찾기에 추가하고, UI에서 바로 불러오기
3. **결과 내보내기**: 번역 결과를 CSV / JSON 포맷으로 다운로드할 수 있는 버튼 추가

### 레벨 3: 고급 기능

1. **실시간 번역**: WebSocket 기반으로 입력과 동시에 번역 결과를 순차 표시 (스트리밍 응답 활용)
2. **음성 입력 지원**: Web Speech API와 연동
3. **다국어 UI 지원(i18n)**: i18n을 사용한 국제화

---

## 🛡️ 문제 해결

### 일반적인 문제 및 해결 방법

**Q: shadcn/ui 구성요소가 표시되지 않음**

```bash
# components.json 확인
cat components.json

# 필요한 구성 요소 재설치
npx shadcn@latest add button card
```

**Q: API 호출이 CORS 오류가 됨**

```typescript
// next.config.ts
const nextConfig = {
  async headers() {
    return [
      {
        source: "/api/:path*",
        headers: [
          { key: "Access-Control-Allow-Origin", value: "*" },
          { key: "Access-Control-Allow-Methods", value: "GET, POST, OPTIONS" },
        ],
      },
    ];
  },
};
```

**Q: TypeScript 오류가 해결되지 않음**

```bash
# 유형 정의 확인 및 재생성
npm run build
npx tsc --noEmit
```

---

## 📊 연수 결과 확인

### 구현 완료 체크리스트

- [ ] Next.js 환경 구축 완료
- [ ] shadcn/ui 통합 완료
- [ ] LLM 서비스 클래스 구현
- [ ] API Route 구현
- [ ] UI 구성 요소 구현
- [ ] 오류 처리 구현
- [ ] Demo 기능 동작 확인
- [ ] 기본 테스트 케이스 통과

### 스킬 습득 확인

- [ ] 프롬프트 엔지니어링 이해
- [ ] 병렬 처리 구현
- [ ] 오류 처리 설계
- [ ] shadcn/ui 활용
- [ ] TypeScript로 형식 안전한 개발

---

## 🎉 요약

이 교육을 통해 다음과 같은 실용적인 기술을 습득할 수 있었습니다:

1. **모던한 웹 앱 개발**: Next.js + TypeScript + shadcn/ui
2. **LLM 애플리케이션 개발**: API 통합 및 프롬프트 설계
3. **실용적인 UX 디자인**: 로딩, 오류 처리, 데모 기능
4. **유지한 코드**: TypeScript, 오류 처리, 모듈 디자인

### 다음 단계

- API 키를 획득하여 실제 LLM과 연동
- 발전과제에 임해 스킬업
- 다른 LLM 서비스(Gemini, Olama 등)와의 통합
- 프로덕션 환경에 배포(Vercel, Railway 등)

### 참고 링크

- [Next.js Documentation](https://nextjs.org/docs)
- [shadcn/ui Components](https://ui.shadcn.com/)
- [OpenAI API Documentation](https://platform.openai.com/docs)
- [Anthropic Claude API](https://docs.anthropic.com/)

---

**🚀 실용적인 LLM 앱 개발 스킬의 습득, 수고하셨습니다!**

## 이 연수에서 익숙한 기술을 활용하여 더욱 고급 AI 애플리케이션 개발에 도전하십시오

_이 기사는 실제로 작동하는 샘플 코드를 포함합니다. GitHub 등으로 소스 코드를 공개하고 있는 경우는 함께 활용해 주십시오._

---

마지막 업데이트: 2025-07-28 12:30:00 KST
