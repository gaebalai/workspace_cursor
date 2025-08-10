# 🛡️ Claude Code 안전 시스템

Claude Code가 실수로 `rm -rf`명령을 실행하더라도, 자동으로 `gomi`(복원 가능한 삭제) 명령으로 변환해
중요한 파일이 완전히 삭제되는 것을 방지하는 간단하고 확실한 안전 시스템입니다.

## 🚀 빠른 시작(Quick Start)

```bash
# 1. 설치/설정 (최초 1회만 실행)
./claude_safety_unified.sh

# 2. 적용
source ~/.zshrc

# 완료!
```

## 🎯 동작 방식

- `rm -rf anything` → 자동 변환 `gomi anything`
- 삭제된 파일은 휴지통(gomi)에서 복원 가능
- 단순한 `rm` 파일명 명령은 기존처럼 정상 실행

## 🗑️ gomi(휴지통) 사용법

```bash
gomi list     # 삭제된 파일 목록 확인
gomi restore  # 삭제 파일 복원
gomi empty    # 휴지통 비우기
```

💡 gomi는 macOS/Linux용 CLI 휴지통 관리 도구입니다.
macOS: brew install gomi
Linux: go install github.com/b4b4r07/gomi@latest

## 📝 동작 원리

셋업 스크립트 실행 시, `.zshrc`에 다음과 같은 셸 함수가 추가됩니다:

```bash
rm() {
    if [[ "$*" =~ -rf|-fr ]]; then
        echo "🔄 rm -rf → gomi (복원 가능한 삭제)"
        command gomi "$@"
    else
        command /bin/rm "$@"
    fi
}
```

## ⚠️ 주의 사항

- Claude Code의 자체 훅(Hook) 기능은 현재 대부분의 환경에서 동작하지 않으므로, 안전 처리를 위해 셸 함수 방식을 사용합니다.
- `gomi`는 `brew install gomi`로 설치해야 합니다.
- 원래의 `rm`명령을 그대로 사용하려면 `/bin/rm` 절대 경로로 실행하세요

---

최종업데이트: 2025-08-01 18:55:00 KST
