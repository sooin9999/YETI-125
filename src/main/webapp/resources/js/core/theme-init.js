/**
 * 첫 페인트 전 테마 확정. <head> 에서 동기 로드.
 * 다른 스크립트는 </body> 앞이라 첫 페인트 뒤에 실행돼 이 일을 못 맡는다
 */
(function () {
    'use strict';

    var KEY = 'yeti-theme';
    var root = document.documentElement;

    // 모드(선택값: system|light|dark)와 테마(실제 색: light|dark)는 다르다.
    // 버튼 아이콘은 모드를, <html> 은 테마를 따른다
    var MODES = ['system', 'light', 'dark'];

    // 저장값이 없으면 시스템을 따른다. 옛 light/dark 값도 유효
    function storedMode() {
        try {
            var v = localStorage.getItem(KEY);
            return (v === 'dark' || v === 'light') ? v : 'system';
        } catch (e) {
            // 사파리 프라이빗 모드 등에서 localStorage 접근이 막힐 수 있음
            return 'system';
        }
    }

    function systemPrefersDark() {
        return !!(window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches);
    }

    function resolve(mode) {
        return mode === 'system' ? (systemPrefersDark() ? 'dark' : 'light') : mode;
    }

    // 버튼 title 은 다음 상태를 안내
    var NEXT_HINT = {
        system: '시스템 설정 따르기',
        light:  '라이트 모드로 전환',
        dark:   '다크 모드로 전환'
    };
    var MODE_LABEL = {
        system: '시스템 설정',
        light:  '라이트 모드',
        dark:   '다크 모드'
    };

    function nextMode(mode) {
        return MODES[(MODES.indexOf(mode) + 1) % MODES.length];
    }

    function apply(mode) {
        var theme = resolve(mode);
        root.setAttribute('data-theme', theme);

        // 주소 표시줄 색도 칠해진 테마를 따른다 — 태그의 media 는 OS 설정만 본다.
        // 두 태그에 같은 색을 넣으면 어느 쪽이 뽑혀도 맞는다
        var bars = document.querySelectorAll('meta[name="theme-color"]');
        for (var i = 0; i < bars.length; i++) {
            bars[i].setAttribute('content', theme === 'dark' ? '#171c2e' : '#ffffff');
        }

        // <head> 첫 호출에는 버튼이 없다 — DOMContentLoaded 에서 재호출
        var btn = document.getElementById('themeToggle');
        if (btn) {
            btn.setAttribute('data-mode', mode);
            btn.setAttribute('aria-label', '테마: ' + MODE_LABEL[mode]);
            btn.setAttribute('title', NEXT_HINT[nextMode(mode)]);
        }
    }

    // 첫 페인트 전 확정
    apply(storedMode());

    // 사용자가 바꿀 때 — 요소별 transition 을 끄고(common.css .theme-switching)
    // 지원하면 화면 전체를 한 장으로 교차 페이드한다
    var reduceMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)');
    function switchTo(mode) {
        function run() {
            root.classList.add('theme-switching');
            apply(mode);
            void getComputedStyle(root).color;   // 새 색을 transition 없이 확정
            requestAnimationFrame(function () {
                requestAnimationFrame(function () { root.classList.remove('theme-switching'); });
            });
        }
        if (document.startViewTransition && !(reduceMotion && reduceMotion.matches)) {
            document.startViewTransition(run);
        } else {
            run();
        }
    }

    window.YetiTheme = {
        // 현재 칠해진 색
        get: function () {
            return root.getAttribute('data-theme') || 'light';
        },
        // 사용자가 고른 모드
        getMode: function () {
            return storedMode();
        },
        set: function (mode) {
            if (MODES.indexOf(mode) === -1) return;
            try {
                // system 은 저장값 없음으로 표현 — 지워야 OS 를 따라간다
                if (mode === 'system') localStorage.removeItem(KEY);
                else localStorage.setItem(KEY, mode);
            } catch (e) {}
            switchTo(mode);
        },
        // 시스템 → 라이트 → 다크 → 시스템
        toggle: function () {
            this.set(nextMode(storedMode()));
        }
    };

    // system 모드에서는 OS 설정 변경을 따라간다
    if (window.matchMedia) {
        var mq = window.matchMedia('(prefers-color-scheme: dark)');
        var onChange = function () {
            if (storedMode() === 'system') switchTo('system');
        };
        if (mq.addEventListener) mq.addEventListener('change', onChange);
        else if (mq.addListener) mq.addListener(onChange);
    }

    document.addEventListener('DOMContentLoaded', function () {
        // 초기 렌더 흔들림 방지로 transition 억제
        document.body.classList.add('preload');
        setTimeout(function () {
            document.body.classList.remove('preload');
        }, 100);

        var btn = document.getElementById('themeToggle');
        if (btn) {
            apply(storedMode());
            btn.addEventListener('click', function () {
                window.YetiTheme.toggle();
            });
        }
    });
})();
