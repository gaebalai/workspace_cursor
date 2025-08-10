# 📊 draw.io 템플릿 사용법 가이드

## 🚨 중요한 주의사항

### atob() 오류 해결됨 ✅

**2025년 1월 8일 업데이트**: `Failed to execute 'atob' on 'Window'` 오류가 해결되었습니다.

#### 해결된 내용

- ❌ **기존 문제**: CDATA 섹션이 포함된 draw.io 파일 구조
- ✅ **해결 방법**: 표준 XML 구조로 변경하여 브라우저 호환성 확보

## 🎯 draw.io 템플릿 목록

### Template ID: 0013 - 회의록 템플릿

- **한국어 버전**: `0013_회의록작성_템플릿.drawio`
- **일본어 버전**: `0013_議事録作成テンプレート.drawio`

## 🛠️ 사용 방법

### 1. draw.io에서 열기

```bash
# 로컬에서 draw.io 웹앱 사용
https://app.diagrams.net/

# 또는 데스크톱 버전 사용
https://github.com/jgraph/drawio-desktop/releases
```

### 2. 템플릿 변수 활용

템플릿에 포함된 변수들을 실제 내용으로 교체하세요:

```
{{TITLE}} → 실제 회의 제목
{{DATE}} → 회의 날짜
{{NAME1}}, {{NAME2}}, {{NAME3}} → 참석자 이름
{{AGENDA1}}, {{AGENDA2}}, {{AGENDA3}} → 안건 내용
{{POINT1}}, {{POINT2}}, {{POINT3}} → 논의 사항
{{DECISION1}}, {{DECISION2}}, {{DECISION3}} → 결정사항
{{ACTION1}}, {{ACTION2}}, {{ACTION3}} → 액션 아이템
```

### 3. 색상 구성표

템플릿은 다음 색상 구성표를 사용합니다:

| 요소       | 배경색  | 테두리색 | 용도        |
| ---------- | ------- | -------- | ----------- |
| 제목       | #E1F5FE | #0277BD  | 회의 제목   |
| 날짜       | #FFF3E0 | #F57C00  | 날짜 정보   |
| 참석자     | #E8F5E9 | #2E7D32  | 참석자 목록 |
| 안건       | #FFFDE7 | #FBC02D  | 회의 안건   |
| 논의사항   | #F3E5F5 | #7B1FA2  | 토론 내용   |
| 결정사항   | #E0F7FA | #006064  | 주요 결정   |
| 액션아이템 | #FCE4EC | #AD1457  | 실행 계획   |

## 🔧 기술적 세부사항

### 파일 형식 개선사항

1. **CDATA 섹션 제거**: 브라우저 호환성 향상
2. **표준 XML 구조**: draw.io 웹앱과 완전 호환
3. **UTF-8 인코딩**: 한국어/일본어 문자 완벽 지원

### 브라우저 호환성

- ✅ Chrome/Edge: 완전 지원
- ✅ Firefox: 완전 지원
- ✅ Safari: 완전 지원
- ✅ 모바일 브라우저: 기본 지원

## 📝 추가 템플릿 생성

새로운 draw.io 템플릿을 만들 때는 다음 구조를 따르세요:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<mxfile host="app.diagrams.net" modified="2025-01-08T09:00:00.000Z" agent="AI" version="24.7.17" etag="browser">
  <diagram id="YourTemplateID" name="Template Name">
    <mxGraphModel dx="844" dy="529" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="1600" pageHeight="1200" background="#ffffff" math="0">
      <!-- 템플릿 내용 -->
    </mxGraphModel>
  </diagram>
</mxfile>
```

## 🆘 문제 해결

### Q: 여전히 atob() 오류가 발생한다면?

A: 브라우저 캐시를 정리하고 다시 시도하세요:

```bash
# Chrome/Edge
Ctrl+Shift+R (Windows) / Cmd+Shift+R (Mac)

# Firefox
Ctrl+F5 (Windows) / Cmd+Shift+R (Mac)
```

### Q: 한국어 문자가 깨진다면?

A: 파일이 UTF-8 인코딩으로 저장되었는지 확인하세요.

### Q: draw.io에서 파일이 열리지 않는다면?

A: 파일 확장자가 `.drawio`인지 확인하고, 텍스트 에디터로 XML 구조가 올바른지 검증하세요.

---

최종 업데이트: 2025-08-01 09:00:00 KST
