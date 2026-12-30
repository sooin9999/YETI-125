<%@ page pageEncoding="UTF-8" %>
<%-- 공개 상단바. 현재 페이지는 active 파라미터 — index / clips / schedule / info
     좁은 화면에서는 같은 메뉴가 화면 아래 띠가 된다(common.css) --%>
<header class="header">
  <div class="header-inner">
    <a href="/" class="logo">
      <span class="logo-text">YETI</span><span class="logo-sub">125</span>
    </a>
    <nav class="site-nav" aria-label="주요 메뉴">
      <a href="/"${param.active == 'index' ? ' aria-current="page"' : ''}>홈</a>
      <a href="/clips"${param.active == 'clips' ? ' aria-current="page"' : ''}>클립</a>
      <a href="/schedule"${param.active == 'schedule' ? ' aria-current="page"' : ''}>일정</a>
      <a href="/info"${param.active == 'info' ? ' aria-current="page"' : ''}>프로필</a>
    </nav>
    <jsp:include page="/WEB-INF/views/layout/theme-toggle.jsp"/>
  </div>
</header>
