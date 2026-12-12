import 'dart:convert';

String la7EpisodeScript(Uri page) =>
    '($_startLa7Episode)(${jsonEncode(page.toString())})';

const _startLa7Episode = r'''function startLa7Episode(page) {
    // Match the episode selected in Sonarpad even if the site adds tracking parameters.
    const expected = new URL(page);
    const onEpisode = () => location.origin === expected.origin && location.pathname === expected.pathname;
    const sessionKey = 'sonarpad.la7.autoplay:' + expected.pathname;
    if (!onEpisode()) return;

    if (document.__sonarpadLa7Episode === page) return;
    document.__sonarpadLa7Episode = page;
    const label = button => (button.getAttribute('aria-label') || button.title || button.textContent).trim().toLowerCase();
    const isPlay = text => ['play video', 'play', 'riproduci video', 'riproduci'].includes(text);
    const mediaPlayer = () => document.querySelector('main video')?.parentElement
        || document.querySelector('main .aspect-video');
    const clicked = new WeakMap();
    const playback = window.SonarpadLa7Playback;
    const report = (event, v = document.querySelector('main video')) => {
        if (!playback || !onEpisode()) return;
        const state = v ? ' ready=' + v.readyState + ' network=' + v.networkState
            + ' paused=' + Number(v.paused) + ' time=' + Math.floor(v.currentTime || 0)
            + ' error=' + (v.error?.code || 0) : '';
        playback.postMessage(event + state);
    };
    if (playback) {
        report('script');
        // Capture events even when LA7 replaces the video after an advert.
        for (const type of ['loadstart', 'loadedmetadata', 'canplay', 'playing',
                'pause', 'waiting', 'stalled', 'encrypted', 'waitingforkey', 'error', 'ended']) {
            document.addEventListener(type, event => {
                if (event.target === document.querySelector('main video')) report(type, event.target);
            }, true);
        }
    }
    let errorSince;
    let declinedButton;
    let firstTime;
    let playingDone = false;
    try { playingDone = sessionStorage.getItem(sessionKey) === 'done'; }
    catch { report('storage-error'); }
    let consentDeadline = Date.now() + 15000;
    const stop = () => {
        clearInterval(timer);
        document.removeEventListener('click', manualAction, true);
        window.removeEventListener('pagehide', stop);
    };
    function finish() {
        playingDone = true;
        consentDeadline = Date.now() + 15000;
        try { sessionStorage.setItem(sessionKey, 'done'); }
        catch { report('storage-error'); }
    }
    function manualAction(event) {
        const button = event.target.closest?.('button,[role="button"]');
        if (event.isTrusted && button && mediaPlayer()?.contains(button)) {
            report('manual');
            finish();
        }
    }
    const deadline = Date.now() + 180000;
    let nextCheck = Date.now() + 5000;
    const timer = setInterval(() => {
        if (!onEpisode()) return stop();
        if (Date.now() > deadline) {
            report('timeout');
            return stop();
        }
        if (playback && !playingDone && Date.now() >= nextCheck) {
            report(!mediaPlayer() ? 'no-player' : document.querySelector('main video') ? 'slow' : 'no-video');
            nextCheck = Date.now() + 15000;
        }
        // The confirmation in Sonarpad explicitly offers LA7's no-consent choice.
        const decline = document.querySelector('#btn_donotaccept');
        // The site's dedicated rejection control has the same ID in every language.
        if (decline?.getClientRects().length) {
            if (declinedButton !== decline) {
                declinedButton = decline;
                report('decline');
                decline.click();
            }
            if (playingDone && Date.now() > consentDeadline) stop();
            return;
        }
        const player = mediaPlayer();
        const video = player?.querySelector('video');
        if (playback) {
            // LA7 can replace the video element with its own error message.
            const code = video?.error?.code;
            const main = document.querySelector('main') || document.body;
            const failed = /impossibile\s+caricare\s+(?:il\s+)?video/i.test(main?.innerText);
            if (failed || [2, 3, 4].includes(code)) {
                if (errorSince === undefined) {
                    errorSince = Date.now();
                    report(failed ? 'player-error' : 'error', video);
                }
                if (Date.now() - errorSince >= 1200) {
                    stop();
                    playback.postMessage(failed ? 'player' : 'media-' + code);
                }
                return;
            }
            if (errorSince !== undefined) report('recovered');
            errorSince = undefined;
        }
        if (playingDone) {
            if ((!playback && declinedButton) || Date.now() > consentDeadline) stop();
            return;
        }
        if (!player) return;
        if (video && !video.paused && video.readyState >= 3) {
            if (firstTime === undefined) firstTime = video.currentTime;
            if (video.currentTime - firstTime >= 2) {
                report('progress', video);
                return finish();
            }
        } else {
            firstTime = undefined;
        }
        for (const button of player.querySelectorAll('button,[role="button"]')) {
            const text = label(button);
            if (!isPlay(text) || button.matches(':disabled,[aria-disabled="true"]')) continue;
            if (clicked.get(button) === text) continue;
            const rect = button.getBoundingClientRect();
            const top = document.elementFromPoint(rect.x + rect.width / 2, rect.y + rect.height / 2);
            if (!top || !button.contains(top)) continue;
            clicked.set(button, text);
            report('autoplay');
            button.click();
            break;
        }
    }, 300);
    document.addEventListener('click', manualAction, true);
    window.addEventListener('pagehide', stop, {once: true});
}''';
