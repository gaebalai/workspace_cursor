import React from "react";
import { render, screen, fireEvent, waitFor } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { TranslationForm } from "@/components/TranslationForm";

// Mock the fetch API
global.fetch = jest.fn();

describe("TranslationForm", () => {
  beforeEach(() => {
    jest.clearAllMocks();
  });

  it("should render the form with all elements", () => {
    render(<TranslationForm />);

    expect(
      screen.getByPlaceholderText("번역할 한국어 텍스트를 입력하세요....")
    ).toBeInTheDocument();
    expect(
      screen.getByRole("button", { name: "번역하기" })
    ).toBeInTheDocument();
    expect(screen.getByRole("combobox")).toBeInTheDocument();
  });

  it("should have default provider selected as OpenAI", () => {
    render(<TranslationForm />);

    const providerSelect = screen.getByRole("combobox") as HTMLSelectElement;
    expect(providerSelect.value).toBe("openai");
  });

  it("should allow switching between providers", async () => {
    const user = userEvent.setup();
    render(<TranslationForm />);

    const providerSelect = screen.getByRole("combobox");
    await user.selectOptions(providerSelect, "claude");

    expect((providerSelect as HTMLSelectElement).value).toBe("claude");
  });

  it("should disable translate button when input is empty", () => {
    render(<TranslationForm />);

    const translateButton = screen.getByRole("button", { name: "번역하기" });
    expect(translateButton).toBeDisabled();
  });

  it("should enable translate button when input has text", async () => {
    const user = userEvent.setup();
    render(<TranslationForm />);

    const input = screen.getByPlaceholderText(
      "번역할 한국어 텍스트를 입력하세요...."
    );
    const translateButton = screen.getByRole("button", { name: "번역하기" });

    await user.type(input, "안녕하세요");

    expect(translateButton).not.toBeDisabled();
  });

  it("should clear input when clear button is clicked", async () => {
    const user = userEvent.setup();
    render(<TranslationForm />);

    const input = screen.getByPlaceholderText(
      "번역할 한국어 텍스트를 입력하세요...."
    ) as HTMLTextAreaElement;
    await user.type(input, "안녕하세요");

    expect(input.value).toBe("안녕하세요");

    const clearButton = screen.getByRole("button", { name: "초기화" });
    await user.click(clearButton);

    expect(input.value).toBe("");
  });

  it("should show loading state while translating", async () => {
    const user = userEvent.setup();
    (global.fetch as jest.Mock).mockImplementationOnce(
      () =>
        new Promise((resolve) =>
          setTimeout(
            () =>
              resolve({
                ok: true,
                json: async () => ({
                  success: true,
                  translations: {
                    formal: "Good day",
                    casual: "Hey",
                    normal: "Hello",
                  },
                }),
              }),
            100
          )
        )
    );

    render(<TranslationForm />);

    const input = screen.getByPlaceholderText(
      "번역할 한국어 텍스트를 입력하세요...."
    );
    const translateButton = screen.getByRole("button", { name: "번역하기" });

    await user.type(input, "안녕하세요");
    await user.click(translateButton);

    expect(screen.getByText("번역 중...")).toBeInTheDocument();
    expect(translateButton).toBeDisabled();

    await waitFor(() => {
      expect(screen.queryByText("번역 중...")).not.toBeInTheDocument();
    });
  });

  it("should display translation results after successful translation", async () => {
    const user = userEvent.setup();
    const mockTranslations = {
      formal: "Good day",
      casual: "Hey there",
      normal: "Hello",
    };

    (global.fetch as jest.Mock).mockResolvedValueOnce({
      ok: true,
      json: async () => ({
        success: true,
        translations: mockTranslations,
      }),
    });

    render(<TranslationForm />);

    const input = screen.getByPlaceholderText(
      "번역할 한국어 텍스트를 입력하세요...."
    );
    const translateButton = screen.getByRole("button", { name: "번역하기" });

    await user.type(input, "안녕하세요");
    await user.click(translateButton);

    await waitFor(() => {
      expect(screen.getByText("포메라일")).toBeInTheDocument();
      expect(screen.getByText("Good day")).toBeInTheDocument();
      expect(screen.getByText("카주얼")).toBeInTheDocument();
      expect(screen.getByText("Hey there")).toBeInTheDocument();
      expect(screen.getByText("일반")).toBeInTheDocument();
      expect(screen.getByText("Hello")).toBeInTheDocument();
    });
  });

  it("should show copy buttons for each translation", async () => {
    const user = userEvent.setup();
    const mockTranslations = {
      formal: "Good day",
      casual: "Hey there",
      normal: "Hello",
    };

    (global.fetch as jest.Mock).mockResolvedValueOnce({
      ok: true,
      json: async () => ({
        success: true,
        translations: mockTranslations,
      }),
    });

    render(<TranslationForm />);

    const input = screen.getByPlaceholderText(
      "번역할 한국어 텍스트를 입력하세요...."
    );
    await user.type(input, "안녕하세요");
    await user.click(screen.getByRole("button", { name: "번역하기" }));

    await waitFor(() => {
      const copyButtons = screen.getAllByRole("button", { name: /복사/ });
      expect(copyButtons).toHaveLength(3);
    });
  });

  it("should handle API errors gracefully", async () => {
    const user = userEvent.setup();

    (global.fetch as jest.Mock).mockResolvedValueOnce({
      ok: false,
      json: async () => ({
        success: false,
        error: "Translation failed",
        details: "API rate limit exceeded",
      }),
    });

    render(<TranslationForm />);

    const input = screen.getByPlaceholderText(
      "번역할 한국어 텍스트를 입력하세요...."
    );
    const translateButton = screen.getByRole("button", { name: "번역하기" });

    await user.type(input, "안녕하세요");
    await user.click(translateButton);

    await waitFor(() => {
      expect(screen.getByText(/번역 오류/)).toBeInTheDocument();
      expect(screen.getByText(/API rate limit exceeded/)).toBeInTheDocument();
    });
  });

  it("should handle network errors", async () => {
    const user = userEvent.setup();

    (global.fetch as jest.Mock).mockRejectedValueOnce(
      new Error("Network error")
    );

    render(<TranslationForm />);

    const input = screen.getByPlaceholderText(
      "번역할 한국어 텍스트를 입력하세요...."
    );
    const translateButton = screen.getByRole("button", { name: "번역하기" });

    await user.type(input, "안녕하세요");
    await user.click(translateButton);

    await waitFor(() => {
      expect(screen.getByText(/Network error/)).toBeInTheDocument();
    });
  });

  it("should make API call with correct parameters", async () => {
    const user = userEvent.setup();

    (global.fetch as jest.Mock).mockResolvedValueOnce({
      ok: true,
      json: async () => ({
        success: true,
        translations: {
          formal: "Good day",
          casual: "Hey",
          normal: "Hello",
        },
      }),
    });

    render(<TranslationForm />);

    const input = screen.getByPlaceholderText(
      "번역할 한국어 텍스트를 입력하세요...."
    );
    const providerSelect = screen.getByRole("combobox");

    await user.selectOptions(providerSelect, "claude");
    await user.type(input, "테스트 텍스트");
    await user.click(screen.getByRole("button", { name: "번역하기" }));

    expect(global.fetch).toHaveBeenCalledWith("/api/translate", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        text: "테스트 텍스트",
        provider: "claude",
      }),
    });
  });
});
