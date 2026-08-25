@echo off
chcp 65001 >nul
cd /d "%~dp0"
title 풀리캠퍼스 매뉴얼 - 배포 상태 확인

echo ============================================================
echo   배포 상태 확인
echo ============================================================
echo.

echo [저장소]
gh repo view yunday-teacher/swu-pulley-guide --json name,visibility,pushedAt 2>nul
if errorlevel 1 (
  echo   저장소가 아직 없습니다. 1_배포하기.bat 을 실행하세요.
  echo.
  pause
  exit /b 1
)
echo.

echo [GitHub Pages 상태]
gh api repos/yunday-teacher/swu-pulley-guide/pages --jq ".status, .html_url" 2>nul
if errorlevel 1 (
  echo   Pages 가 아직 켜지지 않았습니다.
  echo   1_배포하기.bat 을 다시 실행하거나 아래를 실행하세요:
  echo   gh api -X POST repos/yunday-teacher/swu-pulley-guide/pages -f "source[branch]=main" -f "source[path]=/"
  echo.
  pause
  exit /b 1
)
echo.
echo   built     = 완료. 지금 접속 가능합니다.
echo   building  = 만드는 중. 1분 후 다시 확인하세요.
echo.

echo ============================================================
echo   링크 4개
echo ============================================================
echo.
echo   전체         https://yunday-teacher.github.io/swu-pulley-guide/
echo   CAT평가 만들기  https://yunday-teacher.github.io/swu-pulley-guide/cat-create.html
echo   한국어 사용법   https://yunday-teacher.github.io/swu-pulley-guide/korean.html
echo   학생 CAT평가   https://yunday-teacher.github.io/swu-pulley-guide/cat-student.html
echo.
pause
