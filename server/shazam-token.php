<?php
declare(strict_types=1);

// Install the dedicated Media Services key outside the web root.
header('Content-Type: application/json');
header('Cache-Control: no-store');
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Allow: POST');
    http_response_code(405);
    exit;
}

function base64url(string $bytes): string {
    return rtrim(strtr(base64_encode($bytes), '+/', '-_'), '=');
}

// OpenSSL returns DER. ES256 JWTs store two unsigned, 32-byte integers.
function jwtSignature(string $der): string {
    if (strlen($der) < 8 || ord($der[0]) !== 0x30 || ord($der[1]) !== strlen($der) - 2) {
        throw new RuntimeException('Invalid signature');
    }
    $offset = 2;
    $raw = '';
    for ($i = 0; $i < 2; ++$i) {
        if (substr($der, $offset++, 1) !== "\x02") throw new RuntimeException('Invalid integer');
        $len = ord($der[$offset++]);
        $integer = ltrim(substr($der, $offset, $len), "\x00");
        if ($len === 0 || strlen($integer) > 32) throw new RuntimeException('Invalid size');
        $raw .= str_pad($integer, 32, "\x00", STR_PAD_LEFT);
        $offset += $len;
    }
    if ($offset !== strlen($der)) throw new RuntimeException('Invalid length');
    return $raw;
}

try {
    require_once __DIR__ . '/api/comune.php';
    authorize();
    $directory = dirname(__DIR__) . '/private/sonarpad-shazam';
    $now = time();
    $db = new PDO('sqlite:' . $directory . '/requests.sqlite');
    $db->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $db->exec('PRAGMA busy_timeout=2000');
    $db->exec('CREATE TABLE IF NOT EXISTS requests (client TEXT PRIMARY KEY, bucket INTEGER, hits INTEGER)');
    $db->exec('BEGIN IMMEDIATE');
    $bucket = intdiv($now, 600);
    $cleanup = $db->prepare('DELETE FROM requests WHERE bucket < ?');
    $cleanup->execute([$bucket]);
    $client = hash('sha256', $bucket . ':' . ($_SERVER['REMOTE_ADDR'] ?? ''));
    $hit = $db->prepare('INSERT INTO requests VALUES (?, ?, 1) ON CONFLICT(client) DO UPDATE SET hits=hits+1');
    $hit->execute([$client, $bucket]);
    $count = $db->prepare('SELECT hits FROM requests WHERE client=?');
    $count->execute([$client]);
    $hits = (int)$count->fetchColumn();
    $db->exec('COMMIT');
    if ($hits > 30) {
        header('Retry-After: ' . (600 - $now % 600));
        http_response_code(429);
        exit;
    }
    $key = openssl_pkey_get_private('file://' . $directory . '/AuthKey_796M433M57.p8');
    if ($key === false) throw new RuntimeException('Missing key');
    $header = base64url(json_encode(['alg'=>'ES256', 'kid'=>'796M433M57'], JSON_THROW_ON_ERROR));
    $claims = base64url(json_encode(['iss'=>'34556HC6RF', 'iat'=>$now - 30, 'exp'=>$now + 600], JSON_THROW_ON_ERROR));
    $message = $header . '.' . $claims;
    if (!openssl_sign($message, $signature, $key, OPENSSL_ALGO_SHA256)) throw new RuntimeException('Signing failed');
    echo json_encode(['token'=>$message . '.' . base64url(jwtSignature($signature))], JSON_THROW_ON_ERROR);
} catch (ApiError $e) {
    respond(['error' => $e->errorCode], $e->status);
} catch (Throwable $e) {
    http_response_code(503);
    echo '{"error":"unavailable"}';
}
