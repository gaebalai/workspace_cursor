---
marp: true
theme: default
paginate: true
header: ""
footer: ""
style: |
  /* Minto 스타일 디자인 템플릿 (올바른 색감) */

  /* 기본 설정 */
  section {
    background: #ffffff;
    color: #333333;
    font-family: 'Noto Sans KR', 'Jetbrains Mono', sans-serif;
    font-size: 24px;
    line-height: 1.6;
    padding: 60px 80px;
  }

  /* Minto컬러 팔레트 */
  :root {
    --minto-primary: #4ECDC4;
    --minto-secondary: #26D0CE;
    --minto-accent: #1BA3A3;
    --minto-light: #E0F7F5;
    --minto-gradient: linear-gradient(135deg, #4ECDC4 0%, #26D0CE 100%);
  }

  /* 타이틀 슬라이드 */
  section.title {
    background: var(--minto-gradient);
    color: white;
    text-align: center;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
  }

  section.title h1 {
    font-size: 48px;
    font-weight: bold;
    margin-bottom: 30px;
    text-shadow: 0 2px 4px rgba(0,0,0,0.2);
  }

  section.title h2 {
    font-size: 28px;
    font-weight: normal;
    opacity: 0.9;
    margin-bottom: 40px;
  }

  /* 회사 정보 그리드 */
  section.company-info {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 40px;
    align-items: start;
  }

  .info-grid {
    display: grid;
    grid-template-columns: 120px 1fr;
    gap: 20px 30px;
    align-items: center;
  }

  .info-label {
    font-weight: bold;
    color: var(--minto-primary);
    font-size: 18px;
  }

  .info-value {
    font-size: 20px;
    color: #333;
  }

  /* 통계 정보 카드 */
  .stats-container {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 30px;
    margin: 40px 0;
  }

  .stat-card {
    background: var(--minto-light);
    border: 2px solid var(--minto-primary);
    border-radius: 12px;
    padding: 30px 20px;
    text-align: center;
    transition: all 0.3s ease;
  }

  .stat-card:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(78, 205, 196, 0.3);
    background: var(--minto-primary);
    color: white;
  }

  .stat-card:hover .stat-number,
  .stat-card:hover .stat-label {
    color: white;
  }

  .stat-number {
    font-size: 36px;
    font-weight: bold;
    color: var(--minto-primary);
    display: block;
    margin-bottom: 10px;
    transition: color 0.3s ease;
  }

  .stat-label {
    font-size: 16px;
    color: #666;
    font-weight: normal;
    transition: color 0.3s ease;
  }

  /* 공정 흐름 */
  .process-flow {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin: 40px 0;
  }

  .process-step {
    flex: 1;
    text-align: center;
    position: relative;
  }

  .process-step:not(:last-child)::after {
    content: '→';
    position: absolute;
    right: -20px;
    top: 50%;
    transform: translateY(-50%);
    font-size: 24px;
    color: var(--minto-primary);
  }

  .step-circle {
    width: 60px;
    height: 60px;
    background: var(--minto-gradient);
    color: white;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 15px;
    font-weight: bold;
    font-size: 18px;
    box-shadow: 0 2px 8px rgba(78, 205, 196, 0.3);
  }

  .step-title {
    font-size: 18px;
    font-weight: bold;
    color: #333;
    margin-bottom: 8px;
  }

  .step-desc {
    font-size: 14px;
    color: #666;
    line-height: 1.4;
  }

  /* 직종별 구성 */
  .role-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 25px;
    margin: 30px 0;
  }

  .role-item {
    background: var(--minto-light);
    border-left: 4px solid var(--minto-primary);
    padding: 20px;
    border-radius: 0 8px 8px 0;
    transition: all 0.3s ease;
  }

  .role-item:hover {
    background: var(--minto-primary);
    color: white;
    transform: translateX(5px);
  }

  .role-item:hover .role-title,
  .role-item:hover .role-count {
    color: white;
  }

  .role-title {
    font-size: 14px;
    font-weight: bold;
    color: #333;
    margin-bottom: 10px;
    transition: color 0.3s ease;
    line-height: 1.3;
  }

  .role-count {
    font-size: 20px;
    font-weight: bold;
    color: var(--minto-primary);
    transition: color 0.3s ease;
  }

  /* 원형 차트풍 표시 */
  .chart-container {
    display: flex;
    align-items: center;
    justify-content: space-around;
    margin: 40px 0;
  }

  .chart-item {
    text-align: center;
  }

  .chart-circle {
    width: 100px;
    height: 100px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 15px;
    font-size: 24px;
    font-weight: bold;
    color: white;
    box-shadow: 0 2px 8px rgba(78, 205, 196, 0.3);
  }

  .chart-primary { background: var(--minto-primary); }
  .chart-secondary { background: var(--minto-secondary); }
  .chart-accent { background: var(--minto-accent); }

  /* 강조 상자 */
  .highlight-box {
    background: var(--minto-gradient);
    color: white;
    padding: 30px;
    border-radius: 12px;
    margin: 30px 0;
    text-align: center;
    box-shadow: 0 4px 12px rgba(78, 205, 196, 0.3);
  }

  .highlight-box h3 {
    font-size: 28px;
    margin-bottom: 15px;
    font-weight: bold;
  }

  .highlight-box p {
    font-size: 18px;
    opacity: 0.9;
    line-height: 1.5;
  }

  /* 특징 리스트(고양이의 실루엣풍) */
  .feature-list {
    background: var(--minto-light);
    padding: 30px;
    border-radius: 12px;
    margin: 30px 0;
    position: relative;
  }

  .feature-list::before {
    content: '';
    position: absolute;
    top: -10px;
    right: 20px;
    width: 0;
    height: 0;
    border-left: 15px solid transparent;
    border-right: 15px solid transparent;
    border-bottom: 15px solid var(--minto-light);
  }

  /* 목록 장식 */
  ul li {
    margin-bottom: 12px;
    position: relative;
    padding-left: 25px;
  }

  ul li::before {
    content: '●';
    color: var(--minto-primary);
    position: absolute;
    left: 0;
    top: 0;
  }

  /* 테이블 장식 */
  table {
    width: 100%;
    border-collapse: collapse;
    margin: 30px 0;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 2px 8px rgba(78, 205, 196, 0.1);
  }

  th, td {
    padding: 15px;
    text-align: left;
    border-bottom: 1px solid var(--minto-light);
  }

  th {
    background: var(--minto-primary);
    color: white;
    font-weight: bold;
  }

  tr:hover {
    background: var(--minto-light);
  }

  /* 페이지네이션 */
  section::after {
    color: var(--minto-primary);
    font-weight: bold;
  }
---

<!-- _class: title -->

# Minto 스타일 디자인 템플릿

## 홍길동을 위한 효율화 강좌

### 2025-07-17

---

## 📋 강좌 전체 구성

| 횟수      | 내용                     | 시간  | 중점 항목                |
| --------- | ------------------------ | ----- | ------------------------ |
| **1회째** | 기반 구축과 툴 도입      | 2시간 | Cursor 환경·기본 조작    |
| **2번째** | 고급 자동화 및 실천 응용 | 2시간 | Claude Code・Live Coding |
| **3번째** | 통합·최적화(옵션)        | 2시간 |

---

<!-- _class: company-info -->

## 🏢 교육 환경 정보

<div class="info-grid">
  <div class="info-label">환경명</div>
  <div class="info-value">work_space</div>

  <div class="info-label">기본 기술</div>
  <div class="info-value">Cursor, MCP, Claude Code, Tmux</div>
  
  <div class="info-label">경로</div>
  <div class="info-value">~/Documents/WorkSpace/work_space</div>
  
  <div class="info-label">기본 폴더</div>
  <div class="info-value">setup-web/, CursorCourse/, ObsidianVault/</div>
  
  <div class="info-label">템플릿 수</div>
  <div class="info-value">13가지（0001-0013）</div>
</div>

---

## 👥 학습 내용별 시간 배분

<div class="role-grid">
  <div class="role-item">
    <div class="role-title">환경 구축</div>
    <div class="role-count">30분</div>
  </div>
  <div class="role-item">
    <div class="role-title">도구 소개<br/>Obsidian</div>
    <div class="role-count">20분</div>
  </div>
  <div class="role-item">
    <div class="role-title">자동화 실습<br/>Marp</div>
    <div class="role-count">20분</div>
  </div>
  <div class="role-item">
    <div class="role-title">AquaVoice<br/>Draw.io</div>
    <div class="role-count">20분</div>
  </div>
  <div class="role-item">
    <div class="role-title">정리</div>
    <div class="role-count">10분</div>
  </div>
  <div class="role-item">
    <div class="role-title">질의 응답<br/>다음에 대해</div>
    <div class="role-count">20분</div>
  </div>
</div>

---

## 🎯 강좌의 특징

<div class="feature-list">

### 학습 내용

- **환경 구축**: Cursor + work_space 설정
- **도구 습득**: Obsidian, Marp, Draw.io 활용
- **자동화 실습**: MCP 연계와 효율화

### 학습 효과

- 통합 환경을 통한 효율화
- 실용적인 기술 습득
- 지속적인 개선주기

### 특징

- 마법 설정 기능
- 단계적 학습 과정
- 개별 지원 체제

</div>

---

## 🎯 중요 포인트

  <div class="highlight-box">
    <h3>수강자 경험을 고집한 학습 과정</h3>
    <p>학습 기간 기준은 2~4주입니다.<br>
    모든 단계에서 정중한 지원을 실시,<br>
    성실한 커뮤니케이션을 소중히 여기고 있습니다.</p>
  </div>

### 학습 목표

- 습득이 아니라 실무에서의 활용이 목표라고 생각합니다.
- 실제 업무에서 활용하기 위해서도 신경이 쓰이는 점이나 해소해 두고 싶은 불안이 있으면, 학습중에 꼭 질문・상담해 주세요

---

## 🛠️ 필수 도구 목록

- **Cursor**: 주요 개발 환경
- **Obsidian**: 정보 관리·Wiki화
- **Draw.io**: 도표 작성
- **Marp**: 프레젠테이션 만들기
- **AquaVoice**: 음성 입력
- **MCP**: 외부 서비스 연계
- **GitHub Actions**: 자동화 워크플로
- **Tmux**: 터미널 관리

---

## 🎉 요약

### 강좌에서 습득하는 기술

- ✅ Cursor 환경에서의 효율적인 개발
- ✅ MCP 활용을 통한 외부 서비스 연계
- ✅ 실무에 맞는 자동화 스크립트 작성
- ✅ 지속적인 효율화 개선 사이클

### 다음 단계

1. **단기(1개월)**: 기본 도구 학습
2. **중기(3개월)**: 고급 자동화 구현
3. **장기(6개월)**: 독자적인 시스템 구축

**Happy Coding & Automation! 🚀**

---

최종업데이트: 2025-08-01 18:55:00 KST
