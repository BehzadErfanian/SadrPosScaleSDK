/** Public SADR POS Scale HTTP v1 client. No direct hardware access. */
export class ScaleApiError extends Error {
  constructor(code, status = null, outcomeUnknown = false) {
    super(code);
    this.name = 'ScaleApiError';
    this.code = code;
    this.status = status;
    this.outcomeUnknown = outcomeUnknown;
  }
}

export class SadrPosScaleClient {
  #base;
  #token;
  #fetch;
  #busy = false;

  /** Keep the installation token in memory; never put it in a URL or storage. */
  constructor({ port = 18765, token, fetchImpl = globalThis.fetch } = {}) {
    if (!Number.isInteger(port) || port < 1 || port > 65535)
      throw new TypeError('Invalid local port');
    if (typeof token !== 'string' || !/^[0-9a-fA-F]{64}$/.test(token))
      throw new TypeError('A 64-character installation token is required');
    if (typeof fetchImpl !== 'function') throw new TypeError('Fetch is required');
    this.#base = 'http://127.0.0.1:' + port + '/api/v1/';
    this.#token = token;
    this.#fetch = fetchImpl;
  }

  /** Get a current snapshot; disconnected/invalid readings have no numeric weight. */
  async getWeight() { return this.#read('weight'); }
  async getStatus() { return this.#read('status'); }
  async zero() { return this.#command('zero'); }
  async tare() { return this.#command('tare'); }
  async clearTare() { return this.#command('clear-tare'); }
  async manualTare(grams) {
    if (!Number.isInteger(grams) || grams < 1 || grams > 9990)
      throw new TypeError('Manual tare requires an integer from 1 to 9990 grams');
    return this.#command('manual-tare', { grams });
  }

  /** A snapshot must be checked again at the moment of use, not cached for sales. */
  static isFresh(reading, now = Date.now()) {
    const age = now - Date.parse(reading?.sampledAtUtc);
    return reading?.isValid === true && reading.isConnected === true &&
      reading.status === 'Valid' && Number.isFinite(reading.kilograms) &&
      Number.isFinite(age) && age >= -100 && age < 400;
  }

  async #read(path) {
    const r = await this.#request(path, 'GET', undefined, 600);
    if (!r || typeof r !== 'object' || typeof r.isConnected !== 'boolean' ||
        typeof r.isValid !== 'boolean' || typeof r.isStable !== 'boolean' ||
        typeof r.status !== 'string' || typeof r.stability !== 'string')
      throw new ScaleApiError('invalid_response');
    // Never return a stale, inconsistent or invalid numeric reading.
    if (!SadrPosScaleClient.isFresh(r)) {
      return Object.freeze({ ...r, status: r.isValid ? 'Stale' : r.status,
        kilograms: null, stability: 'Unknown', isValid: false, isStable: false });
    }
    return Object.freeze({ ...r, isStable: r.isStable && r.stability === 'Stable' });
  }

  async #command(path, body) {
    if (this.#busy) throw new ScaleApiError('client_busy');
    this.#busy = true;
    try {
      const result = await this.#request(path, 'POST', body, 2500);
      if (result?.success !== true) throw new ScaleApiError('invalid_response', null, true);
      return Object.freeze({ success: true });
    } finally { this.#busy = false; }
  }

  async #request(path, method, body, timeout) {
    const controller = new AbortController();
    const timer = setTimeout(() => controller.abort(), timeout);
    const mutating = method === 'POST';
    try {
      const headers = { Authorization: 'Bearer ' + this.#token };
      if (body !== undefined) headers['Content-Type'] = 'application/json';
      const response = await this.#fetch(this.#base + path, {
        method, headers, cache: 'no-store', credentials: 'omit',
        redirect: 'error', signal: controller.signal,
        ...(body === undefined ? {} : { body: JSON.stringify(body) })
      });
      let json;
      try { json = await response.json(); }
      catch { throw new ScaleApiError('invalid_response', response.status, mutating); }
      if (!response.ok) {
        const code = typeof json?.errorCode === 'string' ? json.errorCode : 'http_error';
        const knownRejection = ['unauthorized','host_forbidden','origin_forbidden',
          'preflight_forbidden','rate_limited','invalid_request','json_required',
          'method_not_allowed','not_found','service_mode','busy','disconnected'].includes(code);
        throw new ScaleApiError(code, response.status, mutating && !knownRejection);
      }
      return json;
    } catch (error) {
      if (error instanceof ScaleApiError) throw error;
      throw new ScaleApiError(controller.signal.aborted ? 'request_timeout' : 'network_error',
        null, mutating);
    } finally { clearTimeout(timer); }
  }
}
