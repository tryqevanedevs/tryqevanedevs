import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { canonical, digest } from '@qevane/core';
import { buildCapsule } from '@qevane/protocol';
import { verifyCapsule } from '@qevane/verifier';

const read = file => JSON.parse(readFileSync(new URL('../' + file, import.meta.url), 'utf8'));
const manifest = read('baseline.json');
const observation = read('examples/observation.json');
const reference = read('examples/capsule.json');
const expected = manifest.fixture.expectedDigest;

test('pinned Protocol generates the checked-in synthetic capsule', () => {
  const generated = buildCapsule(observation, { source: 'synthetic-fixture' });
  assert.deepEqual(generated, reference);
  assert.equal(generated.integrity, expected);
});

test('pinned Core independently re-serializes the reference', () => {
  assert.equal(digest(reference.payload), expected);
  assert.equal(JSON.parse(canonical(reference.payload)).block.number, 42);
});

test('pinned Verifier checks digest but does not authenticate chain state', () => {
  const result = verifyCapsule(reference, expected);
  assert.equal(result.schemaValid, true);
  assert.equal(result.integrityValid, true);
  assert.equal(result.expectedDigestMatches, true);
  assert.equal(result.chainAuthenticated, false);
});

test('payload tamper is detected; rehashing does not match trusted digest', () => {
  const changed = structuredClone(reference);
  changed.payload.state.gasUsed += 1;
  assert.equal(verifyCapsule(changed, expected).integrityValid, false);
  changed.integrity = digest(changed.payload);
  const result = verifyCapsule(changed, expected);
  assert.equal(result.integrityValid, true);
  assert.equal(result.expectedDigestMatches, false);
  assert.equal(result.chainAuthenticated, false);
});
