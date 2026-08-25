# 서울여자대학교 × 풀리캠퍼스 매뉴얼

2026학년도 AI 맞춤형 학습 프로그램용 정적 사이트. 허브 1 + 매뉴얼 3종.

## 구성

```
index.html          허브 — 매뉴얼 3종 카드
cat-create.html     CAT평가 만들기        (교수자)  11개 장 · 스크린샷 14
korean.html         한국어 사용법          (교수자)  12개 장 · 스크린샷 21
cat-student.html    CAT평가 응시·보완학습  (학생)    12개 장 · 스크린샷 18
assets/style.css    공용 디자인 (풀리캠퍼스 퍼플 #6D5FF3)
assets/favicon.svg
images/hero/        상단 배너 3종
images/cat-create/  · images/korean/ · images/cat-student/
```

## 로컬에서 보기

```bash
python -m http.server 5199 --directory 풀리캠퍼스_매뉴얼
```

`.claude/launch.json` 에 `pulley-manual` 로도 등록해 뒀습니다.

> **CSS·HTML을 고친 뒤 화면이 그대로면 브라우저 캐시입니다.** 강력 새로고침(Ctrl+F5)하거나
> 주소에 `?v=2` 를 붙여 확인하세요. Netlify 배포본은 ETag로 처리되므로 문제 없습니다.

## 개인정보 마스킹

공개 URL(Netlify)에 올라가므로 스크린샷의 실명·학번·연락처를 예시 값으로 **치환**했습니다.
가린 것이 아니라 같은 폰트·색·좌표로 다시 그려 넣어, 화면으로 볼 때 어색하지 않습니다.
**원본 스크린샷으로 되돌리지 마세요.**

| 파일 | 원본 | 치환값 |
|---|---|---|
| `cat-create/00-console.png` | 교수자 실명 12명 | `교수자 A` ~ `교수자 L` |
| | 학번 이메일 12개 | `000001@swu.ac.kr` ~ `000012@swu.ac.kr` |
| | 관리자 계정 | `admin@swu.ac.kr` |
| | 휴대폰 번호 12개 | `01000000000` (플랫폼 기본값) |
| `korean/01-worksheet-list.png` | 출제자 실명 8행 | `교수자 A` |
| `korean/09-course-create.png` | 참여교수 실명 2명 | `교수자 A` · `교수자 B` |
| | 학생 실명 2명 | `학생 A` · `학생 B` |
| `korean/11-course-dash.png` | 학번 2개 | `20250001` · `20250002` |
| `korean/13-schedule-empty.png` | 학번 2개 | 〃 |
| `korean/15-schedule-add.png` | 출제자 실명 8행 | `교수자 A` |
| `korean/16-schedule-picked.png` | 출제자 실명 8행 | `교수자 A` |
| `korean/17-schedule-done.png` | 학번 2개 | `20250001` · `20250002` |

**그대로 둔 것** — `서울여대 관리자`(역할명), 학과명, 과목명, 학습지명, 강의명, 평가명.
개인 식별 정보가 아니고 매뉴얼 설명에 필요합니다.

`cat-student/` 18장은 마스킹하지 않았습니다. 계정이 테스트 계정(`학생1`)이라
실명·학번·연락처가 없습니다. **실제 학생 계정 화면으로 교체하면 마스킹이 필요합니다.**

원본 스크린샷은 `C:\Users\양윤서\Pictures\Screenshots\` 에 촬영 시각 순으로 있습니다.
배치·마스킹 스크립트는 세션 스크래치패드의 `mask_and_place.py` · `place_student.py` · `place_korean.py`.

## 남은 작업

### 1. ~~로그인 정보~~ — 완료

**학생** — `cat-student.html` 1-1 · 1-2장

| 항목 | 값 |
|---|---|
| 접속 주소 | `https://app.pulleycampus.com/login/swu` |
| 재학생 | `학번@swu.ac.kr` / `swu` + 학번 |
| 신입생 | `수험번호@swu.ac.kr` / 생년월일 6자리 |

신입생이 수험번호로 안 되면 학번으로 시도하라는 안내와, `swu` 소문자 주의도 함께 넣었습니다.

> 원본 안내문의 비밀번호 예시 `swu12345667890` 은 학번 예시(`1234567890`)와 자릿수가 맞지 않아
> (`6` 중복) 매뉴얼에는 **`swu1234567890`** 으로 통일해 넣었습니다. 원본 안내문도 확인해 보세요.

**교수자** — `cat-create.html` 1-1장, `korean.html` 1-1장

| 항목 | 값 |
|---|---|
| 접속 주소 | `https://admin.pulleycampus.com/login/swu` |
| 아이디 | `교번@swu.ac.kr` |
| 비밀번호 | 교번 |

앞이 `admin`(교수자)인지 `app`(학생)인지 헷갈리기 쉬워 경고를 넣었습니다.
초기 비밀번호가 안 맞을 경우를 대비해 **관리자 비밀번호 초기화**(→ `pulley1234`) 경로도 함께 안내했습니다.

> 참고 PDF(`서울여자대학교X_풀리캠퍼스_…pdf`)는 **제목만 서울여대이고 내용은 삼육대**입니다
> (`/login/**syu**`, `**syu**.ac.kr`, 삼육대 교육혁신원 연락처).
> `syu.ac.kr` = 삼육대, `swu.ac.kr` = 서울여대. **그 PDF를 참고 자료로 쓰지 마세요.**

### 2. ~~문의처~~ — 생략하기로 정리됨

`cat-student.html` 11장에는 **교수·학습센터 기관명만** 적혀 있습니다.
전화·이메일·운영시간은 요청에 따라 넣지 않았습니다. 나중에 필요해지면 그 행에 추가하면 됩니다.
풀리캠퍼스 고객센터(`1670-2115` / `sales@pulleymath.com`)는 학교 무관이라 그대로 두었습니다.

### 3. 배너

`images/hero/` 에 **cat-create · korean · cat-student** 3종. 매뉴얼 3개 페이지 상단에 각각 깔립니다.
허브(`index.html`)는 배너 없이 제목부터 시작합니다.

> `cat-student.png` 는 원래 허브용으로 받은 「2026학년도 AI 맞춤형 학습 프로그램」 배너입니다.
> 학생 페이지 전용 배너를 새로 만들면 같은 파일명으로 덮어쓰면 됩니다.

배너를 새 페이지에 붙이려면 `<div class="layout">` 위에 아래를 넣고 `layout` → `layout has-hero` 로 바꿉니다.

```html
<div class="hero">
  <img src="images/hero/파일명.png" alt="...">
</div>
```

### 4. 추정으로 쓴 항목

각 HTML 파일 하단 주석에 `확인이 필요한 항목` 으로 정리해 뒀습니다.
실제 동작을 확인하면 본문을 고쳐 주세요.

- `cat-create.html` — 9건 (개념 추천 토글, 진단 깊이별 문항 수, 저성취자 조기 종료 등)
- `cat-student.html` — 7건 (확대 아이콘, 리뷰하기, 추천 문제풀이, 개념 CHECK 재도전 제한 등)
- `korean.html` — 9건 (난이도 비율, 기존 출제 문제 제외, 새 문제 추가, 이메일 일괄 선택 등)
