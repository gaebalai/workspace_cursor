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
    --fs-title: 60pt;
    --fs-h2:    48pt;
    --fs-body:  32pt;
    --fs-note:  20pt;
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
---

<!-- _class: lead wide-frame -->

# <span class="accent-line">{{제목}}</span>

## {{자막}}

**{{발표자}}**
_{{일자}}_

---

<!-- _class: wide-frame -->

## <span class="accent-line">Agenda</span>

1. **{{항목1}}**
2. **{{항목2}}**
3. **{{항목3}}**
4. **{{항목4}}**
5. **{{항목5}}**

---

<!-- _class: wide-frame -->

## <span class="accent-line">{{섹션제목}}</span>

### {{서브제목}}

- **{{중요포인트1}}**
- **{{중요포인트2}}**
- **{{중요포인트3}}**

### {{데이터 및 수치}}

| 지표          | 값      | 비고      |
| ------------- | ------- | --------- |
| **{{지표1}}** | {{값1}} | {{비고1}} |
| **{{지표2}}** | {{값2}} | {{비고2}} |

---

<!-- _class: wide-frame -->

## <span class="accent-line">요약 & Next Action</span>

### 🎯 중요한 통찰

- **{{통찰1}}**
- **{{통찰2}}**
- **{{통찰3}}**

### 🚀 지금 시작할 수 있는 것

1. **{{액션1}}**
2. **{{액션2}}**
3. **{{액션3}}**

### 💡 {{메시지}}

{{최종 메시지}}
