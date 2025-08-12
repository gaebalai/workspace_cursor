import { TRANSLATION_PROMPTS, formatPrompt } from "@/lib/prompts";

describe("Translation Prompts", () => {
  describe("TRANSLATION_PROMPTS", () => {
    it("should have formal, casual, and normal prompts", () => {
      expect(TRANSLATION_PROMPTS).toHaveProperty("formal");
      expect(TRANSLATION_PROMPTS).toHaveProperty("casual");
      expect(TRANSLATION_PROMPTS).toHaveProperty("normal");
    });

    it("should have prompts containing placeholder for text", () => {
      expect(TRANSLATION_PROMPTS.formal).toContain("{text}");
      expect(TRANSLATION_PROMPTS.casual).toContain("{text}");
      expect(TRANSLATION_PROMPTS.normal).toContain("{text}");
    });

    it("should have formal prompt with appropriate keywords", () => {
      const formalPrompt = TRANSLATION_PROMPTS.formal;
      expect(formalPrompt).toContain("전문 번역가");
      expect(formalPrompt).toContain("비즈니스 문서");
      expect(formalPrompt).toContain("학술논문");
      expect(formalPrompt).toContain("격식높음");
    });

    it("should have casual prompt with appropriate keywords", () => {
      const casualPrompt = TRANSLATION_PROMPTS.casual;
      expect(casualPrompt).toContain("친숙한");
      expect(casualPrompt).toContain("친구");
      expect(casualPrompt).toContain("친근한");
      expect(casualPrompt).toContain("친절한");
    });

    it("should have normal prompt with appropriate keywords", () => {
      const normalPrompt = TRANSLATION_PROMPTS.normal;
      expect(normalPrompt).toContain("자연스럽고 표준적");
      expect(normalPrompt).toContain("포메라일");
      expect(normalPrompt).toContain("카주얼");
      expect(normalPrompt).toContain("일반");
    });
  });

  describe("formatPrompt", () => {
    it("should replace {text} placeholder with provided text", () => {
      const template = "한국어: {text}\n영어:";
      const text = "안녕하세요";
      const result = formatPrompt(template, text);
      expect(result).toBe("한국어: 안녕하세요\n영어:");
    });

    it("should handle multiple {text} placeholders", () => {
      const template = "First: {text}, Second: {text}";
      const text = "test";
      const result = formatPrompt(template, text);
      expect(result).toBe("First: test, Second: test");
    });

    it("should handle empty text", () => {
      const template = "한국어: {text}";
      const result = formatPrompt(template, "");
      expect(result).toBe("한국어: ");
    });

    it("should handle text with special characters", () => {
      const template = "한국어: {text}";
      const text = "특수문자!@#$%^&*()";
      const result = formatPrompt(template, text);
      expect(result).toBe("한국어: 특수문자!@#$%^&*()");
    });

    it("should work with actual translation prompts", () => {
      const text = "테스트 메시지";
      const formalResult = formatPrompt(TRANSLATION_PROMPTS.formal, text);
      const casualResult = formatPrompt(TRANSLATION_PROMPTS.casual, text);
      const normalResult = formatPrompt(TRANSLATION_PROMPTS.normal, text);

      expect(formalResult).toContain("테스트 메시지");
      expect(casualResult).toContain("테스트 메시지");
      expect(normalResult).toContain("테스트 메시지");

      expect(formalResult).not.toContain("{text}");
      expect(casualResult).not.toContain("{text}");
      expect(normalResult).not.toContain("{text}");
    });
  });
});
