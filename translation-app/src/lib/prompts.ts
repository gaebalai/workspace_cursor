export const TRANSLATION_PROMPTS = {
  formal: `창의적인 번역자 역할을 해주세요. 다음 한국어를 격식체로 번역해주세요.
다음 한국어 텍스트를 격식체로 번역해주세요.

한국어: {text}

영어:`,

  casual: `창의적인 번역자 역할을 해주세요. 다음 한국어를 부드러운체로 번역해주세요.
다음 한국어 텍스트를 부드러운체로 번역해주세요.

한국어: {text}

영어:`,

  normal: `창의적인 번역자 역할을 해주세요. 다음 한국어를 보통체로 번역해주세요.
다음 한국어 텍스트를 보통체로 번역해주세요.

한국어: {text}

영어:`,
};

export const formatPrompt = (template: string, text: string): string => {
  return template.replace(/{text}/g, text);
};
