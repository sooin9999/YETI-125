<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
  <title>이리온 팬사이트 — 치지직 버튜버 아카이브 | YETI-125</title>
  <meta name="description" content="치지직 버추얼 스트리머(버튜버) 이리온(IRION)의 비공식 팬사이트. 실시간 방송 상태, 인기 클립과 다시보기, 방송 일정을 한곳에서 확인하세요.">
  <meta name="keywords" content="이리온, IRION, 이리온 팬사이트, 치지직 팬사이트, 버튜버 팬사이트, 스트리머 팬사이트, 치지직 버튜버, 버추얼 스트리머, 이리온 일정, 이리온 클립, 예티, YETI-125, 설녀 VTuber">
  <meta name="author" content="sooin9999">
  <link rel="canonical" href="https://yeti-125.com/">
  <%-- 네이버 서치어드바이저 소유확인. 지우면 확인이 풀릴 수 있다 --%>
  <meta name="naver-site-verification" content="30db093557ef7203e7910b304edfe631e2e68285">

  <%-- Open Graph (카카오톡 / 페이스북 등 공유 미리보기) --%>
  <meta property="og:type" content="website">
  <meta property="og:site_name" content="YETI-125">
  <meta property="og:title" content="이리온(IRION) 팬사이트 — 치지직 버튜버 방송 일정·클립">
  <meta property="og:description" content="치지직 스트리머 이리온의 비공식 팬사이트. 실시간 방송 상태, 클립, 다시보기, 방송 일정을 한곳에서.">
  <meta property="og:url" content="https://yeti-125.com/">
  <meta property="og:image" content="https://yeti-125.com/resources/images/profile/Irion-profile.jpg">
  <meta property="og:image:width" content="882">
  <meta property="og:image:height" content="882">
  <meta property="og:image:alt" content="버추얼 스트리머 이리온 프로필 이미지">
  <meta property="og:locale" content="ko_KR">

  <%-- Twitter / X --%>
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="이리온(IRION) 팬사이트 — 치지직 버튜버 방송 일정·클립">
  <meta name="twitter:description" content="치지직 스트리머 이리온의 비공식 팬사이트. 실시간 방송 상태, 클립, 다시보기, 방송 일정을 한곳에서.">
  <meta name="twitter:image" content="https://yeti-125.com/resources/images/profile/Irion-profile.jpg">
  <meta name="twitter:image:alt" content="버추얼 스트리머 이리온 프로필 이미지">

<jsp:include page="/WEB-INF/views/layout/head-assets.jsp"/>
  <%-- 구조화 데이터 (schema.org) --%>
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@graph": [
      {
        "@type": "WebSite",
        "@id": "https://yeti-125.com/#website",
        "url": "https://yeti-125.com/",
        "name": "YETI-125",
        "alternateName": [
          "이리온 팬사이트",
          "YETI-125 이리온 팬사이트"
        ],
        "description": "치지직 버추얼 스트리머 이리온(IRION)의 비공식 팬사이트. 방송 일정, 클립, 다시보기 아카이브.",
        "inLanguage": "ko-KR",
        "about": {
          "@id": "https://yeti-125.com/#irion"
        },
        "creator": {
          "@id": "https://yeti-125.com/#creator"
        },
        "isAccessibleForFree": true
      },
      {
        "@type": "Person",
        "@id": "https://yeti-125.com/#irion",
        "name": "이리온",
        "alternateName": [
          "IRION",
          "이리온 IRION"
        ],
        "description": "치지직에서 활동하는 설녀 콘셉트의 버추얼 스트리머(버튜버). 2023년 9월 12일 데뷔.",
        "jobTitle": "버추얼 스트리머",
        "image": "https://yeti-125.com/resources/images/profile/Irion-profile.jpg",
        "url": "https://yeti-125.com/info",
        "sameAs": [
          "https://chzzk.naver.com/63368ec9081dc85e61d0e4310b7e1602",
          "https://www.youtube.com/@2leon0809",
          "https://www.youtube.com/@2reon",
          "https://x.com/lrion_125",
          "https://cafe.naver.com/dlfldhs0809"
        ]
      },
      {
        "@type": "Person",
        "@id": "https://yeti-125.com/#creator",
        "name": "sooin9999",
        "url": "https://github.com/sooin9999"
      },
      {
        "@type": "WebPage",
        "@id": "https://yeti-125.com/#webpage",
        "url": "https://yeti-125.com/",
        "name": "이리온(IRION) 팬사이트 — 치지직 버튜버 방송 일정·클립",
        "description": "치지직 버추얼 스트리머 이리온의 비공식 팬사이트 홈. 실시간 방송 상태, 인기 클립, 다시보기.",
        "isPartOf": {
          "@id": "https://yeti-125.com/#website"
        },
        "about": {
          "@id": "https://yeti-125.com/#irion"
        },
        "primaryImageOfPage": {
          "@type": "ImageObject",
          "url": "https://yeti-125.com/resources/images/profile/Irion-profile.jpg"
        },
        "inLanguage": "ko-KR"
      }
    ]
  }
  </script>
  <link rel="stylesheet" href="/resources/css/base/common.css">
  <%-- 홈 스타일 — 순서가 곧 겹침 우선순위. 변경 금지 --%>
  <link rel="stylesheet" href="/resources/css/pages/index/hero.css">
  <link rel="stylesheet" href="/resources/css/components/media-card.css">
  <link rel="stylesheet" href="/resources/css/pages/index/media.css">
  <link rel="stylesheet" href="/resources/css/components/clip-modal.css">
  <link rel="stylesheet" href="/resources/css/pages/index/modal.css">
</head>
<body>

<%-- ===== Header ===== --%>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
  <jsp:param name="active" value="index"/>
</jsp:include>

<main>

  <%-- ===== 방송 중 ===== --%>
  <section id="liveHero" class="live-hero" style="display: none;">
    <div class="live-stage trim">
      <div class="shell">
        <div class="live-hero-grid">
          <div class="live-hero-text">
            <span class="live-now"><span class="live-dot"></span>방송 중</span>
            <h2 id="liveTitle" class="live-title">방송 중</h2>
            <p id="liveViewers" class="live-viewers"></p>
          </div>
          <a id="liveLink" href="#" target="_blank" class="live-thumb" aria-label="치지직에서 방송 보기">
            <%-- src 가 비면 브라우저가 페이지 자신을 이미지로 받아 깨진 아이콘이 된다.
                 19금은 주소가 없으므로 주소가 온 뒤 index.js 가 켠다 --%>
            <img id="liveThumbnail" alt="방송 썸네일" width="1280" height="720" style="display: none;">
            <div id="liveThumbFallback"></div>
            <span class="live-thumb-cta">방송 보러 가기</span>
          </a>
        </div>
      </div>
    </div>
  </section>

  <%-- ===== 첫 화면 (오프라인) ===== --%>
  <section id="defaultHero" class="hero">
    <div class="hero-stage">
      <div class="shell">
        <h1 class="hero-title">이리온</h1>
        <p class="hero-sub">치지직에서 방송하는 설녀, 이리온의 팬사이트</p>
        <%-- 프로필 이미지에서 배경만 뺀 사본. 아래가 잘린 그림이라 띠 바로 위에 세운다 --%>
        <img class="hero-figure" src="/resources/images/profile/Irion-cutout.webp" alt="은발에 눈꽃 머리핀을 하고 남색 망토를 두른 이리온"
             width="882" height="882" fetchpriority="high">
      </div>
    </div>

    <div class="hero-band trim">
      <div class="shell">
        <div class="status-block">
          <p class="status-copy" id="heroOfflineCopy">
            현재 채널이 오프라인 상태입니다. 다음 라이브를 기다려 주세요.
          </p>
          <%-- 다음 방송. 예정이 없으면 위 문구 유지(next-schedule.js) --%>
          <div class="hero-next" id="heroNext" hidden>
            <div>
              <span class="hero-next-label">다음 방송까지</span>
              <p class="hero-next-countdown" id="heroNextCountdown"></p>
            </div>
            <div>
              <span class="hero-next-when" id="heroNextWhen"></span>
              <p class="hero-next-title" id="heroNextTitle"></p>
            </div>
          </div>
        </div>
        <div class="hero-actions">
          <a href="/schedule" class="btn btn-primary">방송 일정</a>
          <a href="https://chzzk.naver.com/63368ec9081dc85e61d0e4310b7e1602" target="_blank" class="btn">채널 방문</a>
        </div>
      </div>
    </div>
  </section>

  <%-- ===== Clips ===== --%>
  <section class="section media-section">
    <div class="shell">
      <div class="sec-head">
        <h2 id="clipsTitle" class="sec-head__title">주간 인기 클립</h2>
        <a href="/clips" class="sec-head__link">전체 클립 보기</a>
      </div>

      <div id="clipsContainer" class="card-grid"></div>

      <div id="clipsLoading" class="feed-state" style="display: none;">
        클립을 불러오는 중
      </div>
      <div id="clipsEmpty" class="feed-state" style="display: none;">
        클립이 없습니다
      </div>
      <%-- 홈의 더보기에는 끝이 있다 — 상한에서 버튼이 아카이브로 바뀐다(clips.js 의 HOME_CLIP_MAX) --%>
      <div class="feed-more" id="clipsMore" style="display: none;">
        <button id="loadMoreBtn" class="btn">더 불러오기</button>
        <a id="clipsArchiveLink" class="btn btn-primary" href="/clips" hidden>
          클립 아카이브에서 전체 보기
        </a>
      </div>
    </div>
  </section>

  <%-- ===== Videos / 다시보기 ===== --%>
  <section class="section media-section">
    <div class="shell">
      <div class="sec-head">
        <h2 class="sec-head__title">다시보기</h2>
        <button type="button" id="videoConfirmRestore" class="aside-restore" hidden>
          이동 확인 다시 켜기
        </button>
      </div>

      <div id="videosContainer" class="card-grid"></div>

      <div id="videosLoading" class="feed-state" style="display: none;">
        다시보기를 불러오는 중
      </div>
      <div id="videosEmpty" class="feed-state" style="display: none;">
        다시보기가 없습니다
      </div>
      <div class="feed-more" id="videosMore" style="display: none;">
        <button id="loadMoreVideosBtn" class="btn">더 불러오기</button>
      </div>
    </div>
  </section>

  <%-- ===== 채널 · 링크 ===== --%>
  <section class="links-section">
    <div class="shell links-grid">
      <h2 class="sec-head__title">채널과 링크</h2>
      <ul class="link-list">
        <li>
          <a href="https://chzzk.naver.com/live/63368ec9081dc85e61d0e4310b7e1602" target="_blank" class="link-row">
            <span class="link-row-name">치지직</span>
            <span class="link-row-desc">메인 방송 플랫폼</span>
          </a>
        </li>
        <li>
          <a href="https://chzzk.naver.com/63368ec9081dc85e61d0e4310b7e1602/community" target="_blank" class="link-row">
            <span class="link-row-name">커뮤니티</span>
            <span class="link-row-desc">치지직에 올라오는 공지사항</span>
          </a>
        </li>
        <li>
          <a href="https://www.youtube.com/@2leon0809" target="_blank" class="link-row">
            <span class="link-row-name">유튜브</span>
            <span class="link-row-desc">메인 유튜브 채널</span>
          </a>
        </li>
        <li>
          <a href="https://x.com/lrion_125" target="_blank" class="link-row">
            <span class="link-row-name">X / Twitter</span>
            <span class="link-row-desc">공지 및 소통</span>
          </a>
        </li>
        <li>
          <a href="https://cafe.naver.com/dlfldhs0809" target="_blank" class="link-row">
            <span class="link-row-name">예티24</span>
            <span class="link-row-desc">네이버 팬카페</span>
          </a>
        </li>
        <li>
          <a href="/schedule" class="link-row">
            <span class="link-row-name">방송 일정</span>
            <span class="link-row-desc">다가오는 방송을 확인하세요</span>
          </a>
        </li>
        <li>
          <a href="/info" class="link-row">
            <span class="link-row-name">프로필 정보</span>
            <span class="link-row-desc">이리온의 프로필</span>
          </a>
        </li>
      </ul>
    </div>
  </section>

</main>

<%-- ===== Clip Modal (홈 · 아카이브 공용) ===== --%>
<jsp:include page="/WEB-INF/views/layout/clip-modal.jsp"/>

<%-- ===== Video Leave Modal ===== --%>
<div id="videoModal" class="modal">
  <div class="modal-content leave-modal-content">
    <button class="modal-close" data-close-modal="videoModal">&times;</button>
    <p class="leave-modal-kicker">외부 사이트로 이동</p>
    <h3 id="videoModalTitle" class="leave-modal-title"></h3>
    <p class="leave-modal-desc">
      다시보기는 치지직이 외부 재생을 지원하지 않아 이 사이트 안에서 볼 수 없습니다.
      새 탭에서 치지직으로 열립니다.
    </p>
    <label class="leave-modal-skip">
      <input type="checkbox" id="videoModalSkip">
      <span>다시 묻지 않기</span>
    </label>
    <div class="leave-modal-actions">
      <button type="button" class="btn" data-close-modal="videoModal">취소</button>
      <a id="videoModalGo" class="btn btn-primary" href="https://chzzk.naver.com/" target="_blank" rel="noopener">
        치지직에서 보기
      </a>
    </div>
  </div>
</div>

<%-- ===== 리뉴얼 안내 — 한 사람에게 한 번, 정한 날까지만(renewal-notice.js) ===== --%>
<div id="renewalModal" class="modal" role="dialog" aria-modal="true" aria-labelledby="renewalTitle">
  <div class="modal-content renewal-content" tabindex="-1">
    <div class="renewal-head trim">
      <h2 id="renewalTitle" class="renewal-title">사이트가 새 모습으로<br>바뀌었습니다</h2>
    </div>
    <div class="renewal-body">
      <p>화면을 전부 새로 디자인했고, 휴대폰에서도 더 편하게 볼 수 있게 다듬었습니다.</p>
      <button type="button" class="btn btn-primary" data-close-modal="renewalModal">둘러보기</button>
    </div>
  </div>
</div>

<div id="toast" class="toast" role="status" aria-live="polite"></div>

<%-- ===== Footer ===== --%>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>

<jsp:include page="/WEB-INF/views/layout/jquery.jsp"/>
<script src="/resources/js/core/common.js"></script>
<%-- 홈 스크립트 — media-card.js 가 clips.js·videos.js 보다 먼저 --%>
<script src="/resources/js/pages/index/bootstrap.js"></script>
<script src="/resources/js/pages/index/live.js"></script>
<script src="/resources/js/pages/index/next-schedule.js"></script>
<script src="/resources/js/components/media-card.js"></script>
<script src="/resources/js/components/clip-modal.js"></script>
<script src="/resources/js/pages/index/clips.js"></script>
<script src="/resources/js/pages/index/videos.js"></script>
<script src="/resources/js/pages/index/renewal-notice.js"></script>
</body>
</html>
