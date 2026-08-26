@echo off
chcp 65001 >nul
cd /d "%~dp0"
title 풀리캠퍼스 매뉴얼 - 수정사항 반영

echo ============================================================
echo   매뉴얼 수정사항을 공개 사이트에 반영
echo ============================================================
echo.
echo 매뉴얼 내용을 고친 뒤 이 파일을 실행하면
echo 공개 링크에 그대로 반영됩니다. (링크 주소는 그대로)
echo.
pause
echo.

echo [1/3] 학생 단독 버전(student.html) 다시 만들기...
python build_student.py
if errorlevel 1 (
  echo.
  echo *** student.html 생성 실패. 위 메시지를 확인하세요.
  echo.
  pause
  exit /b 1
)
echo.

echo [2/3] 변경된 파일 확인...
git add -A
git status --short
echo.

echo [3/3] 업로드...
git -c user.email="yunday@pulleymath.com" -c user.name="yunday-teacher" commit -m "매뉴얼 수정"
git push
if errorlevel 1 (
  echo.
  echo *** 업로드 실패. 위 메시지를 확인하세요.
  echo *** 아직 최초 배포를 안 했다면 1_배포하기.bat 을 먼저 실행하세요.
  echo.
  pause
  exit /b 1
)
echo.

echo ============================================================
echo   반영 완료
echo ============================================================
echo.
echo 1~2분 후 공개 사이트에 적용됩니다.
echo https://yunday-teacher.github.io/swu-pulley-guide/
echo.
echo 바뀐 내용이 안 보이면 브라우저에서 Ctrl+F5 를 누르세요.
echo.
pause
