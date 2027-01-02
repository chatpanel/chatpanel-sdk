export type PluginSurface = 'panel' | 'chat' | 'sidebar' | 'composer' | 'command';

export type CapabilityTier = 'read' | 'write' | 'ui' | 'model';

export interface PluginCommand {
  id: string;
  title: string;
  description?: string;
}

export interface ComposerAction {
  id: string;
  label: string;
  icon?: string;
}

export interface LibrarySearchArgs {
  query: string;
  kind?: 'chat' | 'note' | 'meeting' | '';
  limit?: number;
}

export interface LibrarySearchHit {
  id: string;
  kind: string;
  title: string;
  snippet: string;
}

export interface LibraryReadArgs {
  id: string;
  maxChars?: number;
}

export interface LibraryReadResult {
  id: string;
  kind: string;
  title: string;
  text: string;
  truncated: boolean;
  updatedAt: number;
  error?: string;
}

export interface NotesCreateArgs {
  title?: string;
  body?: string;
}

export interface NotesCreateResult {
  id: string;
}

export interface NotesAppendArgs {
  id: string;
  text: string;
}

export interface NotesAppendResult {
  id: string;
  appended?: boolean;
  error?: string;
}

export interface AskModelArgs {
  prompt: string;
  model?: string;
  maxTokens?: number;
}

export interface AskModelResult {
  text?: string;
  error?: string;
}

export interface ActiveContextResult {
  lens: string;
  recordId: string;
  recordKind: string;
  recordTitle: string;
}

export interface ComposerInsertArgs {
  text: string;
  mode?: 'append' | 'replace';
}

export interface UiNotifyArgs {
  message: string;
  tone?: 'info' | 'ok' | 'warn' | 'error';
}

export interface UiNavigateArgs {
  lens?: string;
  recordId?: string;
}

export interface UiActionResult {
  ok: boolean;
  action: 'composer.insert' | 'notify' | 'navigate';
}

export interface DiscoveredService {
  id: string;
  pluginId: string;
  pluginName: string;
}

export interface DiscoveredServicesResult {
  capabilities: string[];
  services: DiscoveredService[];
}

export interface CapabilityMap {
  'library.search': { args: LibrarySearchArgs; result: LibrarySearchHit[] };
  'library.read': { args: LibraryReadArgs; result: LibraryReadResult };
  'notes.create': { args: NotesCreateArgs; result: NotesCreateResult };
  'notes.append': { args: NotesAppendArgs; result: NotesAppendResult };
  'ask.model': { args: AskModelArgs; result: AskModelResult };
  'context.active': { args: Record<string, never>; result: ActiveContextResult };
  'ui.composer': { args: ComposerInsertArgs; result: UiActionResult };
  'ui.notify': { args: UiNotifyArgs; result: UiActionResult };
  'ui.navigate': { args: UiNavigateArgs; result: UiActionResult };
  'services.discover': { args: Record<string, never>; result: DiscoveredServicesResult };
}

export type CapabilityId = keyof CapabilityMap;

export interface PluginManifest {
  id: string;
  name: string;
  html: string;
  version?: string;
  icon?: string;
  surface?: PluginSurface;
  height?: number;
  commands?: PluginCommand[];
  composerActions?: ComposerAction[];
  provides?: string[];
  requests?: (CapabilityId | (string & {}))[];
}

export type PluginHostEvent =
  | { type: 'command'; commandId: string; query?: string }
  | { type: 'composer'; actionId: string; draft?: string }
  | { type: string; [key: string]: unknown };

export interface ChatPanelBridge {
  getState(): Promise<unknown>;
  setState(state: unknown): Promise<boolean>;
  invoke(capability: string, args?: Record<string, unknown>): Promise<unknown>;
  discover?(): Promise<DiscoveredServicesResult>;
  ui?: {
    insertComposer(text: string, mode?: 'append' | 'replace'): Promise<UiActionResult>;
    notify(message: string, tone?: 'info' | 'ok' | 'warn' | 'error'): Promise<UiActionResult>;
    navigate(target: UiNavigateArgs): Promise<UiActionResult>;
  };
  onEvent?(fn: (event: PluginHostEvent) => void): () => void;
}

export interface ChatPanelPluginSdk<TState = unknown> {
  getState(): Promise<TState | null>;
  setState(state: TState): Promise<boolean>;
  invoke<K extends CapabilityId>(
    capability: K,
    args?: CapabilityMap[K]['args'],
  ): Promise<CapabilityMap[K]['result']>;
  invokeCustom<TResult = unknown>(capability: string, args?: Record<string, unknown>): Promise<TResult>;
  discover(): Promise<DiscoveredServicesResult>;
  ui: {
    insertComposer(text: string, mode?: 'append' | 'replace'): Promise<UiActionResult>;
    notify(message: string, tone?: 'info' | 'ok' | 'warn' | 'error'): Promise<UiActionResult>;
    navigate(target: UiNavigateArgs): Promise<UiActionResult>;
  };
  onEvent(fn: (event: PluginHostEvent) => void): () => void;
}
