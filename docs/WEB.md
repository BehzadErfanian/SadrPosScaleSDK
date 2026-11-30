# Web integration guide / راهنمای اتصال وب

Install the compatible SADR Windows Runtime on the scale PC. The browser runs on that PC; a remote cloud server cannot use its own localhost to access the scale. The API binds to 127.0.0.1, default port 18765. In Runtime settings obtain the authorized installation token and register the exact HTTPS origin (scheme + host + port, no path or wildcard). Serve the repository root through the trusted HTTPS application and navigate to samples/Sadr.PosScale.Web.Sample/index.html. The built-in Runtime page at http://127.0.0.1:18765/ is a separate local diagnostic UI. Never turn off browser security to overcome CORS or local-network permissions.

```javascript
import { SadrPosScaleClient } from './sadr-pos-scale.mjs';

const scale = new SadrPosScaleClient({
  port: 18765,
  token: operatorProvidedToken
});
const reading = await scale.getWeight();
if (SadrPosScaleClient.isFresh(reading) && reading.isStable) {
  console.log(reading.kilograms);
}
```

Acquire operatorProvidedToken from a protected interactive flow, not a hard-coded constant. Never put it in source, URL, persistent browser storage or logs. The complete sample demonstrates all public commands (zero, tare, clearTare, manualTare), a sequential 150 ms polling loop, fresh-reading expiration, disabled buttons during commands and safe error handling. Recheck the weight immediately before sale. Do not retry a mutation automatically if outcomeUnknown is true.

API routes, request body and response schema are documented in HTTP-API.md. GET reads do not mutate the device. POST manual-tare requires JSON with grams 1–9990. The other POST commands take no body. Errors carry an errorCode; 401 authentication, 403 host/origin rejection, 409 busy/service mode, 429 rate limit, 503 disconnected and 504 timeout/unknown outcome. Do not assume all failures mean the board did not execute a command.

Test without hardware using Node.js 20+:

```powershell
node .\samples\Sadr.PosScale.Web.Sample\test.mjs
```

Test browser permission/CORS and actual hardware independently. Do not expose or forward the loopback API to the Internet. Keep branding visible as described in the brand guide.

برای برنامه‌های وب، نمونه کامل HTML/JavaScript و مستندات HTTP در ریپو موجود است. کلید فقط در حافظه نگهداری شود؛ وزن نامعتبر یا قدیمی برای فروش قابل استفاده نیست. اتصال مرورگر به Runtime محلی است و نباید از طریق اینترنت منتشر شود.

Developer: Behzad Erfanian.

The sample files, DLL, installer and logo are distributed in the developer ZIP under [Releases](https://github.com/BehzadErfanian/SadrPosScaleSDK/releases), subject to authorization. Paths in this guide are relative to the extracted ZIP; some document names in the ZIP retain their PARTNER- prefix.

See [actual Runtime settings and web UI screenshots](VISUAL-GUIDE.md#local-web-interface).

## Support / خدمات و پشتیبانی

Tozin Sadr Engineering — شرکت مهندسی توزین صدر

021-91090644 | [sadrgroup.ir](https://sadrgroup.ir)
