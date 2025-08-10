---
marp: true
theme: default
paginate: true
header: 'Cursor + Marp 미리보기'
footer: '© 2025 Jaewoo Kim'
---

# Cursor에서 Marp 미리보기 🎨

커서 편집기에서 직접 슬라이드를 미리 볼 수 있습니다!

---

## Marp의 특징

- 📝 **Markdown 기반**: 간단한 표기법으로 슬라이드 만들기
- 🎨 **테마 대응**: 커스텀 CSS로 디자인 변경 가능
- 📊 **수식 대응**: LaTeX 기법으로 수식 표현
- 🖼️ **화상 대응**: 드래그&드롭으로 간단 삽입

---

## Cursor내 미리보기 사용

1. **Marp 확장 프로그램 설치** 
   - 자동으로 설치됨(setup_complete_environment.sh)

2. **미리보기 열기** 
   - `Cmd/Ctrl + Shift + V`: 미리보기 패널 
   - 또는 오른쪽 상단의 미리보기 아이콘을 클릭

3. **실시간 업데이트** 
   - 편집 내용이 즉시 미리보기에 반영

---

## 코드 예제 표시

```python
# Python코드 예제
def create_presentation(title):
    """Marp프레젠테이션 만들기"""
    return f"""---
marp: true
---

# {title}

프레젠테이션 내용
"""
```

---

## 수식 표시

インライン数式: $E = mc^2$

블록 수식:

$$
\sum_{i=1}^{n} x_i = x_1 + x_2 + \cdots + x_n
$$

---

## 이미지 배치

![bg right:40% 80%](https://via.placeholder.com/400x300/3498db/ffffff?text=Sample+Image)

### 왼쪽에 텍스트

- 이미지는 오른쪽에 배치
- 사이즈 조절 가능
- 배경 이미지로도 사용 가능

---

## 테이블 표시

| 기능 | Cursor | VSCode | 기타 |
|------|--------|--------|--------|
| Marp 미리보기 | ✅ | ✅ | ❌ |
| AI 보완 | ✅ | ❌ | ❌ |
| MCP 협력 | ✅ | ❌ | ❌ |

---

## 맞춤 스타일

<style scoped>
h2 {
  color: #3498db;
  text-align: center;
}
p {
  text-align: center;
  font-size: 1.2em;
}
</style>

## 🎉 슬라이드 만들기를 즐기자!

Cursor + Marp로 효율적인 프레젠테이션 만들기

---

## 내보내기 기능

### 지원 형식

- 📄 **PDF**: 인쇄 및 배포용
- 🌐 **HTML**: 웹 게시용
- 🖼️ **PNG/JPEG**: 이미지로 저장

### 내보내기 방법

1. 커맨드 팔레트(`Cmd/Ctrl + Shift + P`)
2. "Marp: Export Slide Deck" 선택
3. 포맷 선택

---

## 요약

- ✅ Cursor 내에서 완결되는 슬라이드 작성
- ✅ 실시간 미리보기
- ✅ 다양한 내보내기 형식
- ✅ AI 지원으로 콘텐츠 작성도 효율화

**Happy Presenting! 🎉**

---
최종 업데이트: 2025-08-01 09:00:00 KST