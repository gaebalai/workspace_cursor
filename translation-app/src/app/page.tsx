import { TranslationForm } from "@/components/TranslationForm";

export default function Home() {
  return (
    <main className="min-h-screen p-4 md:p-8">
      <div className="container mx-auto">
        <h1 className="text-4xl font-bold text-center mb-8">3단계 번역 앱</h1>
        <p className="text-center text-muted-foreground mb-12">
          한국어를 '격식체','부드러운체','보통체'의 3가지 톤으로 영어로
          번역합니다
        </p>
        <TranslationForm />
      </div>
    </main>
  );
}
