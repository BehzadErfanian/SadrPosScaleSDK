import { SadrPosScaleClient } from './sadr-pos-scale.mjs';

const $ = id => document.getElementById(id);
const buttons = [...document.querySelectorAll('[data-op]')];
let client = null, generation = 0, timer, expiry, reading = null, busy = false, polling = false;

function controls() {
  $('connect').disabled = !!client || busy;
  $('disconnect').disabled = !client || busy;
  buttons.forEach(b => b.disabled = !client || busy || polling || document.hidden ||
    !SadrPosScaleClient.isFresh(reading));
}
function clear(state = 'وزن معتبر در دسترس نیست') {
  clearTimeout(expiry);
  reading = null;
  $('weight').textContent = '--.--- kg';
  $('state').textContent = state;
  controls();
}
function render(r) {
  clearTimeout(expiry);
  if (document.hidden || !SadrPosScaleClient.isFresh(r)) {
    clear(r.isConnected ? 'متصل؛ وزن معتبر در دسترس نیست (' + r.status + ')' : 'ترازو متصل نیست');
    return;
  }
  reading = r;
  $('weight').textContent = r.kilograms.toFixed(3) + ' kg';
  $('state').textContent = r.isStable ? 'متصل؛ پایدار' : 'متصل؛ ناپایدار';
  const age = Date.now() - Date.parse(r.sampledAtUtc);
  expiry = setTimeout(() => clear('وزن قدیمی است'), Math.min(400, 400 - age));
  controls();
}
async function poll(g) {
  if (g !== generation || !client) return;
  if (!busy && !polling && !document.hidden) {
    polling = true;
    controls();
    try {
      const r = await client.getWeight();
      if (g === generation) render(r);
    } catch (e) {
      if (g === generation) clear('خطای ارتباط: ' + (e.code || 'network_error'));
    } finally { polling = false; controls(); }
  }
  if (g === generation && client) timer = setTimeout(() => poll(g), 150);
}
$('connect').onclick = () => {
  try {
    client = new SadrPosScaleClient({ port: Number($('port').value), token: $('token').value.trim() });
    $('token').value = '';
    $('message').textContent = '';
    clear('در انتظار دریافت وزن');
    poll(++generation);
  } catch { $('message').textContent = 'پورت و کلید اتصال را بررسی کنید.'; }
};
$('disconnect').onclick = () => {
  if (busy) return;
  ++generation; clearTimeout(timer); client = null;
  clear('قطع اتصال'); $('message').textContent = '';
};
buttons.forEach(b => b.onclick = async () => {
  if (!client || busy || polling || document.hidden || !SadrPosScaleClient.isFresh(reading)) return;
  const operation = b.dataset.op;
  const grams = Number($('grams').value);
  if (operation === 'manualTare' && (!Number.isInteger(grams) || grams < 1 || grams > 9990)) {
    $('message').textContent = 'مقدار صحیح بین ۱ تا ۹۹۹۰ گرم وارد کنید.'; return;
  }
  busy = true; const g = ++generation; clearTimeout(timer); clear();
  $('message').textContent = 'در حال ارسال فرمان...';
  try {
    if (operation === 'manualTare') await client.manualTare(grams);
    else await client[operation]();
    $('message').textContent = 'فرمان توسط ترازو تأیید شد.';
  } catch (e) {
    $('message').textContent = e.outcomeUnknown
      ? 'نتیجه فرمان نامشخص است؛ قبل از تکرار وضعیت ترازو را بررسی کنید.'
      : 'فرمان انجام نشد: ' + (e.code || 'invalid_request');
  } finally { busy = false; controls(); poll(g); }
});
document.addEventListener('visibilitychange', () => { if (document.hidden) clear(); });
controls();
