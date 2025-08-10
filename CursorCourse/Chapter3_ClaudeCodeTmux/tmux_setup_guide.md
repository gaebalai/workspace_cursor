# Tmux 설정 가이드

## 🎯 Tmux란?

**Tmux(Terminal Multiplexer)**는 하나의 터미널에서 여러 세션을 관리할 수 있는 도구입니다.

### 왜 개발에서 Tmux가 중요한가?

1. **세션 지속화**: 작업을 중단 및 재개할 수 있습니다.
2. **멀티태스크**: 여러 작업 동시 진행
3. **환경 통일**: 팀 개발의 일관된 환경
4. **AI 협력 개발**: 여러 AI 도구를 효율적으로 전환

## 🛠️ 설치

### macOS

```bash
# Homebrew 로 설치
brew install tmux

# 버전 확인
tmux -V
```

### Ubuntu/Debian

```bash
# APT 로 설치
sudo apt update
sudo apt install tmux

# 버전 확인
tmux -V
```

### Windows (WSL)

```bash
# WSL 내에서 Ubuntu 지침을 따르십시오.
sudo apt install tmux
```

## ⚙️ 기본 설정

### ~/.tmux.conf 구성 파일

```bash
# 홈 디렉토리에 설정 파일 작성
touch ~/.tmux.conf
```

### 권장 설정 내용

```conf
# ~/.tmux.conf

# 접두사 키를 Ctrl+b에서 Ctrl+a로 변경(선택 사항)
# set -g prefix C-a
# unbind C-b
# bind C-a send-prefix

# 마우스 조작 활성화
set -g mouse on

# 256색 터미널 대응
set -g default-terminal "screen-256color"

# 창 분할의 키 바인딩
bind | split-window -h  # |로 수직 분할
bind - split-window -v  # -에서 수평 분할

# 창간 이동을 vi 라이크에
bind h select-pane -L   # 왼쪽 창
bind j select-pane -D   # 아래 창
bind k select-pane -U   # 위의 창
bind l select-pane -R   # 오른쪽 창

# 창 번호 1부터 시작
set -g base-index 1
set -g pane-base-index 1

# 상태 표시 줄 설정
set -g status-bg colour235
set -g status-fg colour136
set -g status-left '#[fg=colour166][#S] '
set -g status-right '#[fg=colour166]%Y-%m-%d %H:%M'

# 활성 창의 경계 색
set -g pane-active-border-style fg=colour166

# 히스토리를 10000행까지 저장
set -g history-limit 10000

# Escape 키 지연을 제거합니다.
set -sg escape-time 0
```

### 설정 반영

```bash
# 설정 파일 재로드
tmux source-file ~/.tmux.conf
```

## 🚀 개발 세션 구성

### AI 협력 개발 레이아웃 만들기

```bash
# 개발 전용 세션 만들기
tmux new-session -d -s dev-session

# 창 분할 (3 창 구성)
tmux split-window -h # 수직 분할
tmux select-pane -t 0 # 왼쪽 창 선택
tmux split-window -v # 수평 분할

# 각 창에 이름 설정
tmux select-pane -t 0 -T "Cursor/Editor"
tmux select-pane -t 1 -T "Claude Code"
tmux select-pane -t 2 -T "Dev Server"
```

### 이상적인 레이아웃

```
┌─────────────────────┬─────────────────────┐
│                     │                     │
│   Cursor/Editor     │   Claude Code       │
│   (요구 사항 정의 및 검토)   │   (구현)            │
│                     │                     │
├─────────────────────┴─────────────────────┤
│                                           │
│   Development Server                      │
│   (npm run dev / 로그 모니터링)                 │
│                                           │
└───────────────────────────────────────────┘
```

## 📋 기본 조작 목록

### 세션 관리

```bash
# 세션 생성
tmux new-session -s session-name

# 세션 목록
tmux list-sessions
tmux ls

# 세션에 연결
tmux attach-session -t session-name
tmux a -t session-name

# 세션 종료
tmux kill-session -t session-name

# 모든 세션 종료
tmux kill-server
```

### 창 작업(기본값: Ctrl+b 단축키)

```bash
# 창 분할
Ctrl+b % # 수직 분할
Ctrl+b " # 수평 분할
Ctrl+b | # 수직 분할(사용자 지정 설정)
Ctrl+b - # 수평 분할(사용자 지정 설정)

# 창 이동
Ctrl+b o # 다음 창
Ctrl+b ←/→/↑/↓ # 방향키로 이동
Ctrl+b h/j/k/l # vi 라이크 이동(사용자 정의 설정)

# 창 크기 조정
Ctrl+b Alt+←/→/↑/↓ # 크기 조정

# 창 삭제
Ctrl+b x # 현재 창 삭제
```

### 창 조작

```bash
# 새 창 만들기
Ctrl+b c

# 윈도우 전환
Ctrl+b n # 다음 창
Ctrl+b p # 이전 창
Ctrl+b 0-9 # 번호 지정

# 창 목록
Ctrl+b w

# 창 삭제
Ctrl+b &
```

## 🔧 개발 워크플로 연습

### 1. 개발 세션 시작

```bash
# 프로젝트 전용 세션 만들기
tmux new-session -d -s translation-dev

# 개발 레이아웃 구성
tmux split-window -h
tmux split-window -v

# 세션에 연결
tmux attach-session -t translation-dev
```

### 2. 각 창의 역할 설정

```bash
# 창 0: 커서 작업
tmux select-pane -t 0
cursor.

# 창 1: Claude Code 실행
tmux select-pane -t 1
# Claude Code에서 구현 작업

# 창 2: 개발 서버
tmux select-pane -t 2
npm run dev
```

### 3. 작업 흐름

1. **페인 0**: Cursor에서 요구사항 정의 및 검토
2. **페인 1**: Claude Code로 구현
3. **페인 2**: 개발 서버에서 실시간 확인
4. **전환**: `Ctrl+b o`로 효율적으로 이동

## 💡 실천 기술

### 세션 복구

```bash
# 세션이 만료되면 복구
tmux list-sessions # 세션 확인
tmux attach -t translation-dev # 재연결
```

### 로그 관리

```bash
# 창 내용을 파일에 저장
tmux capture-pane -t 2 -p > server.log

# 실시간 로그 모니터링
tail -f .next/trace
```

### 다중 프로젝트 관리

```bash
# 프로젝트별 세션 생성
tmux new-session -d -s project-a
tmux new-session -d -s project-b
tmux new-session -d -s project-c

# 세션 간의 빠른 전환
tmux switch-client -t project-a
```

## 🛡️ 문제 해결

### 일반적인 문제 및 해결 방법

#### 1. 세션을 찾을 수 없음

```bash
# 세션 목록 확인
tmux ls

# 세션이 없으면 재작성
tmux new-session -d -s dev-session
```

#### 2. 창이 반응하지 않음

```bash
# 창 상태 확인
tmux list-panes

# 강제로 창 삭제 및 재 작성
tmux kill-pane -t 1
tmux split-window -h
```

#### 3. 설정이 반영되지 않음

```bash
# 설정 파일 확인
cat ~/.tmux.conf

# 설정 재로드
tmux source-file ~/.tmux.conf

# Tmux 완전 재부팅
tmux kill-server
tmux new-session
```

#### 4. 마우스 조작을 할 수 없다

```bash
# 마우스 설정 확인
tmux show-options -g mouse

# 마우스 활성화
tmux set -g mouse on
```

## 📚 참고 자료

- [Tmux 공식 Wiki](https://github.com/tmux/tmux/wiki)
- [Tmux Cheat Sheet](https://tmuxcheatsheet.com/)
- [실용적인 Tmux 설정 예](https://github.com/gpakosz/.tmux)

---

**🚀 Tmux를 마스터하여 효율적인 개발 환경을 구축하세요！**

다음은 [Claude Code 기초](claude_code_basics.md) 로 가서 AI 구현 기술을 학습합니다.

---

최종업데이트: 2025-08-01 18:55:00 KST
