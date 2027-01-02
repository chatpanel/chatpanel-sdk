import type {
  CapabilityId,
  CapabilityMap,
  ChatPanelBridge,
  ChatPanelPluginSdk,
  DiscoveredServicesResult,
  PluginHostEvent,
  UiActionResult,
  UiNavigateArgs,
} from './types.js';

function resolveGlobalBridge(): ChatPanelBridge | null {
  const g = globalThis as unknown as { window?: { chatpanel?: ChatPanelBridge }; chatpanel?: ChatPanelBridge };
  return g.window?.chatpanel ?? g.chatpanel ?? null;
}

export function getPluginSdk<TState = unknown>(bridge?: ChatPanelBridge): ChatPanelPluginSdk<TState> {
  const raw = bridge ?? resolveGlobalBridge();
  if (!raw) {
    throw new Error('ChatPanel plugin bridge (window.chatpanel) is not available in this context');
  }

  return {
    async getState(): Promise<TState | null> {
      const value = await raw.getState();
      return (value ?? null) as TState | null;
    },

    async setState(state: TState): Promise<boolean> {
      return raw.setState(state);
    },

    async invoke<K extends CapabilityId>(
      capability: K,
      args?: CapabilityMap[K]['args'],
    ): Promise<CapabilityMap[K]['result']> {
      return (await raw.invoke(capability, (args ?? {}) as Record<string, unknown>)) as CapabilityMap[K]['result'];
    },

    async invokeCustom<TResult = unknown>(capability: string, args: Record<string, unknown> = {}): Promise<TResult> {
      return (await raw.invoke(capability, args)) as TResult;
    },

    async discover(): Promise<DiscoveredServicesResult> {
      if (typeof raw.discover === 'function') return raw.discover();
      return (await raw.invoke('services.discover', {})) as DiscoveredServicesResult;
    },

    ui: {
      async insertComposer(text: string, mode: 'append' | 'replace' = 'append'): Promise<UiActionResult> {
        if (raw.ui?.insertComposer) return raw.ui.insertComposer(text, mode);
        return (await raw.invoke('ui.composer', { text, mode })) as UiActionResult;
      },
      async notify(message: string, tone: 'info' | 'ok' | 'warn' | 'error' = 'info'): Promise<UiActionResult> {
        if (raw.ui?.notify) return raw.ui.notify(message, tone);
        return (await raw.invoke('ui.notify', { message, tone })) as UiActionResult;
      },
      async navigate(target: UiNavigateArgs): Promise<UiActionResult> {
        if (raw.ui?.navigate) return raw.ui.navigate(target);
        return (await raw.invoke('ui.navigate', target as Record<string, unknown>)) as UiActionResult;
      },
    },

    onEvent(fn: (event: PluginHostEvent) => void): () => void {
      if (typeof raw.onEvent === 'function') return raw.onEvent(fn);
      return () => {};
    },
  };
}

export interface MockBridgeOptions {
  initialState?: unknown;
  grants?: readonly string[];
  handlers?: Record<string, (args: Record<string, unknown>) => unknown | Promise<unknown>>;
  services?: DiscoveredServicesResult;
}

export function createMockBridge(options: MockBridgeOptions = {}): ChatPanelBridge & { emitHostEvent(event: PluginHostEvent): void } {
  let state: unknown = options.initialState ?? null;
  const grants = new Set(options.grants ?? []);
  const handlers = options.handlers ?? {};
  const listeners = new Set<(event: PluginHostEvent) => void>();

  function requireGrant(cap: string): void {
    if (!grants.has(cap)) {
      throw new Error(`mock widget has no grant for "${cap}"`);
    }
  }

  return {
    async getState() { return state; },
    async setState(next) { state = next; return true; },
    async invoke(capability, args = {}) {
      requireGrant(capability);
      const fn = handlers[capability];
      if (!fn) throw new Error(`mock handler missing for "${capability}"`);
      return fn(args);
    },
    async discover() {
      requireGrant('services.discover');
      return options.services ?? { capabilities: [...grants], services: [] };
    },
    ui: {
      async insertComposer(text, mode = 'append') {
        requireGrant('ui.composer');
        if (handlers['ui.composer']) await handlers['ui.composer']({ text, mode });
        return { ok: true, action: 'composer.insert' };
      },
      async notify(message, tone = 'info') {
        requireGrant('ui.notify');
        if (handlers['ui.notify']) await handlers['ui.notify']({ message, tone });
        return { ok: true, action: 'notify' };
      },
      async navigate(target) {
        requireGrant('ui.navigate');
        if (handlers['ui.navigate']) await handlers['ui.navigate'](target as Record<string, unknown>);
        return { ok: true, action: 'navigate' };
      },
    },
    onEvent(fn) {
      listeners.add(fn);
      return () => { listeners.delete(fn); };
    },
    emitHostEvent(event) {
      for (const fn of listeners) fn(event);
    },
  };
}
