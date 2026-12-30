<%@ page pageEncoding="UTF-8" %>
<%--
  모든 페이지의 <head> 공통 — 파비콘, 폰트, 첫 페인트 스크립트.
  글꼴은 둘 — Hahmlet(제목 · 큰 숫자), IBM Plex Sans KR(본문)
--%>
  <link rel="icon" type="image/png" href="/resources/images/brand/snowflake.png">

  <%-- 홈 화면 추가 시 앱처럼 열린다. 아이콘·이름은 manifest.json --%>
  <link rel="manifest" href="/manifest.json">
  <link rel="apple-touch-icon" href="/resources/images/brand/apple-touch-icon.png">
  <%-- 주소 표시줄 색. manifest 의 theme_color 와 달리 테마를 따른다 --%>
  <meta name="theme-color" content="#ffffff" media="(prefers-color-scheme: light)">
  <meta name="theme-color" content="#171c2e" media="(prefers-color-scheme: dark)">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <script src="/resources/js/core/theme-init.js"></script>
  <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Hahmlet:wght@700;800&family=IBM+Plex+Sans+KR:wght@400;500;600;700&display=swap">
