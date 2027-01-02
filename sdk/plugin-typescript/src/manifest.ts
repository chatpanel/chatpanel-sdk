import type { PluginManifest, PluginSurface } from './types.js';

export const PLUGIN_SURFACES: readonly PluginSurface[] = Object.freeze([
  'panel',
  'chat',
  'sidebar',
  'composer',
  'command',
]);

const MAX_HTML = 512 * 1024;
const ID_RE = /^[a-z0-9][a-z0-9_-]{0,63}$/;
const SLUG_RE = /^[a-z0-9][a-z0-9._-]{0,63}$/;
const ICON_RE = /^[a-z][a-z0-9-]{0,31}$/;
const SERVICE_RE = /^[a-z][a-z0-9._-]{1,63}$/;
const SEMVER_RE = /^\d+\.\d+\.\d+(?:-[A-Za-z0-9.-]{1,24})?$/;

const nonEmpty = (v: unknown): v is string => typeof v === 'string' && v.length > 0;

export function definePlugin(manifest: PluginManifest): PluginManifest {
  if (!manifest || typeof manifest !== 'object') {
    throw new TypeError('plugin manifest must be an object');
  }
  if (!nonEmpty(manifest.id) || !ID_RE.test(manifest.id)) {
    throw new TypeError('plugin.id must be lowercase [a-z0-9_-], max 64 chars');
  }
  if (!nonEmpty(manifest.name)) {
    throw new TypeError('plugin.name is required');
  }
  if (!nonEmpty(manifest.html)) {
    throw new TypeError('plugin.html is required');
  }
  if (manifest.html.length > MAX_HTML) {
    throw new TypeError(`plugin.html exceeds ${MAX_HTML} bytes`);
  }
  if (manifest.version != null && !(nonEmpty(manifest.version) && manifest.version.length <= 32 && SEMVER_RE.test(manifest.version))) {
    throw new TypeError('plugin.version must be semver (e.g. "1.0.0")');
  }
  if (manifest.icon != null && !(nonEmpty(manifest.icon) && ICON_RE.test(manifest.icon))) {
    throw new TypeError('plugin.icon must be an icon name like "timer"');
  }
  if (manifest.surface != null && !PLUGIN_SURFACES.includes(manifest.surface)) {
    throw new TypeError(`plugin.surface must be one of ${PLUGIN_SURFACES.join(', ')}`);
  }
  if (manifest.height != null && !(Number.isInteger(manifest.height) && manifest.height > 0 && manifest.height <= 2000)) {
    throw new TypeError('plugin.height must be a positive integer <= 2000');
  }
  if (manifest.commands != null) {
    if (!Array.isArray(manifest.commands) || manifest.commands.length > 16) {
      throw new TypeError('plugin.commands must be an array of at most 16 commands');
    }
    const seen = new Set<string>();
    for (const c of manifest.commands) {
      if (!c || !nonEmpty(c.id) || !SLUG_RE.test(c.id)) {
        throw new TypeError('command.id must be a lowercase slug');
      }
      if (seen.has(c.id)) throw new TypeError(`duplicate command.id "${c.id}"`);
      seen.add(c.id);
      if (!nonEmpty(c.title) || c.title.length > 80) {
        throw new TypeError('command.title must be a non-empty string (<= 80 chars)');
      }
      if (c.description != null && (typeof c.description !== 'string' || c.description.length > 200)) {
        throw new TypeError('command.description must be a string (<= 200 chars)');
      }
    }
  }
  if (manifest.composerActions != null) {
    if (!Array.isArray(manifest.composerActions) || manifest.composerActions.length > 8) {
      throw new TypeError('plugin.composerActions must be an array of at most 8 actions');
    }
    const seen = new Set<string>();
    for (const a of manifest.composerActions) {
      if (!a || !nonEmpty(a.id) || !SLUG_RE.test(a.id)) {
        throw new TypeError('composerAction.id must be a lowercase slug');
      }
      if (seen.has(a.id)) throw new TypeError(`duplicate composerAction.id "${a.id}"`);
      seen.add(a.id);
      if (!nonEmpty(a.label) || a.label.length > 48) {
        throw new TypeError('composerAction.label must be a non-empty string (<= 48 chars)');
      }
      if (a.icon != null && !(nonEmpty(a.icon) && ICON_RE.test(a.icon))) {
        throw new TypeError('composerAction.icon must be an icon name');
      }
    }
  }
  if (manifest.provides != null) {
    if (!Array.isArray(manifest.provides) || manifest.provides.length > 8 || !manifest.provides.every((s) => nonEmpty(s) && SERVICE_RE.test(s))) {
      throw new TypeError('plugin.provides must be at most 8 service ids');
    }
  }
  if (manifest.requests != null && !(Array.isArray(manifest.requests) && manifest.requests.every(nonEmpty))) {
    throw new TypeError('plugin.requests must be string[]');
  }
  return Object.freeze({ ...manifest });
}

export interface BuildPluginDocumentOptions {
  manifest: Omit<PluginManifest, 'html'>;
  bodyHtml: string;
  css?: string;
  script?: string;
}

export function buildPluginDocument({ manifest, bodyHtml, css = '', script = '' }: BuildPluginDocumentOptions): PluginManifest {
  const safeCss = css ? `<style>${css.replace(/<\/style/gi, '<\\/style')}</style>\n` : '';
  const safeScript = script ? `\n<script>\n${script.replace(/<\/script/gi, '<\\/script')}\n</script>` : '';
  const html = `${safeCss}${bodyHtml}${safeScript}`;
  return definePlugin({ ...manifest, html });
}
