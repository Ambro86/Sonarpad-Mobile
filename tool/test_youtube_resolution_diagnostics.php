<?php
// Exercise diagnostics without network requests or executing endpoint entry points.
declare(strict_types=1);

foreach (['yt' => 'youtube_resolve.php', 'ytm' => 'youtube_music_resolve.php'] as $prefix => $file) {
    $source = file_get_contents(__DIR__ . '/../server/' . $file);
    $tokens = token_get_all($source);
    $name = $prefix . '_diag_player';
    for ($i = 0; $i < count($tokens); $i++) {
        if (!is_array($tokens[$i]) || $tokens[$i][0] !== T_FUNCTION) { continue; }
        $j = $i + 1;
        while (is_array($tokens[$j]) && $tokens[$j][0] === T_WHITESPACE) { $j++; }
        if (!is_array($tokens[$j]) || $tokens[$j][1] !== $name) { continue; }
        $function = '';
        $depth = 0;
        $started = false;
        do {
            $token = $tokens[$i];
            $function .= is_array($token) ? $token[1] : $token;
            if ($token === '{') { $started = true; $depth++; }
            if ($token === '}') { $depth--; }
            $i++;
        } while ($i < count($tokens) && (!$started || $depth > 0));
        eval($function);
        break;
    }
    $payload = ['videoId' => 'abcdefghijk', 'context' => ['client' => [
        'clientName' => 'ANDROID', 'clientVersion' => 'test', 'visitorData' => 'private-visitor',
    ]], 'serviceIntegrityDimensions' => ['poToken' => 'private-po-token']];
    $body = json_encode(['playabilityStatus' => ['status' => 'OK'], 'streamingData' => [
        'formats' => [['itag' => 18, 'url' => 'https://example.test?sig=private-signature']],
        'adaptiveFormats' => [['itag' => 140, 'signatureCipher' => 'private-cipher']],
    ]]);
    $json = json_encode($payload);
    $ch = curl_init('https://example.test');
    $_SERVER['HTTP_X_SONARPAD_RESOLVE_ATTEMPT'] = '';
    $name('https://www.youtube.com/youtubei/v1/player', $payload, $json, [], $ch, $body);
    if (isset($GLOBALS[$prefix . '_resolve_diagnostics'])) {
        throw new RuntimeException('Diagnostics must be opt-in');
    }
    $_SERVER['HTTP_X_SONARPAD_RESOLVE_ATTEMPT'] = '12345678-1234-1234-1234-123456789abc';
    $name('https://www.youtube.com/youtubei/v1/player', $payload, $json,
        ['User-Agent: test-user-agent'], $ch, $body);
    $records = $GLOBALS[$prefix . '_resolve_diagnostics'];
    if (count($records) !== 1 || $records[0]['response']['formats_with_url'] !== 1
        || $records[0]['response']['formats_with_cipher'] !== 1
        || $records[0]['request']['request_body_sha256'] !== hash('sha256', $json)
        || $records[0]['parent_attempt_id'] !== $_SERVER['HTTP_X_SONARPAD_RESOLVE_ATTEMPT']) {
        throw new RuntimeException('Incorrect outbound correlation or format summary');
    }
    if (str_contains(json_encode($records), 'private-')) {
        throw new RuntimeException('Sensitive values leaked into diagnostics');
    }
    curl_close($ch);
}
echo "PHP resolution diagnostics: passed\n";
