@echo off
chcp 65001 >nul
cd /d "%~dp0"
title 풀리캠퍼스 매뉴얼 - 최초 배포

echo ============================================================
echo   서울여대 x 풀리캠퍼스 매뉴얼 - GitHub Pages 최초 배포
echo ============================================================
echo.
echo 이 작업은 처음 한 번만 하면 됩니다.
echo 완료되면 컴퓨터를 꺼도 링크가 계속 살아 있습니다.
echo.
pause
echo.

echo [1/4] GitHub 로그인 상태 확인...
gh auth status
if errorlevel 1 (
  echo.
  echo *** GitHub 로그인이 안 되어 있습니다.
  echo *** 아래 명령을 먼저 실행하세요:  gh auth login
  echo.
  pause
  exit /b 1
)
echo.

echo [2/4] 최신 내용 커밋 + 브랜치 이름을 main 으로 정리...
git add -A
git -c user.email="yunday@pulleymath.com" -c user.name="yunday-teacher" commit -m "매뉴얼 최신 반영" 2>nul
git branch -M main
echo.

echo [3/4] GitHub 저장소 생성 및 파일 업로드...
echo       (이미지 53장 포함 64개 파일 - 1분 정도 걸립니다)
gh repo create swu-pulley-guide --public --source=. --push --description "서울여자대학교 x 풀리캠퍼스 2026학년도 AI 맞춤형 학습 프로그램 매뉴얼"
if errorlevel 1 (
  echo.
  echo *** 업로드 실패. 위 메시지를 확인하세요.
  echo *** "Name already exists" 가 보이면 같은 이름 저장소가 이미 있는 것입니다.
  echo.
  pause
  exit /b 1
)
echo.

echo [4/4] GitHub Pages 켜기...
gh api -X POST repos/yunday-teacher/swu-pulley-guide/pages -f "source[branch]=main" -f "source[path]=/"
echo.

echo ============================================================
echo   배포 요청 완료
echo ============================================================
echo.
echo GitHub 쪽에서 1~2분간 페이지를 만듭니다.
echo 잠시 후 아래 주소로 접속하세요.
echo.
echo   전체         https://yunday-teacher.github.io/swu-pulley-guide/
echo   CAT평가 만들기  https://yunday-teacher.github.io/swu-pulley-guide/cat-create.html
echo   한국어 사용법   https://yunday-teacher.github.io/swu-pulley-guide/korean.html
echo   학생 CAT평가   https://yunday-teacher.github.io/swu-pulley-guide/cat-student.html
echo.
echo 아직 404가 뜨면 1분 더 기다렸다가 새로고침하세요.
echo 상태를 확인하려면 3_상태확인.bat 을 실행하세요.
echo.
pause
