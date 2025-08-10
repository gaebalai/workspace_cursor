// 설정 단계 정의
const setupSteps = {
  complete: [
    { id: "basic", name: "기본 커서 설정", progress: 15 },
    { id: "vscode", name: "VSCode 확장 설치", progress: 30 },
    { id: "marp", name: "Marp CLI 환경 구축", progress: 45 },
    { id: "python", name: "Python/Jupyter 환경", progress: 60 },
    { id: "env", name: "환경 변수 템플릿 만들기", progress: 70 },
    { id: "git", name: "Git hooks 설정", progress: 80 },
    { id: "mcp", name: "MCP 서버 설정", progress: 95 },
    { id: "done", name: "완료! ", progress: 100 },
  ],
  basic: [
    { id: "indexing", name: "Indexing Docs 설정", progress: 25 },
    { id: "mcp-time", name: "MCP 시간 서버 구축", progress: 50 },
    { id: "rules", name: "Project Rules 적용", progress: 75 },
    { id: "done", name: "완료! ", progress: 100 },
  ],
};

// 설정 가이드 정의
const setupGuides = {
  mac: {
    title: "Mac 설정 단계",
    icon: "🍎",
    steps: [
      {
        title: "Homebrew 설치",
        description: "패키지 관리자 Homebrew를 설치합니다.",
        code: '/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"',
      },
      {
        title: "Docker 설치",
        description: "Docker Desktop for Mac을 설치합니다.",
        code: "brew install --cask docker",
      },
      {
        title: "Node.js 설치",
        description: "Node.js（LTS 버전）을 설치합니다.",
        code: "brew install node",
      },
      {
        title: "Python 설치",
        description: "Python 3.11 이상을 설치합니다.",
        code: "brew install python@3.11",
      },
      {
        title: "프로젝트 디렉토리로 이동",
        description: "프로젝트 폴더로 이동합니다.",
        code: "cd ~/Documents/WorkSpace/work_space",
      },
      {
        title: "완전한 환경 설정 실행",
        description: "모든 환경을 자동으로 구축합니다.",
        code: "bash setup_complete_environment.sh",
      },
    ],
  },
  windows: {
    title: "Windows 설정 단계",
    icon: "🪟",
    steps: [
      {
        title: "WSL2 설치",
        description: "Windows Subsystem for Linux 2를 설치합니다.",
        code: "wsl --install",
      },
      {
        title: "Docker Desktop for Windows 설치",
        description: "Docker Desktop for Windows를 설치합니다.",
        code: "winget install Docker.DockerDesktop",
      },
      {
        title: "Node.js 설치",
        description: "Node.js（LTS 버전）을 설치합니다.",
        code: "winget install OpenJS.NodeJS",
      },
      {
        title: "Python 설치",
        description: "Python 3.11 이상을 설치합니다.",
        code: "winget install Python.Python.3.11",
      },
      {
        title: "프로젝트 디렉토리로 이동",
        description: "WSL 내에서 프로젝트 폴더로 이동합니다.",
        code: "cd /mnt/c/Users/YourName/Documents/work_space",
      },
      {
        title: "완전한 환경 설정 실행",
        description: "모든 환경을 자동으로 구축합니다.",
        code: "bash setup_complete_environment.sh",
      },
    ],
  },
  linux: {
    title: "Linux 설정 단계",
    icon: "🐧",
    steps: [
      {
        title: "패키지 관리자 업데이트",
        description: "시스템의 패키지 목록을 업데이트합니다.",
        code: "sudo apt update && sudo apt upgrade -y",
      },
      {
        title: "Docker 설치",
        description: "Docker Engine을 설치합니다.",
        code: "curl -fsSL https://get.docker.com -o get-docker.sh && sudo sh get-docker.sh",
      },
      {
        title: "Node.js 설치",
        description: "Node.js（LTS 버전）을 설치합니다.",
        code: "curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash - && sudo apt-get install -y nodejs",
      },
      {
        title: "Python 설치",
        description: "Python 3.11 이상을 설치합니다.",
        code: "sudo apt install python3.11 python3.11-pip python3.11-venv -y",
      },
      {
        title: "프로젝트 디렉토리로 이동",
        description: "프로젝트 폴더로 이동합니다.",
        code: "cd ~/Documents/work_space",
      },
      {
        title: "완전한 환경 설정 실행",
        description: "모든 환경을 자동으로 구축합니다.",
        code: "bash setup_complete_environment.sh",
      },
    ],
  },
};

// DOM 요소 가져오기
const completeSetupBtn = document.getElementById("complete-setup-btn");
const basicSetupBtn = document.getElementById("basic-setup-btn");
const osButtons = document.querySelectorAll(".os-btn");
const setupGuideSection = document.getElementById("setup-guide");
const guideContent = document.getElementById("guide-content");
const terminalSection = document.getElementById("terminal-output");
const terminalContent = document.getElementById("terminal-content");
const progressSection = document.getElementById("setup-progress");
const progressFill = document.getElementById("progress-fill");
const progressText = document.getElementById("progress-text");
const progressSteps = document.getElementById("progress-steps");
const nextStepsSection = document.getElementById("next-steps");

// 설정 버튼 이벤트 리스너
completeSetupBtn.addEventListener("click", () => startSetup("complete"));
basicSetupBtn.addEventListener("click", () => startSetup("basic"));

// 설정 시작
function startSetup(type) {
  // 버튼 비활성화
  completeSetupBtn.disabled = true;
  basicSetupBtn.disabled = true;

  // 진행 섹션 표시
  progressSection.classList.remove("hidden");
  terminalSection.classList.remove("hidden");

  // 진행 섹션으로 스크롤
  progressSection.scrollIntoView({ behavior: "smooth", block: "start" });

  // 설정 단계 정의
  const steps =
    type === "complete"
      ? [
          { id: "basic", name: "Cursor 기본 환경 구축", progress: 10 },
          { id: "vscode", name: "VSCode 확장 설치", progress: 25 },
          { id: "marp", name: "Marp CLI 환경 구축", progress: 40 },
          { id: "python", name: "Python・Jupyter 환경 구축", progress: 55 },
          { id: "env", name: "환경 변수 템플릿 만들기", progress: 70 },
          { id: "git", name: "Git hooks・보안 설정", progress: 85 },
          { id: "mcp", name: "MCP 서버 그룹 설치", progress: 100 },
        ]
      : [
          { id: "indexing", name: "Indexing Docs 설정", progress: 30 },
          { id: "mcp-time", name: "MCP 시간 서버 구축", progress: 70 },
          { id: "rules", name: "Project Rules 적용", progress: 100 },
        ];

  // 단계 표시 생성
  let stepsHtml = '<div class="steps-container">';
  steps.forEach((step) => {
    stepsHtml += `
            <div class="step-item" id="step-${step.id}">
                <span class="step-icon">⏳</span>
                <span class="step-name">${step.name}</span>
            </div>
        `;
  });
  stepsHtml += "</div>";
  progressSteps.innerHTML = stepsHtml;

  // 실제 설정 실행
  executeSetup(type, steps);
}

// 실제 설정 실행
async function executeSetup(type, steps) {
  const scriptName =
    type === "complete"
      ? "setup_complete_environment.sh"
      : "setup_cursor_environment.sh";

  terminalContent.textContent = `🚀 ${scriptName} を実行中...\n\n`;

  let currentProcessId = null;

  try {
    // 서버가 실행 중인지 확인
    const serverCheck = await fetch("/api/health").catch(() => null);

    if (!serverCheck) {
      // 서버가 실행되지 않은 경우 처리
      terminalContent.textContent += "❌ 설정 서버가 실행되지 않았습니다.\n";
      terminalContent.textContent += "수동으로 설정을 실행하세요:\n\n";
      terminalContent.textContent += `bash ${scriptName}\n\n`;
      terminalContent.textContent +=
        "자세한 설정 단계는 아래의「수동 설정」을 참조하세요.\n";

      // 수동 설정 가이드 표시
      showManualSetupWarning();
      return;
    }

    // 스크립트 실행 요청
    const response = await fetch("/api/execute-setup", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        script: scriptName,
        type: type,
      }),
    });

    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }

    // 스트리밍 응답 처리
    const reader = response.body.getReader();
    const decoder = new TextDecoder();
    let currentStepIndex = 0;

    while (true) {
      const { done, value } = await reader.read();
      if (done) break;

      const chunk = decoder.decode(value);
      const lines = chunk.split("\n");

      for (const line of lines) {
        if (line.trim()) {
          try {
            const data = JSON.parse(line);

            // 프로세스 ID 저장
            if (data.type === "process_started") {
              currentProcessId = data.processId;
            }

            // 사용자 입력이 필요한 경우
            if (data.type === "input_required") {
              const userInput = await showInputDialog(data.prompt);
              if (userInput !== null && currentProcessId) {
                await sendUserInput(currentProcessId, userInput);
              }
            }

            handleSetupProgress(data, steps, currentStepIndex);

            if (data.type === "step_complete") {
              currentStepIndex++;
            }
          } catch (e) {
            // 일반 텍스트 출력으로 처리
            terminalContent.textContent += line + "\n";
            terminalSection.scrollTop = terminalSection.scrollHeight;
          }
        }
      }
    }

    // 설정 완료
    terminalContent.textContent += "\n🎉 설정이 완료되었습니다！\n";
    progressText.textContent = "완료! 환경 구축에 성공했습니다 🎉";

    // 다음 단계 표시
    nextStepsSection.classList.remove("hidden");
    nextStepsSection.scrollIntoView({ behavior: "smooth", block: "start" });
  } catch (error) {
    console.error("설정 오류:", error);
    terminalContent.textContent += `\n❌ 오류가 발생했습니다: ${error.message}\n`;
    terminalContent.textContent += "\n수동으로 설정을 실행하세요:\n";
    terminalContent.textContent += `bash ${scriptName}\n\n`;

    showManualSetupWarning();
  } finally {
    // 버튼 다시 활성화
    completeSetupBtn.disabled = false;
    basicSetupBtn.disabled = false;
  }
}

// 설정 진행 상태 처리
function handleSetupProgress(data, steps, currentStepIndex) {
  switch (data.type) {
    case "output":
      terminalContent.textContent += data.message;
      terminalSection.scrollTop = terminalSection.scrollHeight;
      break;

    case "step_start":
      if (currentStepIndex < steps.length) {
        const step = steps[currentStepIndex];
        const stepElement = document.getElementById(`step-${step.id}`);
        if (stepElement) {
          stepElement.querySelector(".step-icon").textContent = "🔄";
          stepElement.classList.add("active");
        }

        progressFill.style.width = `${step.progress}%`;
        progressText.textContent = `${step.name} (${step.progress}%)`;
      }
      break;

    case "step_complete":
      if (currentStepIndex < steps.length) {
        const step = steps[currentStepIndex];
        const stepElement = document.getElementById(`step-${step.id}`);
        if (stepElement) {
          stepElement.querySelector(".step-icon").textContent = "✅";
          stepElement.classList.remove("active");
          stepElement.classList.add("completed");
        }
      }
      break;
  }
}

// 수동 설정 경고 표시
function showManualSetupWarning() {
  const warningDiv = document.createElement("div");
  warningDiv.className = "warning-box";
  warningDiv.innerHTML = `
        <h4>⚠️ 수동 설정이 필요합니다</h4>
        <p>자동 설정 서버를 사용할 수 없습니다. 아래 단계에 따라 수동 설정을 실행하세요:</p>
        <ol>
            <li>터미널을 여세요</li>
            <li>프로젝트 디렉토리로 이동: <code>cd ~/Documents/WorkSpace/work_space</code></li>
            <li>설정 스크립트 실행: <code>bash setup_complete_environment.sh</code></li>
        </ol>
        <p>자세한 설정 단계는 아래의 '수동 설정'을 참조하세요.</p>
    `;

  progressSection.appendChild(warningDiv);
}

// 사용자 입력 대화 상자 표시
async function showInputDialog(prompt) {
  return new Promise((resolve) => {
    // 이미 존재하는 대화 상자 제거
    const existingDialog = document.getElementById("input-dialog");
    if (existingDialog) {
      existingDialog.remove();
    }

    // 대화 상자 HTML 생성
    const dialogHtml = `
            <div id="input-dialog" class="input-dialog-overlay">
                <div class="input-dialog">
                    <h3>입력이 필요합니다</h3>
                    <p class="input-prompt">${escapeHtml(prompt)}</p>
                    <div class="input-options">
                        <button onclick="window.resolveInput('y')" class="btn-yes">예 (Y)</button>
                        <button onclick="window.resolveInput('n')" class="btn-no">아니오 (N)</button>
                        <button onclick="window.resolveInput('')" class="btn-skip">건너뛰기 (Enter)</button>
                    </div>
                    <div class="input-custom">
                        <input type="text" id="custom-input" placeholder="사용자 입력" onkeypress="if(event.key==='Enter') window.resolveCustomInput()">
                        <button onclick="window.resolveCustomInput()">전송</button>
                    </div>
                </div>
            </div>
        `;

    document.body.insertAdjacentHTML("beforeend", dialogHtml);

    // 포커스 설정
    document.getElementById("custom-input").focus();

    // 전역 함수로 정의 (일시적)
    window.resolveInput = (value) => {
      document.getElementById("input-dialog").remove();
      delete window.resolveInput;
      delete window.resolveCustomInput;
      resolve(value);
    };

    window.resolveCustomInput = () => {
      const value = document.getElementById("custom-input").value;
      window.resolveInput(value);
    };
  });
}

// 서버에 입력 전송
async function sendUserInput(processId, input) {
  try {
    const response = await fetch("/api/send-input", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({ processId, input }),
    });

    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }
  } catch (error) {
    console.error("입력 전송 오류:", error);
    terminalContent.textContent += `\n❌ 입력 전송 오류: ${error.message}\n`;
  }
}

// HTML 이스케이프 함수
function escapeHtml(text) {
  const div = document.createElement("div");
  div.textContent = text;
  return div.innerHTML;
}

// OS 선택 버튼 이벤트 리스너
document.querySelectorAll(".os-btn").forEach((btn) => {
  btn.addEventListener("click", (e) => {
    const os = e.currentTarget.dataset.os;

    // 모든 버튼에서 active 클래스 제거
    document
      .querySelectorAll(".os-btn")
      .forEach((b) => b.classList.remove("active"));

    // 클릭된 버튼에 active 클래스 추가
    e.currentTarget.classList.add("active");

    // 설정 가이드 표시
    showSetupGuide(os);
  });
});

// 설정 가이드 표시
function showSetupGuide(os) {
  const guide = setupGuides[os];

  let html = `
        <div class="guide-header">
            <span class="guide-icon">${guide.icon}</span>
            <h4>${guide.title}</h4>
        </div>
        <div class="guide-steps">
    `;

  guide.steps.forEach((step, index) => {
    html += `
            <div class="guide-step">
                <div class="step-number">${index + 1}</div>
                <div class="step-content">
                    <h5>${step.title}</h5>
                    <p>${step.description}</p>
                    <div class="code-block">
                        <code>${step.code}</code>
                        <button class="copy-btn" onclick="copyToClipboard('${step.code.replace(
                          /'/g,
                          "\\'"
                        )}')">
                            📋 복사
                        </button>
                    </div>
                </div>
            </div>
        `;
  });

  html += "</div>";

  guideContent.innerHTML = html;
  setupGuideSection.classList.remove("hidden");
  setupGuideSection.scrollIntoView({ behavior: "smooth", block: "start" });
}

// 클립보드에 복사
function copyToClipboard(text) {
  navigator.clipboard
    .writeText(text)
    .then(() => {
      // 성공 시 처리 (필요한 경우)
      console.log("명령을 클립보드에 복사했습니다");
    })
    .catch((err) => {
      console.error("클립보드에 복사에 실패했습니다:", err);
    });
}

// 페이지 로드 시 애니메이션
window.addEventListener("load", () => {
  document.body.style.opacity = "0";
  document.body.style.transition = "opacity 0.5s ease-in-out";

  setTimeout(() => {
    document.body.style.opacity = "1";
  }, 100);
});
