const express = require("express");
const { spawn } = require("child_process");
const path = require("path");
const fs = require("fs");

const app = express();
const PORT = process.env.PORT || 3000;

// 실행 중인 프로세스 관리
const runningProcesses = new Map();

// 정적 파일 제공
app.use(express.static(__dirname));

// JSON 파서
app.use(express.json());

// 헬스 체크 엔드포인트
app.get("/api/health", (req, res) => {
  res.json({ status: "ok", timestamp: new Date().toISOString() });
});

// 사용자 입력 전송 엔드포인트
app.post("/api/send-input", (req, res) => {
  const { processId, input } = req.body;

  const child = runningProcesses.get(processId);
  if (!child) {
    return res.status(404).json({ error: "Process not found" });
  }

  // 프로세스에 입력 전송
  child.stdin.write(input + "\n");
  res.json({ success: true });
});

// 설정 스크립트 실행 엔드포인트
app.post("/api/execute-setup", (req, res) => {
  const { script, type } = req.body;

  // 보안 체크: 허용된 스크립트만 실행
  const allowedScripts = [
    "setup_complete_environment.sh",
    "setup_cursor_environment.sh",
  ];

  if (!allowedScripts.includes(script)) {
    return res.status(400).json({ error: "Unauthorized script" });
  }

  // 스크립트의 경로 구축
  const scriptPath = path.join(__dirname, "..", script);

  // 스크립트 파일의 존재 확인
  if (!fs.existsSync(scriptPath)) {
    return res.status(404).json({ error: "Script not found" });
  }

  // 프로세스 ID 생성
  const processId = Date.now().toString();

  // 응답 헤더 설정 (스트리밍용)
  res.setHeader("Content-Type", "text/plain");
  res.setHeader("Cache-Control", "no-cache");
  res.setHeader("Connection", "keep-alive");

  // 스크립트 실행
  const child = spawn("bash", [scriptPath], {
    cwd: path.join(__dirname, ".."),
    stdio: ["pipe", "pipe", "pipe"],
  });

  // 프로세스 저장
  runningProcesses.set(processId, child);

  // 프로세스 ID 첫 번째로 전송
  res.write(
    JSON.stringify({
      type: "process_started",
      processId: processId,
    }) + "\n"
  );

  let stepIndex = 0;
  const steps = getStepsForType(type);

  // 표준 출력 처리
  child.stdout.on("data", (data) => {
    const output = data.toString();

    // 사용자 입력 감지
    if (
      output.includes("(y/N)") ||
      output.includes("(Y/n)") ||
      output.includes("계속하시겠습니까") ||
      output.includes("입력하세요")
    ) {
      res.write(
        JSON.stringify({
          type: "input_required",
          prompt: output.trim(),
          processId: processId,
        }) + "\n"
      );
    }

    // 진행 상태 확인 및 스텝 업데이트
    if (shouldAdvanceStep(output, stepIndex, steps)) {
      res.write(
        JSON.stringify({
          type: "step_complete",
          step: stepIndex,
        }) + "\n"
      );
      stepIndex++;

      if (stepIndex < steps.length) {
        res.write(
          JSON.stringify({
            type: "step_start",
            step: stepIndex,
            name: steps[stepIndex].name,
          }) + "\n"
        );
      }
    }

    // 출력을 클라이언트에 전송
    res.write(
      JSON.stringify({
        type: "output",
        message: output,
      }) + "\n"
    );
  });

  // 표준 오류 처리
  child.stderr.on("data", (data) => {
    const error = data.toString();
    res.write(
      JSON.stringify({
        type: "error",
        message: error,
      }) + "\n"
    );
  });

  // 프로세스 종료 시 처리
  child.on("close", (code) => {
    // 프로세스를 맵에서 제거
    runningProcesses.delete(processId);

    res.write(
      JSON.stringify({
        type: "complete",
        code: code,
        success: code === 0,
      }) + "\n"
    );
    res.end();
  });

  // 오류 처리
  child.on("error", (error) => {
    // 프로세스를 맵에서 제거
    runningProcesses.delete(processId);

    res.write(
      JSON.stringify({
        type: "error",
        message: `실행 오류: ${error.message}`,
      }) + "\n"
    );
    res.end();
  });

  // 첫 번째 스텝 시작
  if (steps.length > 0) {
    res.write(
      JSON.stringify({
        type: "step_start",
        step: 0,
        name: steps[0].name,
      }) + "\n"
    );
  }
});

// 설정 유형에 따른 스텝 가져오기
function getStepsForType(type) {
  const steps = {
    complete: [
      {
        name: "Cursor 기본 환경 구축",
        keywords: ["cursor", "indexing", "mcp"],
      },
      {
        name: "VSCode 확장 기능 설치",
        keywords: ["vscode", "extension", "install"],
      },
      { name: "Marp CLI 환경 구축", keywords: ["marp", "cli", "slide"] },
      {
        name: "Python・Jupyter 환경 구축",
        keywords: ["python", "jupyter", "venv"],
      },
      {
        name: "환경 변수 템플릿 만들기",
        keywords: ["env", "template", "config"],
      },
      { name: "Git hooks・보안 설정", keywords: ["git", "hook", "security"] },
      { name: "MCP 서버 그룹 설치", keywords: ["mcp", "server", "install"] },
    ],
    basic: [
      { name: "Indexing Docs 설정", keywords: ["indexing", "docs"] },
      { name: "MCP 시간 서버 구축", keywords: ["mcp", "time", "docker"] },
      { name: "Project Rules 적용", keywords: ["rules", "project"] },
    ],
  };

  return steps[type] || [];
}

// 스텝을 진행해야 하는지 여부 확인
function shouldAdvanceStep(output, currentStep, steps) {
  if (currentStep >= steps.length) return false;

  const step = steps[currentStep];
  const lowerOutput = output.toLowerCase();

  // 키워드 기반으로 스텝 완료 여부 확인
  return step.keywords.some(
    (keyword) =>
      lowerOutput.includes(keyword) &&
      (lowerOutput.includes("완료") ||
        lowerOutput.includes("success") ||
        lowerOutput.includes("✅"))
  );
}

// 서버 시작
app.listen(PORT, () => {
  console.log(`🚀 설정 서버가 시작되었습니다: http://localhost:${PORT}`);
  console.log(`📁 프로젝트 루트: ${path.join(__dirname, "..")}`);
});

// Graceful shutdown
process.on("SIGTERM", () => {
  console.log("🛑 서버를 종료합니다...");
  process.exit(0);
});

process.on("SIGINT", () => {
  console.log("🛑 서버를 종료합니다...");
  process.exit(0);
});
