# Web and JavaScript integration — 0.1.5

> With Runtime 0.2.9, HTTP settings and API token are on the Web tab. See [installation](INSTALL.md) and [model capabilities](MODEL-SUPPORT.md). Unsupported commands return HTTP 501 / operation_not_supported; the old web client may report outcomeUnknown. Never retry automatically. Screenshots are historical 0.1.5.

[فارسی](WEB.fa.md) · [Installation](INSTALL.md) · [HTTP API reference](HTTP-API.md)

Runtime runs on the Windows PC physically connected to the scale. JavaScript in the user's browser reaches that PC's local API. The localhost of a remote server is not the customer's scale PC.

## 1. Test the built-in local UI

Choose Open web UI from the tray or open http://127.0.0.1:18765/ (configured port). Obtain the 64-hex-character installation token using the Copy API token button in elevated Service settings. Enter it interactively and check weight, connection, stability and ordinary commands on lab hardware.

![Default local web address](images/v0.1.5/09-local-web-address.png)

*Default local web address.*

![Built-in web interface connected to the scale](images/v0.1.5/10-local-web-ui.png)

*Built-in web interface connected to the scale.*


## 2. Test your independent HTTPS application

Register the exact HTTPS origin in Service settings, one per line, for example https://pos.example.com:8443. No path, trailing slash or wildcard. Saving restarts an active service. Serve the repository root (or preserve the folder hierarchy) from a trusted HTTPS server and open samples/Sadr.PosScale.Web.Sample/index.html. Include assets/brand/SadrLogo.png. Do not use file://. Test browser local-network permissions and CORS in the target environment; do not disable browser security.

![HTTP port, allowed HTTPS origins and Copy API token in settings](images/v0.1.5/06-runtime-settings.png)

*HTTP port, allowed HTTPS origins and Copy API token in settings.*


## 3. JavaScript module example

```javascript
import { SadrPosScaleClient } from './sadr-pos-scale.mjs';

const client = new SadrPosScaleClient({
  port: 18765,
  token: operatorProvidedToken // Obtain interactively; never hard-code
});

async function readWeight() {
  const r = await client.getWeight();
  return SadrPosScaleClient.isFresh(r) ? r.kilograms : null;
}
```

operatorProvidedToken represents an authorized interactive input, not a predefined global. Call readWeight() from an async UI event or sequential polling loop. For sale, also check isStable where required and re-read immediately before use. The example isFresh checks validity, connection and age from -100 ms inclusive to less than 400 ms. Invalid weight is null, not zero.

Methods: getWeight(), getStatus(), zero(), tare(), clearTare(), manualTare(grams). The complete sample uses sequential polling, expiry checks, shared command gating and error handling. ScaleApiError exposes code, status and outcomeUnknown. Never automatically retry an uncertain command. Commands require explicit operator action.

## 4. Read-only PowerShell API test

Use the configured port. This GET request does not send a mutating command; the credential is handled in temporary process memory, not command history:

```powershell
$secret = Read-Host "API token" -AsSecureString
$token = [System.Net.NetworkCredential]::new("", $secret).Password
$headers = @{ Authorization = "Bearer $token" }
try { Invoke-RestMethod -Uri "http://127.0.0.1:18765/api/v1/weight" -Headers $headers -Method Get }
finally { Remove-Variable token,headers,secret -ErrorAction SilentlyContinue }
```

If this works while the browser fails, investigate Origin/CORS/local-network permission, not the serial protocol. Never disclose the token.

## 5. Contract and testing

The API binds only to 127.0.0.1; no Internet/LAN exposure. Use the exact Host, Bearer authorization and documented paths. No calibration, raw serial operations or weight overrides are available. See [HTTP API](HTTP-API.md) for routes, response fields and errors. Keep tokens out of source, logs, URLs and persistent browser storage.

From extracted package root using Node.js 20+:

```powershell
node samples/Sadr.PosScale.Web.Sample/test.mjs
```

This mock test does not use a physical scale. Browser permissions and actual hardware require independent validation. See [Troubleshooting](TROUBLESHOOTING.md) and [FAQ](FAQ.md).

---
Tozin Sadr Engineering | شرکت مهندسی توزین صدر — 021-91090644 — [sadrgroup.ir](https://sadrgroup.ir)
