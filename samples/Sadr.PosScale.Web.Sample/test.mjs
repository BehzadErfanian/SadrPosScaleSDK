import assert from 'node:assert/strict';
import { SadrPosScaleClient, ScaleApiError } from './sadr-pos-scale.mjs';

const token = 'a'.repeat(64);
const calls = [];
let next = () => ({ status: 'Valid', isConnected: true, kilograms: 0,
  stability: 'Stable', sampledAtUtc: new Date().toISOString(), isValid: true, isStable: true });
const client = new SadrPosScaleClient({token, fetchImpl: async (url, options) => {
  calls.push({url, options});
  const value = await next();
  return new Response(JSON.stringify(value.body ?? value), {status: value.httpStatus ?? 200});
}});
assert.throws(() => new SadrPosScaleClient({token:'bad'}), TypeError);
assert.throws(() => new SadrPosScaleClient({token,port:0}), TypeError);
assert.equal((await client.getWeight()).kilograms, 0);
assert.equal(calls.at(-1).url, 'http://127.0.0.1:18765/api/v1/weight');
assert.equal(calls.at(-1).options.headers.Authorization, 'Bearer ' + token);
assert.equal(calls.at(-1).options.credentials, 'omit');
assert.equal(calls.at(-1).options.redirect, 'error');
const valid = await client.getStatus();
assert.equal(valid.isStable, true);
assert.equal(SadrPosScaleClient.isFresh(valid, Date.parse(valid.sampledAtUtc) + 400), false);
next = () => ({...valid, sampledAtUtc: new Date(Date.now()-1000).toISOString()});
assert.equal((await client.getWeight()).kilograms, null);
next = () => ({...valid, isValid:false, status:'ServiceMode'});
assert.equal((await client.getWeight()).isStable, false);
assert.equal((await client.getWeight()).kilograms, null);
next = () => ({...valid, isConnected:false, status:'Disconnected'});
assert.equal((await client.getWeight()).isValid, false);
next = () => ({success:true});
for (const [method, path] of [['zero','zero'],['tare','tare'],['clearTare','clear-tare']]) {
  await client[method]();
  assert.equal(calls.at(-1).url.split('/').at(-1), path);
  assert.equal(calls.at(-1).options.method, 'POST');
  assert.equal(calls.at(-1).options.body, undefined);
}
await client.manualTare(250);
assert.equal(calls.at(-1).options.body, '{"grams":250}');
assert.equal(calls.at(-1).options.headers['Content-Type'], 'application/json');
const count = calls.length;
for (const n of [0,9991,1.2,'250',NaN]) await assert.rejects(client.manualTare(n), TypeError);
assert.equal(calls.length, count);
assert.equal(typeof client.calibrate, 'undefined');
next = () => ({httpStatus:409,body:{success:false,errorCode:'service_mode'}});
await assert.rejects(client.zero(), e => e instanceof ScaleApiError && !e.outcomeUnknown && e.status===409);
next = () => ({httpStatus:504,body:{success:false,errorCode:'command_outcome_unknown'}});
await assert.rejects(client.zero(), e => e.outcomeUnknown && e.code==='command_outcome_unknown');
next = () => { throw new Error('network'); };
const before = calls.length;
await assert.rejects(client.tare(), e => e.outcomeUnknown && e.code==='network_error');
assert.equal(calls.length, before+1);
let finish;
next = () => new Promise(resolve => { finish = resolve; });
const pending = client.zero();
await assert.rejects(client.tare(), e => e.code==='client_busy');
finish({success:true});
await pending;
console.log('PASS: public HTTP client contract, freshness, commands and error handling');
