import { test } from 'node:test';
import assert from 'node:assert/strict';
import {
  definePlugin,
  buildPluginDocument,
  getPluginSdk,
  createMockBridge,
  PLUGIN_SURFACES,
} from '../dist/index.js';

test('definePlugin validates manifests, surfaces, commands, composerActions, and provides', () => {
  assert.deepEqual([...PLUGIN_SURFACES], ['panel', 'chat', 'sidebar', 'composer', 'command']);

  const manifest = definePlugin({
    id: 'focus-bar',
    name: 'Focus Bar',
    version: '1.0.0',
    surface: 'sidebar',
    html: '<div>Focus</div>',
    commands: [{ id: 'start', title: 'Start Focus', description: 'Begin a 25m sprint' }],
    composerActions: [{ id: 'insert-plan', label: 'Insert Plan', icon: 'target' }],
    provides: ['focus.timer'],
    requests: ['library.search', 'ui.composer', 'services.discover'],
  });
  assert.equal(manifest.id, 'focus-bar');
  assert.ok(Object.isFrozen(manifest));

  assert.throws(() => definePlugin({ id: 'Bad ID', name: 'X', html: '<p>x</p>' }), /lowercase/);
  assert.throws(() => definePlugin({ id: 'ok', name: 'X', html: '<p>x</p>', version: 'nope' }), /semver/);
  assert.throws(() => definePlugin({ id: 'ok', name: 'X', html: '<p>x</p>', surface: 'desktop' }), /surface/);
});

test('buildPluginDocument safely escapes closing style/script tags and returns validated manifest', () => {
  const doc = buildPluginDocument({
    manifest: { id: 'snippet', name: 'Snippet', surface: 'composer' },
    bodyHtml: '<main>Hi</main>',
    css: 'body { color: red; }</style><script>bad()</script>',
    script: 'const x = "</script>";',
  });
  assert.match(doc.html, /<\\\/style/);
  assert.match(doc.html, /<\\\/script/);
  assert.match(doc.html, /<main>Hi<\/main>/);
});

test('getPluginSdk enforces grants, persists typed state, discovers services, and handles host events', async () => {
  const actions = [];
  const mock = createMockBridge({
    initialState: { count: 1 },
    grants: ['library.search', 'ui.composer', 'ui.notify', 'services.discover'],
    handlers: {
      'library.search': ({ query }) => [{ id: 'n1', kind: 'note', title: 'Found', snippet: String(query) }],
      'ui.composer': (args) => { actions.push({ op: 'composer', ...args }); },
      'ui.notify': (args) => { actions.push({ op: 'notify', ...args }); },
    },
    services: {
      capabilities: ['library.search', 'services.discover'],
      services: [{ id: 'focus.timer', pluginId: 'focus-bar', pluginName: 'Focus Bar' }],
    },
  });

  const sdk = getPluginSdk(mock);
  assert.deepEqual(await sdk.getState(), { count: 1 });
  await sdk.setState({ count: 2 });
  assert.deepEqual(await sdk.getState(), { count: 2 });

  const hits = await sdk.invoke('library.search', { query: 'sprint' });
  assert.equal(hits[0].snippet, 'sprint');

  await assert.rejects(() => sdk.invoke('notes.create', { title: 'No grant' }), /no grant/);

  const discovered = await sdk.discover();
  assert.equal(discovered.services[0].id, 'focus.timer');

  await sdk.ui.insertComposer('Hello from plugin');
  await sdk.ui.notify('Done', 'ok');
  assert.equal(actions.length, 2);

  const received = [];
  const off = sdk.onEvent((ev) => received.push(ev));
  mock.emitHostEvent({ type: 'command', commandId: 'start', query: 'focus' });
  off();
  mock.emitHostEvent({ type: 'command', commandId: 'ignored' });
  assert.deepEqual(received, [{ type: 'command', commandId: 'start', query: 'focus' }]);
});
