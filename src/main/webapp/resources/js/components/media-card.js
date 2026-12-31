/*
  썸네일 한 칸 — 클립 카드와 다시보기 카드가 함께 쓴다.
  홈(index.jsp)과 클립 아카이브(clips.jsp) 양쪽이 부르므로, 카드를 그리는
  스크립트(clips.js · videos.js)보다 먼저 실려야 한다.
*/

/**
 * 썸네일 한 칸. 19금은 치지직이 이미지 주소를 주지 않는다(null).
 * <img src=""> 는 브라우저가 현재 페이지를 이미지로 받아 깨진 아이콘이 되므로,
 * 주소가 없으면 img 대신 대체 자리를 그린다
 */
function thumbnailHtml(url, alt, sizes) {
    const src = YetiUtil.attrUrl(url);
    if (!src) return '';
    return '<img src="' + src + '"' + thumbnailSrcset(url, sizes) +
        ' alt="' + YetiUtil.escapeHtml(alt) + '" loading="lazy" decoding="async">';
}

/**
 * 같은 그림의 작은 판. 원본은 폭 1280~1920 인데 휴대폰 카드는 150px 남짓이라,
 * 원본을 그대로 펼치면 목록을 내릴수록 메모리가 차고 스크롤이 끊긴다.
 * 네이버 이미지 서버는 정해진 폭만 준다(그 밖은 404) — 확인한 셋만 쓴다.
 * 이미 ?type= 이 붙은 주소와 다른 서버의 주소는 그대로 둔다
 */
function thumbnailSrcset(url, sizes) {
    if (!sizes || !/^https:\/\/video-phinf\.pstatic\.net\/[^?#]+$/.test(url)) return '';

    const src = YetiUtil.attrUrl(url);
    return ' srcset="' + src + '?type=w480 480w, ' + src + '?type=w640 640w, ' +
        src + '?type=w800 800w, ' + src + ' 1280w" sizes="' + sizes + '"';
}

// 작은 판을 못 받으면 원본으로. error 는 버블링하지 않아 캡처로 듣는다
document.addEventListener('error', function(e) {
    const img = e.target;
    if (img && img.tagName === 'IMG' && img.hasAttribute('srcset')) {
        img.removeAttribute('srcset');
        img.removeAttribute('sizes');
    }
}, true);

/*
  세로 클립은 잘라 채우지 않고 통째로 보인다(media-card.css 의 .is-portrait).
  치지직이 방향을 알려 주지 않아 받은 그림의 비율로 가른다. load 도 버블링하지 않아 캡처로 듣는다
*/
document.addEventListener('load', function(e) {
    const img = e.target;
    if (img && img.tagName === 'IMG' && img.closest('.clip-thumbnail')) {
        img.classList.toggle('is-portrait', img.naturalHeight > img.naturalWidth);
    }
}, true);

/** 썸네일 대체 자리. 19금이면 이유 표시 */
function thumbFallbackHtml(adult) {
    if (adult) {
        return '<div class="thumb-fallback" role="img" aria-label="연령 제한 콘텐츠 — 썸네일 비공개">' +
            '<span class="thumb-fallback-badge">19</span>' +
            '<span class="thumb-fallback-note">연령 제한</span>' +
            '</div>';
    }
    return '<div class="thumb-fallback" role="img" aria-label="썸네일 없음">' +
        '<span class="thumb-fallback-note">썸네일 없음</span>' +
        '</div>';
}

/** img 와 대체 자리 중 하나. sizes 는 화면에 놓이는 폭 — 주면 폭에 맞는 판을 받는다 */
function thumbnailOrFallback(url, alt, adult, sizes) {
    return thumbnailHtml(url, alt, sizes) || thumbFallbackHtml(adult);
}
