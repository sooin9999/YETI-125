/* 홈 — 리뉴얼 안내 팝업. 한 브라우저에 한 번만, 정한 날까지만 띄운다.
   다른 소식에 다시 쓸 때는 index.jsp 의 문구와 아래 두 값을 바꾼다 */

$(document).ready(function() {
    const KEY = 'yeti-notice-renewal-2026';
    // 이 시각이 지나면 처음 온 사람에게도 뜨지 않는다 — 2027-01-15 0시(한국)
    const UNTIL = Date.parse('2027-01-15T00:00:00+09:00');

    if (Date.now() >= UNTIL) return;

    try {
        if (localStorage.getItem(KEY)) return;
        localStorage.setItem(KEY, 'seen');
    } catch (e) {
        // 기억할 수 없으면 올 때마다 뜬다 — 그럴 바엔 띄우지 않는다
        return;
    }

    YetiUtil.openModal('renewalModal');
    // 버튼이 아니라 상자에 — 버튼에 주면 열리자마자 포커스 테두리가 보인다. Tab 한 번이면 버튼
    document.querySelector('#renewalModal .modal-content').focus({ preventScroll: true });
});
