# -*- coding: utf-8 -*-
"""
cat-student.html → student.html 생성.

학생에게 배포하는 단독 버전. 상단의 「전체 / CAT평가 만들기 / 자료·문제 생성 /
한국어 사용법」 탭과 허브로 돌아가는 로고 링크를 없애, 학생이 교수자용
매뉴얼로 넘어갈 수 없게 만든다. 본문은 원본과 100% 동일하다.

내용을 고칠 때는 cat-student.html 만 고치고 이 스크립트를 다시 돌리면 된다.
(2_수정사항_반영.bat 이 자동으로 실행한다)
"""
import io
import os
import re
import sys

D = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(D, "cat-student.html")
DST = os.path.join(D, "student.html")

BRAND_OPEN = '<a class="brand" href="index.html">'
BRAND_CLOSE = "</a>"


def main():
    s = io.open(SRC, encoding="utf-8").read()
    before = len(s)

    # 1) 로고를 링크가 아닌 텍스트로
    i = s.find(BRAND_OPEN)
    if i == -1:
        print("!! 로고 링크를 찾지 못했습니다. cat-student.html 구조가 바뀌었는지 확인하세요.")
        return 1
    j = s.find(BRAND_CLOSE, i)
    block = s[i:j + len(BRAND_CLOSE)]
    new_block = (block
                 .replace(BRAND_OPEN, '<span class="brand">')
                 .replace(BRAND_CLOSE, "</span>"))
    s = s[:i] + new_block + s[j + len(BRAND_CLOSE):]

    # 2) 상단 탭 전체 제거
    s, n = re.subn(r'\s*<nav class="topnav">.*?</nav>', "", s, flags=re.S)
    if n != 1:
        print("!! 상단 탭 블록을 %d개 찾았습니다(1개여야 함)." % n)
        return 1

    # 3) 본문에 다른 매뉴얼로 가는 링크가 남아 있지 않은지 검사
    leftover = re.findall(r'href="(index|cat-create|content-create|korean)\.html[^"]*"', s)
    if leftover:
        print("!! 교수자 매뉴얼 링크가 남아 있습니다:", set(leftover))
        return 1

    io.open(DST, "w", encoding="utf-8").write(s)
    print("student.html 생성 완료 (%d → %d bytes)" % (before, len(s)))
    print("  · 상단 탭 제거")
    print("  · 로고 링크 해제")
    print("  · 교수자 매뉴얼 링크 0개 확인")
    return 0


if __name__ == "__main__":
    sys.exit(main())
