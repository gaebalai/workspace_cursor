---
marp: true
size: 16:9
paginate: true
backgroundColor: "var(--color-bg)"
theme: default

style: |
  @import url("https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;700&display=swap");
  :root {
    --color-bg:      #ffffff;
    --color-text:    #202020;
    --color-accent:  #E60033;
    --color-border:  #000000;
    --border-h: 40px;
    --pad-v: 8%;
    --pad-h: 10%;
    --fs-title: 42pt;
    --fs-h2:    30pt;
    --fs-body:  20pt;
    --fs-note:  14pt;
  }

  section {
    font-family: "Noto Sans KR", sans-serif;
    color: var(--color-text);
    background: var(--color-bg);
    padding: var(--pad-v) var(--pad-h);
  }

  .wide-frame { position: relative; }
  .wide-frame::before,
  .wide-frame::after  {
    content: "";
    position: absolute;
    left: 0; right: 0;
    height: var(--border-h);
    background: var(--color-border);
  }
  .wide-frame::before { top: 0; }
  .wide-frame::after  { bottom: 0; }

  h1, h2 { font-weight: 700; }
  h1 { font-size: var(--fs-title); }
  h2 { font-size: var(--fs-h2); }
  p, ul, ol { font-size: var(--fs-body); }

  .accent-line {
    display: inline-block;
    padding-bottom: 4px;
    border-bottom: 6px solid var(--color-accent);
  }

  .logo {
    position: absolute;
    top: 60px;
    right: 60px;
    width: 120px;
  }

  /* 테이블 스타일 강화 */
  table {
    width: 100%;
    border-collapse: collapse;
    margin: 15px 0;
    font-size: 18pt;
    box-shadow: 0 2px 12px rgba(0,0,0,0.15);
    border-radius: 8px;
    overflow: hidden;
  }

  th, td {
    border: 1px solid #ddd;
    padding: 10px 12px;
    text-align: center;
  }

  th {
    background: linear-gradient(135deg, var(--color-accent), #ff4757);
    color: white;
    font-weight: bold;
    font-size: 18pt;
  }

  td {
    font-size: 16pt;
  }

  tr:nth-child(even) {
    background-color: #f8f9fa;
  }

  tr:hover {
    background-color: #e3f2fd;
    transform: scale(1.01);
    transition: all 0.2s ease;
  }

  /* 그래프 스타일 */
  .chart-container {
    display: flex;
    justify-content: center;
    align-items: center;
    margin: 20px 0;
  }

  .bar-chart {
    display: flex;
    align-items: end;
    height: 200px;
    gap: 20px;
  }

  .bar {
    display: flex;
    flex-direction: column;
    align-items: center;
    min-width: 80px;
  }

  .bar-fill {
    background: linear-gradient(to top, var(--color-accent), #ff6b9d);
    border-radius: 6px 6px 0 0;
    width: 70px;
    display: flex;
    align-items: end;
    justify-content: center;
    color: white;
    font-weight: bold;
    font-size: 12pt;
    padding: 6px 0;
    box-shadow: 0 2px 8px rgba(0,0,0,0.2);
    transition: transform 0.3s ease;
  }

  .bar-fill:hover {
    transform: translateY(-5px);
  }

  .bar-label {
    margin-top: 8px;
    font-size: 14pt;
    font-weight: bold;
    text-align: center;
    color: var(--color-text);
  }
---

<!-- _class: lead wide-frame -->

# <span class="accent-line">멀티에이전트연구</span>

## AI 개발의 새로운 패러다임

**Anthropic 기법에 대해 알아보기**
_2025년1월18일_

<img src="./images/logo.png" class="logo" alt="로고">

---

<!-- _class: wide-frame -->

## <span class="accent-line">Agenda</span>

1. **멀티 에이전트란?**
2. **놀라운 성능 향상**
3. **시스템 설계 원칙**
4. **프롬프트 전략**
5. **평가 및 테스트 기법**

---

<!-- _class: wide-frame -->

## <span class="accent-line">왜 지금 필요합니까?</span>

### 🔍 연구 작업의 본질적인 과제

- **예측 불가능**: 고정 패스 대응 불가
- **동적 탐색**: 발견 기반 조정 필수
- **정보 폭발**: 단일 Agent 한계
- **복잡성 증대**: 기존 방법의 파탄
- **효율요구**: 시간 단축 필요

### 🚀 AI 에이전트의 특성

- **자율적 판단**: 다턴 의사결정
- **병렬 처리**: 다중 관점 동시 탐색

---

<!-- _class: wide-frame -->

## <span class="accent-line">성능 향상 데이터</span>

### 📊 Anthropic 검증 결과

| 평가 지표        | 단일Agent   | 멀티Agent  | 개선율     |
| ---------------- | ----------- | ---------- | ---------- |
| **작업 성공률**  | 100% (기준) | **190.2%** | **+90.2%** |
| **처리 속도**    | 100% (기준) | **110%**   | **+10%**   |
| **정보 수집량**  | 100% (기준) | **500%**   | **+400%**  |
| **Token 사용량** | 1× (기준)   | **15×**    | **+1400%** |

<div class="chart-container">
  <div class="bar-chart">
    <div class="bar">
      <div class="bar-fill" style="height: 60px;">100%</div>
      <div class="bar-label">단일Agent<br/>성공률</div>
    </div>
    <div class="bar">
      <div class="bar-fill" style="height: 114px;">190%</div>
      <div class="bar-label">멀티Agent<br/>성공률</div>
    </div>
    <div class="bar">
      <div class="bar-fill" style="height: 180px;">500%</div>
      <div class="bar-label">정보 수집량<br/>향상</div>
    </div>
  </div>
</div>

### 💡 성공 조건

- **병렬 조사**에서 진가 발휘
- **고가치 Task**로 비용 정당화
- **대용량 정보**에서 필수

---

<!-- _class: wide-frame -->

## <span class="accent-line">설계의 핵심</span>

### 🏗️ Orchestrator-Worker패턴

<div style="text-align: center; margin: 30px 0;">
  <div style="background: linear-gradient(135deg, #E60033, #ff6b9d); color: white; padding: 15px 25px; border-radius: 10px; margin: 10px auto; width: 300px; font-weight: bold;">
    📋 Lead Agent (총괄 및 전략)
  </div>
  <div style="font-size: 20pt; margin: 8px;">↓ 작업 분해 및 권한 위임</div>
  <div style="display: flex; justify-content: center; gap: 15px; margin: 20px 0;">
    <div style="background: linear-gradient(135deg, #4CAF50, #81C784); color: white; padding: 12px 18px; border-radius: 8px; font-weight: bold;">🔍 Sub Agent A</div>
    <div style="background: linear-gradient(135deg, #2196F3, #64B5F6); color: white; padding: 12px 18px; border-radius: 8px; font-weight: bold;">🔍 Sub Agent B</div>
    <div style="background: linear-gradient(135deg, #FF9800, #FFB74D); color: white; padding: 12px 18px; border-radius: 8px; font-weight: bold;">🔍 Sub Agent C</div>
  </div>
  <div style="font-size: 20pt; margin: 8px;">↓ 결과 통합</div>
  <div style="background: linear-gradient(135deg, #9C27B0, #BA68C8); color: white; padding: 15px 25px; border-radius: 10px; margin: 10px auto; width: 280px; font-weight: bold;">
    📝 Citation Agent (출처 표기)
  </div>
  <div style="font-size: 20pt; margin: 8px;">↓</div>
  <div style="background: linear-gradient(135deg, #607D8B, #90A4AE); color: white; padding: 15px 25px; border-radius: 10px; margin: 10px auto; width: 200px; font-weight: bold;">
    ✅ 최종 답변
  </div>
</div>

### ⚡ 병렬 처리에 의한 고속화

- **Sub Agent**: 3-5개 동시 실행
- **Tool호출**: 각 에이전트별 3개 이상 병렬 실행
- **시간 단축**: **최대 90% 절감**

---

<!-- _class: wide-frame -->

## <span class="accent-line">Agent수 설계 지침</span>

| 복잡도 레벨   | Agent수   | Tool호출 횟수 | 처리 시간   | 사용 예시      |
| ------------- | --------- | ------------- | ----------- | -------------- |
| **🔍 간단**   | **1개**   | **3-10회**    | **5-15분**  | 기본 사실 확인 |
| **⚖️ 중간**   | **2-4개** | **10-15회**   | **15-30분** | 비교 분석      |
| **🌐 복잡**   | **10+개** | **20+회**     | **30-60분** | 시장 조사      |
| **🚀 초복잡** | **15+개** | **50+회**     | **1-2시간** | 전략 수립      |

### 💡 스케일 원칙

- **과소 투자 방지**: 복잡한 Task에서의 부실 대응 회피
- **과도 투자 방지**: 단순 Task에서의 리소스 낭비 방지
- **적응형 배분**: 복잡도에 따라 동적으로 조정

---

<!-- _class: wide-frame -->

## <span class="accent-line">Prompt전략의 핵심</span>

### 🎯 성공의 5원칙

| 원칙                 | 내용                   | 효과               |
| -------------------- | ---------------------- | ------------------ |
| **🔍 사고 이해**     | 시뮬레이션 관찰        | 에이전트 동작 파악 |
| **📋 위임 기술**     | Task을 구체적으로 기술 | 중복 작업 방지     |
| **🔧 Tool설계**      | 적절한 Tool 선택       | **효율 40% 향상**  |
| **🌐 광범위 → 집중** | 단계적 정보 수집       | 정확도 향상        |
| **⚡ 병렬 처리**     | 동시 실행 극대화       | **시간 90% 단축**  |

### 📝 실전 템플릿

```
[전략]툴 확인 → 복잡도 평가 → 에이전트 수 결정
[지시]목표 → 형식 → 툴 → 경계
[평가]결과 검증 → 개선점 도출 → 다음 실행에 반영
```

---

<!-- _class: wide-frame -->

## <span class="accent-line">평가 전략</span>

### 📊 3단계 접근 방식

| Phase    | 규모      | 방법       | 목적                  |
| -------- | --------- | ---------- | --------------------- |
| **초기** | **20건**  | 수동 관찰  | 큰 효과를 빠르게 탐지 |
| **중기** | **100건** | LLM 판정기 | 대규모 자동 평가      |
| **정밀** | **지속**  | 사람 평가  | 엣지 케이스 발견      |

### 🎯 LLM 판정기 5축 평가

- **사실성** / **인용 정확도** / **완전성**
- **정보원 품질** / **효율성**
- **0.0-1.0Score** + **Pass/Fail**

---

<!-- _class: wide-frame -->

## <span class="accent-line">운영 환경 과제</span>

### ⚠️ 주요 기술 과제

| 과제             | 영향          | 대응책                 |
| ---------------- | ------------- | ---------------------- |
| **상태 관리**    | Error 누적    | Checkpoint+적응형 처리 |
| **Debug어려움**  | 비결정적 실행 | 전체Trace+모니터링     |
| **Deploy복잡성** | 실행 중단     | Rainbow Deploy         |

### 🛡️ 필수 구현 기능

- **내결함성**: 재시작 가능한 설계
- **관측성**: 실시간 모니터링
- **단계적Deploy**: 영향 최소화

---

<!-- _class: wide-frame -->

## <span class="accent-line">활용 판단 지침</span>

### ✅ 효과적인 경우

- 병렬 조사가 필요한 경우
- 정보량 > 단일Context
- 복잡한 Tool 연계가 필수인 경우
- 고부가가치 Task(비용 투자가 정당화 가능한 경우)

### ❌ 피해야 할 경우

- 공유 컨텍스트가 반드시 필요한 경우
- 에이전트 간 밀접 결합이 있는 경우
- 단순 Task(투자 대비 효과가 낮은 경우)

### 🚀 구현 단계

**소규모 프로토타입e** → **단계적 확장** → **운영 환경 적용**

---

<!-- _class: wide-frame -->

## <span class="accent-line">정리 & Next Action</span>

### 🎯 주요 인사이트

| 요소                   | 영향도          | 구현 난이도 | 우선순위 |
| ---------------------- | --------------- | ----------- | -------- |
| **Token사용량 최적화** | **80%**         | 중간        | 🔥 높음  |
| **병렬 처리 설계**     | **90%시간단축** | 높음        | 🔥 높음  |
| **Prompt설계**         | 품질 결정       | 중간        | ⚡ 중간  |
| **단계별 평가**        | 지속적 개선     | 낮음        | ✅ 낮음  |

### 🚀 구현 로드맵

**Phase 1 (1~2주)**: 20건 테스트 케이스 작성 및 검증
**Phase 2 (2~4주)**: 콘솔 환경 구축 및 동작 관찰
**Phase 3 (1~2개월)**: 프롬프트 템플릿 적용 및 최적화
**Phase 4 (지속)**: 운영 환경 적용 및 스케일 업

### 💡 성공의 핵심

> **멀티 에이전트는 복잡한 문제 해결의 새로운 표준**
>
> 투자 대비 효과를 면밀히 검토한 전략적 도입이 중요
