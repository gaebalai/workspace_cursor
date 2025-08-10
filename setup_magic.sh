#!/bin/bash

# 🎯 마법 설정 스크립트 - 웹 서버 시작 전용
# CursorRules에서 자동 시작 지원

echo "🎯 =================================================="
echo "✨ 마법의 Web 설정 도구를 시작합니다"
echo "🌐 브라우저에서 MCP 설정과 환경 구축을 진행합니다"
echo "🎯 =================================================="
echo ""

# 시작 메시지
echo "😊 안녕하세요! Web 설정 도구를 시작합니다"
echo "🌐 브라우저에서 MCP 설정을 쉽게 할 수 있습니다!"
echo ""

# 프로젝트 디렉토리 확인
if [ ! -f "start-setup-web.sh" ]; then
    echo "❌ 프로젝트 디렉토리를 찾을 수 없습니다"
    echo "📁 올바른 프로젝트 디렉토리에서 실행해주세요"
    echo "💡 힌트: GitHub에서 클론한 디렉토리에서 실행해주세요"
    exit 1
fi

echo "📍 현재 디렉토리: $(pwd)"
echo "🎯 Web 설정 도구를 시작합니다..."
echo ""

# OS 탐지
OS_TYPE=""
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS_TYPE="mac"
    echo "🍎 Mac 환경을 감지했습니다"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS_TYPE="linux"
    echo "🐧 Linux 환경을 감지했습니다"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]]; then
    OS_TYPE="windows"
    echo "🪟 Windows 환경을 감지했습니다"
else
    echo "⚠️  알 수 없는 OS 환경입니다. Mac으로 처리를 계속합니다"
    OS_TYPE="mac"
fi

echo ""

# Node.js 확인 및 설치
echo "🔍 Node.js 환경을 확인 중..."

if ! command -v node &> /dev/null; then
    echo "📦 Node.js가 설치되어 있지 않습니다"
    echo "🔧 자동 설치를 시작합니다"
    echo ""
    
    case $OS_TYPE in
        "mac")
            echo "🍺 Homebrew를 사용하여 Node.js를 설치합니다"
            if ! command -v brew &> /dev/null; then
                echo "📥 Homebrew를 설치 중..."
                echo "⏳ 잠시 시간이 걸릴 수 있습니다"
                if ! /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"; then
                    echo "❌ Homebrew 설치에 실패했습니다"
                    echo "💡 수동으로 Node.js를 설치해주세요: https://nodejs.org/"
                    exit 1
                fi
                
                # Homebrew 경로 추가
                if [[ -f "/opt/homebrew/bin/brew" ]]; then
                    eval "$(/opt/homebrew/bin/brew shellenv)"
                elif [[ -f "/usr/local/bin/brew" ]]; then
                    eval "$(/usr/local/bin/brew shellenv)"
                fi
                echo "✅ Homebrew 설치가 완료되었습니다"
            fi
            
            echo "🚀 Node.js 설치 중..."
            if ! brew install node; then
                echo "❌ Node.js 설치에 실패했습니다"
                echo "💡 수동으로 Node.js를 설치해주세요: https://nodejs.org/"
                exit 1
            fi
            ;;
            
        "linux")
            echo "🐧 Linux 패키지 관리자로 Node.js를 설치합니다"
            if command -v apt &> /dev/null; then
                echo "📦 Ubuntu/Debian 패키지를 사용합니다"
                if ! curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -; then
                    echo "❌ NodeSource 리포지토리 추가에 실패했습니다"
                    exit 1
                fi
                if ! sudo apt-get install -y nodejs; then
                    echo "❌ Node.js 설치에 실패했습니다"
                    exit 1
                fi
            elif command -v yum &> /dev/null; then
                echo "📦 CentOS/RHEL 패키지를 사용합니다"
                if ! curl -fsSL https://rpm.nodesource.com/setup_lts.x | sudo bash -; then
                    echo "❌ NodeSource 리포지토리 추가에 실패했습니다"
                    exit 1
                fi
                if ! sudo yum install -y nodejs npm; then
                    echo "❌ Node.js 설치에 실패했습니다"
                    exit 1
                fi
            else
                echo "❌ 패키지 관리자를 찾을 수 없습니다"
                echo "💡 수동으로 Node.js를 설치해주세요: https://nodejs.org/"
                echo "🔄 설치 후 이 스크립트를 다시 실행해주세요"
                exit 1
            fi
            ;;
            
        "windows")
            echo "🪟 Windows에서 설치 방법:"
            echo ""
            echo "📝 다음 단계에 따라 Node.js를 설치해주세요:"
            echo "   1️⃣ https://nodejs.org/ 에 접속"
            echo "   2️⃣ LTS 버전 다운로드"
            echo "   3️⃣ 다운로드한 파일 실행"
            echo "   4️⃣ PowerShell 다시 시작"
            echo "   5️⃣ 이 스크립트를 다시 실행"
            echo ""
            echo "🍫 Chocolatey가 있는 경우:"
            echo "   choco install nodejs"
            echo ""
            echo "❌ Node.js를 찾을 수 없습니다"
            echo "💡 Node.js를 설치 후 다시 실행해주세요"
            exit 1
            ;;
    esac
else
    NODE_VERSION=$(node --version)
    echo "✅ Node.js $NODE_VERSION 가 이미 설치되어 있습니다"
fi

# Node.js 재확인
if ! command -v node &> /dev/null; then
    echo "❌ Node.js 설치에 실패했습니다"
    echo "💡 수동으로 Node.js를 설치해주세요: https://nodejs.org/"
    echo "🔄 설치 후 이 스크립트를 다시 실행해주세요"
    exit 1
fi

# npm 확인
if ! command -v npm &> /dev/null; then
    echo "❌ npm을 찾을 수 없습니다"
    echo "🔄 Node.js를 다시 설치해주세요"
    exit 1
fi

NPM_VERSION=$(npm --version)
echo "✅ npm $NPM_VERSION 이 사용 가능합니다"
echo ""

# Web 설정 도구 시작
echo "🚀 =================================================="
echo "🌐 Web 설정 도구를 시작합니다..."
echo "🔗 URL: http://localhost:3000"
echo "🚀 =================================================="
echo ""
echo "💡 브라우저가 자동으로 열립니다..."
echo "💡 Web 인터페이스에서 다음을 설정할 수 있습니다:"
echo "   ✅ MCP 서버 설정"
echo "   ✅ Cursor 환경 구축"
echo "   ✅ VSCode 확장 기능 설치"
echo "   ✅ Python・Jupyter 환경"
echo "🛑 Ctrl+C를 눌러 종료합니다"
echo ""

# 완료 메시지
echo "🎊 =========================================="
echo "✨ Node.js 환경 준비가 완료되었습니다!"
echo "🌐 Web 설정 도구를 시작합니다"
echo ""
echo "📋 다음 단계:"
echo "1. 브라우저에서 Web 인터페이스에 접속"
echo "2. 「완전 환경 설정」 또는 「기본 설정」 선택"
echo "3. 리얼타임으로 진행 상황을 확인"
echo "4. 설정 완료 후 Cursor를 다시 시작"
echo "🎊 =========================================="
echo ""

# 브라우저 열기 (비동기)
sleep 2
case $OS_TYPE in
    "mac")
        open "http://localhost:3000" 2>/dev/null &
        ;;
    "linux")
        if command -v xdg-open &> /dev/null; then
            xdg-open "http://localhost:3000" 2>/dev/null &
        fi
        ;;
    "windows")
        if command -v start &> /dev/null; then
            start "http://localhost:3000" 2>/dev/null &
        fi
        ;;
esac

# Web 설정 도구 시작
echo "🚀 Web 설정 도구를 시작합니다..."
echo "🎯 브라우저에서 MCP 설정과 환경 구축을 진행해주세요"
echo ""

# start-setup-web.sh 실행
if bash start-setup-web.sh; then
    echo ""
    echo "👋 Web 설정 도구가 정상적으로 종료되었습니다"
else
    echo ""
    echo "⚠️  Web 설정 도구 시작에 실패했습니다"
    echo "💡 수동으로 시작해주세요:"
    echo "   bash start-setup-web.sh"
fi

# 종료 처리
echo ""
echo "👋 종료되었습니다!"
echo "🎯 Web 브라우저에서 설정을 계속 진행해주세요"
echo "🌟 좋은 개발 생활을 보내세요!"
echo "🤝 감사합니다" 