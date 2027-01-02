export { definePlugin, buildPluginDocument, PLUGIN_SURFACES } from './manifest.js';
export type { BuildPluginDocumentOptions } from './manifest.js';
export { getPluginSdk, createMockBridge } from './client.js';
export type { MockBridgeOptions } from './client.js';
export type {
  PluginSurface,
  CapabilityTier,
  PluginCommand,
  ComposerAction,
  LibrarySearchArgs,
  LibrarySearchHit,
  LibraryReadArgs,
  LibraryReadResult,
  NotesCreateArgs,
  NotesCreateResult,
  NotesAppendArgs,
  NotesAppendResult,
  AskModelArgs,
  AskModelResult,
  ActiveContextResult,
  ComposerInsertArgs,
  UiNotifyArgs,
  UiNavigateArgs,
  UiActionResult,
  DiscoveredService,
  DiscoveredServicesResult,
  CapabilityMap,
  CapabilityId,
  PluginManifest,
  PluginHostEvent,
  ChatPanelBridge,
  ChatPanelPluginSdk,
} from './types.js';
