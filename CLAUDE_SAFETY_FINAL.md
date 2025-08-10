# 🛡️ Claude Code 안전 시스템 - 최종 구성

## 📋 개요

Claude Code 환경에서 위험 명령 실행으로 인한 데이터 손실을 방지하기 위한 두 가지 접근 방식:

1. **셸 함수 기반 자동 변환**(✅ 권장, 동작 검증 완료)
2. **훅(Hook) 기능 활용**(⚠ 현재는 일부 환경에서 동작하지 않을 수 있음)

## ✅ 구현 완료된 구성

### 1. 셸 함수 기반 rm → gomi 자동 변환

**파일 위치**: `claude_safety_unified.sh`

```bash
# 설치/설정
./claude_safety_unified.sh

# 적용
source ~/.zshrc
```

**동작 방식**:

- `rm -rf` → 명령이 실행되면 자동으로 `gomi` 명령으로 변환
- gomi는 파일/폴더를 즉시 삭제하지 않고 복원 가능한 형태로 휴지통 이동 처리
- Claude Code가 명령을 실행하더라도 안전하게 처리됨
  💡 gomi는 macOS/Linux에서 사용 가능한 CLI 휴지통 도구이며, 로컬 복구가 가능함

### 2. 훅(Hook) 설정 (참고용)

**디렉터리 구조**:

```
.claude/
├── settings.json          # 훅 설정 파일
└── hooks/
    └── bash-safety-check.py  # 위험 명령어 감지 스크립트
```

**settings.json**:

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "/path/to/.claude/hooks/bash-safety-check.py",
            "block_on_exit_codes": [2]
          }
        ]
      }
    ]
  }
}
```

💡 훅 방식은 Claude Code가 명령 실행 전 스크립트를 호출해 위험 명령 감지 및 차단 가능
하지만 현재 버전에서는 환경에 따라 작동하지 않는 경우가 많음 → 보조적인 옵션으로만 유지

## 🔧 권장 설정

1. **셸 함수 방식 사용**(필수)

   ```bash
   ./claude_safety_unified.sh
   source ~/.zshrc
   ```

💡 환경에 따라 ~/.bashrc 또는 ~/.zshrc에 추가 필요

2. **훅(Hook) 설정은 보조적으로 유지**
   - 향후 업데이트에서 정상 작동 가능성 있음
   - 현재는 동작 불확실

## 📝 유지보수 기록

### 삭제된 불필요/중복 파일

- `bash-validator.py`
- `bash-pre-execute.sh`
- `check-dangerous-command.sh`
- `hook-wrapper.sh`
- `simple-test.sh`
- `write-test.sh`

### 유지된 필수 파일

- `claude_safety_unified.sh` → 메인 설치/설정 스크립트
- `.claude/hooks/bash-safety-check.py` → 훅용 명령 검증 스크립트
- `.claude/settings.json` → 훅 설정 파일

## 🚀 사용 예시

```bash
# 위험한 명령 실행 시...
rm -rf important_directory

# 자동 변환: gomi 사용
🔄 rm -rf → gomi (삭제 대신 휴지통 이동, 복원 가능)

# 복원
gomi restore
```

---

최종업데이트: 2025-08-01 18:55:00 KST
