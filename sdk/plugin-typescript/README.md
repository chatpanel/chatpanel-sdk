# `@chatpanel/plugin-sdk`

Typed TypeScript SDK for authoring sandboxed ChatPanel plugins across `panel`, `chat`, `sidebar`, `composer`, and `command` surfaces.

## Usage

```ts
import { definePlugin, buildPluginDocument, getPluginSdk } from '@chatpanel/plugin-sdk';

const manifest = buildPluginDocument({
  manifest: {
    id: 'focus-helper',
    name: 'Focus Helper',
    version: '1.0.0',
    surface: 'sidebar',
    commands: [{ id: 'start', title: 'Start Focus Timer' }],
    composerActions: [{ id: 'insert-plan', label: 'Insert Plan' }],
    provides: ['focus.timer'],
    requests: ['ui.composer', 'ui.notify', 'services.discover'],
  },
  bodyHtml: '<div id="app">Ready</div>',
  script: 'window.chatpanel.onEvent((e) => console.log(e));',
});
```

Inside a plugin runtime:

```ts
const sdk = getPluginSdk<{ minutes: number }>();
const hits = await sdk.invoke('library.search', { query: 'roadmap', limit: 5 });
await sdk.ui.insertComposer(`Found ${hits.length} notes.`);
```
