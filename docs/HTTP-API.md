# Local HTTP API v1

> Multi-model Runtime 0.2.9 preserves HTTP v1. Unsupported model operations return HTTP 501 / operation_not_supported. See [model capabilities and limitations](MODEL-SUPPORT.md). Older web clients may report outcomeUnknown for unfamiliar rejections; do not retry automatically.

[فارسی](HTTP-API.fa.md)

Base URL: `http://127.0.0.1:18765/api/v1/` (default port, configurable). Every API request requires `Authorization: Bearer <installation token>`. Obtain the token through authorized settings. Never put it in source, URL, logs or persistent browser storage.

| Method | Path | Body |
|---|---|---|
| GET | /weight | none |
| GET | /status | none |
| POST | /zero | none |
| POST | /tare | none |
| POST | /clear-tare | none |
| POST | /manual-tare | JSON integer grams 1–9990 |

For manual tare use Content-Type: application/json, e.g. `{"grams":250}`. A successful command returns `{"success":true}`; errors contain an errorCode. Never automatically retry a mutating command with uncertain outcome. Only explicit operator actions may mutate the scale.

Snapshot: status, isConnected, kilograms (number or null), stability, sampledAtUtc, isValid, isStable. Status values: Unknown, Valid, Disconnected, Stale, OutOfRange, ServiceMode, Invalid. Stability values: Unknown, Unstable, Stable. A valid numeric zero differs from null. Reject invalid or expired readings; the web sample uses a 400 ms freshness threshold. Re-read valid fresh and where required stable weight immediately before sale. Stability is a software estimate in the original Runtime; the multi-model Runtime uses the configured source (software or LSG hardware). Neither is metrological certification.

HTTP 401: authentication failed; 403: host/origin rejected; 409: busy/service mode; 429: rate limit; 503: disconnected; 504: timeout/unknown outcome. Browser apps must register exact trusted HTTPS origin; test browser local network permissions. Never disable browser security. Loopback is on the scale PC, not a remote cloud server. Do not expose the API to the Internet.

See [Web guide](WEB.md) and the JavaScript example in the developer ZIP.

## Support / خدمات و پشتیبانی

Tozin Sadr Engineering — شرکت مهندسی توزین صدر

021-91090644 | [sadrgroup.ir](https://sadrgroup.ir)
