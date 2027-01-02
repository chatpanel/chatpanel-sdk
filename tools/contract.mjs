#!/usr/bin/env node
// The drift guard between this contract and the code that serves it.
//
// The gateway ships continuously and the SDKs are generated from THIS file, so the failure
// mode to design against is a route added to server.js that never reaches the spec — every
// SDK is then quietly one feature behind. Run with the sibling repos checked out (the hub's
// layout: ../chatpanel-gateway, ../chatpanel-cli); skipped, not failed, when they are absent.
//
//   gateway → spec   every `pathname === '/…'` and regex route in server.js is either in the
//                    spec or on the ALLOWLIST below (admin/destructive routes kept out on purpose)
//   cli → spec       every route the CLI's gateway-client calls is in the spec (the CLI is the
//                    reference client; if it needs a route, an SDK user will)
//   spec → gateway   every spec path is served by server.js (a spec ahead of the gateway is a
//                    typo, or a route that was renamed)
import { existsSync, readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { loadSpec, listOperations } from './spec.mjs';

const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');
const GATEWAY = process.env.CHATPANEL_GATEWAY_REPO || join(ROOT, '..', 'chatpanel-gateway');
const CLI = process.env.CHATPANEL_CLI_REPO || join(ROOT, '..', 'chatpanel-cli');

// Served by the gateway, deliberately NOT in the SDK contract. Each line says why.
const NOT_IN_SDK = {
  '/': 'a plain-text "the gateway is running" for a person who typed the address into a browser tab — not an API (gateway 0.81.0)',
  '/admin/token': 'the extension\'s Origin→token handshake; an SDK holds the token already',
  '/admin/principals': 'the owner issues and revokes credentials for agents and people — an admin act from the settings page or the CLI, like /config; an app holds a credential, it never mints one (gateway 0.158.0)',
  '/admin/identity': 'the owner sets company sign-in (the identity provider\'s issuer and audience) — an admin act from the People page, like /config; an app presents the provider\'s token, it never configures who issues it (gateway 0.160.0)',
  '/admin/identity/test': 'the People page\'s "Test sign-in": the owner checks the provider\'s discovery and keys — an admin act, like /admin/identity (gateway 0.160.0)',
  '/admin/devices': 'the owner lists and signs out the devices signed in to this gateway — an admin act from the settings page or the CLI, like /admin/principals (gateway 0.178.0)',
  '/admin/devices/email': 'the owner sets the address sign-in mail goes to — an admin act, like /admin/devices (gateway 0.178.0)',
  '/admin/devices/setup': 'the owner opens the gateway\'s remote door — an admin act, like /admin/devices (gateway 0.178.0)',
  '/v1/agents/run-credential': 'the local bridge trades the computer\'s long-lived agent token for a 30-minute, reach-limited credential an agent it starts is pointed at — an internal hop between two ChatPanel parts on one machine; an app holds its own credential (gateway 0.169.0)',
  '/pair/ask': 'a browser extension the gateway does not recognise asks to be paired, and the person answers in a dialog on the computer — refused to anything but an extension origin; an app pairs with a code (/pair) or holds the token (gateway 0.82.0)',
  '/pair/ask/result': 'collects the answer to /pair/ask — the same extension-only reach (gateway 0.82.0)',
  '/config': 'rewrites the gateway\'s routing/redaction config — admin UI, not an app',
  '/channels': 'Telegram/WhatsApp setup — bot tokens and pairing, admin-gated like /config (0.11.5)',
  '/agent-sessions': 'the person\'s own Claude Code / Codex sessions, whole transcripts included — Chap\'s clients open them as conversations; admin-gated, a linked phone only while link.agentSessions is on (gateway 0.67.0/0.68.0)',
  '/v1/agent-sessions': 'the /agent-sessions routes under /v1/ — Link carries /v1/ paths only (gateway 0.68.2)',
  '/v1/agent-sessions/read': 'as /agent-sessions/read, for a linked phone (gateway 0.68.2)',
  '/v1/agent-sessions/adopt': 'as /agent-sessions/adopt, for a linked phone (gateway 0.68.2)',
  '/v1/link/settings': 'what a linked phone may reach (agentSessions) — the local settings page, admin-gated, never the phone (gateway 0.68.0)',
  '/agent-sessions/read': 'one of those sessions\' whole conversation — the same client-only reach (gateway 0.67.0)',
  '/agent-sessions/adopt': 'links one of those sessions to a Chap conversation so the next turn resumes it — Chap\'s own clients (gateway 0.67.0)',
  '/agent-sessions/catchup': 'the turns taken in the agent\'s own app since a Chap conversation last wrote to its session — Chap\'s own clients (gateway 0.70.0)',
  '/v1/agent-sessions/catchup': 'as /agent-sessions/catchup, for a linked phone (gateway 0.70.0)',
  '/logs': 'in-memory request traces — admin UI',
  '/update': 'installs software',
  '/status': 'the extension\'s Gateway tab; /health carries what an app needs',
  '/v1/history/clear': 'destructive — wipes the user\'s index',
  '/v1/history/key': 'the backup passphrase handoff',
  '/v1/history/ingest-backup': 'admin: re-ingest the encrypted archives',
  '/v1/memory/clear': 'destructive — wipes every memory',
  '/v1/files/write': 'writes the person\'s disk — the panel\'s write_file behind its approval card; an embedding app is never handed that (gateway 0.104.0)',
  '/v1/files/edit': 'anchored hashline edits on the person\'s disk — same local admin boundary as /v1/files/write (gateway 0.297.0)',
  '/v1/checkpoints/capture': 'per-turn Git working-tree snapshot on the person\'s disk — local admin client only (gateway 0.297.0)',
  '/v1/checkpoints/diff': 'per-turn Git working-tree diff on the person\'s disk — local admin client only (gateway 0.297.0)',
  '/v1/checkpoints/revert': 'reverts the person\'s local working tree to a prior checkpoint — local admin client only (gateway 0.297.0)',
  '/v1/agent-sessions/convert': 'converts a local CLI agent session (Claude/Codex/Pi/OpenCode/Hermes) into another harness format — local client only (gateway 0.297.0)',
  '/v1/harnesses/sync': 'projects canonical ChatPanel instructions, skills, and MCP hub into local CLI config files on this disk — local admin client only (gateway 0.298.0)',
  '/v1/compaction/sweep': 'triggers background idle-session compaction on the gateway lossless store — local admin maintenance only (gateway 0.298.0)',
  '/v1/files/fs': 'reads the person\'s disk — the panel\'s `files` over a path the person typed in the chat; an embedding app is never handed that (gateway 0.139.0)',
  '/v1/files/exists': 'the same card\'s Create / Replace — the panel only (gateway 0.104.0)',
  '/v1/files/pick-folder': 'opens the system\'s folder chooser on this screen — the panel\'s "Index a folder…" learning a path a browser picker never hands it; an embedding app never opens dialogs on the person\'s screen (gateway 0.143.0)',
  '/v1/files/pick-files': 'the same chooser for files: the panel learns the paths of the documents a person picks, so a large one is read from where it is; an embedding app sends a path or the bytes itself (gateway 0.199.0)',
  '/v1/import/apple-notes': 'reads the person\'s whole Apple Notes library on the Automation grant they gave ChatPanel — the extension\'s Import from Apple Notes, the panel only, like /v1/files (gateway 0.119.0)',
  '/v1/observability': 'the MCP process reports here; admin-gated',
  '/v1/observability/access': 'same',
  '/ner': 'the detector\'s own health/POST — internal to redaction',
  '/ner/models': 'model manager — the extension\'s settings',
  '/stt/models': 'model manager',
  '/stt/sessions': 'dictation: audio in, SSE out — a later, dedicated SDK surface',
  '/stt/pipeline': 'model manager — the speech pipeline of Settings › Speech (gateway 0.250.0)',
  '/stt/pipeline/test': 'the same card trying a recording: raw audio in, never kept (gateway 0.250.0)',
  '/diarize/model': 'model manager',
  '/tts': 'read-aloud — a later surface with /v1/audio/speech',
  '/tts/models': 'model manager',
  '/tts/voices': 'voice cloning — a later surface',
  '/v1/engines/{engineKey}/card|entries': 'covered as two spec paths',
};

const spec = loadSpec();
// Every path the spec documents — including the `x-chatpanel-sdk: manual` ones the generator
// skips (a multipart upload, a binary download): the contract is about the surface, not the client.
const specPaths = new Set(Object.keys(spec.paths || {}));
// A spec path with `{x}` → a matcher for the concrete paths the gateway's comments/regexes name.
const specMatches = (p) => [...specPaths].some((sp) => new RegExp(`^${sp.replace(/\{[^}]+\}/g, '[^/]+')}$`).test(p));

let problems = 0;
const bad = (m) => { problems++; console.error(`  ✗ ${m}`); };

if (!existsSync(join(GATEWAY, 'src', 'server.js'))) {
  console.log(`contract: gateway repo not found at ${GATEWAY} — skipping gateway checks`);
} else {
  const src = readFileSync(join(GATEWAY, 'src', 'server.js'), 'utf8');
  // The model endpoints are served by the proxy's adapters (src/adapters), not by a literal
  // route in server.js: `route()` picks the adapter whose `matches(pathname)` says yes.
  const adapters = ['openai.js', 'anthropic.js', 'responses.js'].map((f) => join(GATEWAY, 'src', 'adapters', f)).filter(existsSync).map((f) => readFileSync(f, 'utf8')).join('\n');
  const PROXIED = ['/v1/chat/completions'].filter((p) => adapters.includes(p.replace('/v1', '')) || src.includes(p));
  // Literal routes.
  const literal = new Set([...src.matchAll(/pathname === '(\/[^']*)'/g)].map((m) => m[1]));
  // Regex routes, normalised to the spec's template form.
  const regexRoutes = [
    ['/v1/teams/runs/{runId}', /\/v1\\\/teams\\\/runs\\\/\(\[a-zA-Z0-9_-\]/.test(src)],
    ['/v1/projects/{projectId}', /\/v1\\\/projects\\\/\(\[a-zA-Z0-9_-\]/.test(src)],
    ['/v1/agents/{agentId}/scorecard', /\/v1\\\/agents\\\/\(.*\)\\\/scorecard/.test(src)],
    ['/v1/engines/{engineKey}/card', /\/v1\\\/engines\\\/\(\.\+\)\\\/\(card\|entries\)/.test(src)],
    ['/v1/engines/{engineKey}/entries', /\/v1\\\/engines\\\/\(\.\+\)\\\/\(card\|entries\)/.test(src)],
    ['/skills/{skillId}', /\^\\\/skills\\\/\[\^\/\]\+\$/.test(src)],
    ['/agent-defs/{agentId}', /\^\\\/agent-defs\\\/\[\^\/\]\+\$/.test(src)],
    ['/stt/sessions/{id}', /stt\\\/sessions\\\//.test(src)],
    ['/v1/read/{url}', /\^\\\/v1\\\/read\\\/\./.test(src)],
    ['/v1/search/{q}', /\^\\\/v1\\\/search\\\/\./.test(src)],
    ['/v1/runtime/engines/{name}', /\^\\\/v1\\\/runtime\\\/\(engines\|services\)/.test(src)],
    ['/v1/runtime/services/{id}', /\^\\\/v1\\\/runtime\\\/\(engines\|services\)/.test(src)],    // Link's device removal (gateway 0.60.0; in the contract since 0.89.0 with partner devices).
    ['/v1/link/devices/{deviceId}', /pathname\.startsWith\('\/v1\/link\/devices\/'\)/.test(src)],
    // A partner's agent waiting on the owner (0.91.0) and a partner's folder from its side (0.92.0).
    ['/v1/link/approvals/{approvalId}', /\\\/v1\\\/link\\\/approvals\\\/\(\[A-Za-z0-9_-\]\{1,40\}\)\$/.test(src)],
    ['/v1/link/files/{path}', /pathname\.startsWith\('\/v1\/link\/files\/'\)/.test(src)],
    // The knowledge base (0.101.0): every route under /v1/kb/<id> is one family, src/kb.js decides the sub-route.
    ['/v1/kb/{id}', /pathname\.startsWith\('\/v1\/kb\/'\)/.test(src)],
    // The gateway's own models (0.152.0): /v1/destinations/<id> is one family, src/destinations-service.js decides the method.
    ['/v1/destinations/{id}', /pathname\.startsWith\('\/v1\/destinations\/'\)/.test(src)],
    // Engines brought as manifests (0.166.0): one removed by its id.
    ['/v1/runtime/plugins/{id}', /pathname\.startsWith\('\/v1\/runtime\/plugins\/'\)/.test(src)],
    // Agent tasks (0.187.0): one family under /v1/tasks, src/task-host.js decides the sub-route.
    ['/v1/tasks', /taskHost\.handle\(req/.test(src)],
    // Routines (0.190.0): the same handler decides /v1/routines/:id and /run; server.js gates the family.
    ['/v1/routines', /taskHost\.handle\(req/.test(src) && /pathname\.startsWith\('\/v1\/routines\/'\)/.test(src)],
    // Contexts (0.141.0): one family, src/contexts-api.js decides the sub-route.
    ['/v1/contexts', /pathname\.startsWith\('\/v1\/contexts'\)/.test(src)],
    ['/v1/contexts/suggest', /pathname\.startsWith\('\/v1\/contexts'\)/.test(src)],
    ['/v1/contexts/{contextId}', /pathname\.startsWith\('\/v1\/contexts'\)/.test(src)],
    // The Context API (0.147.0): one family under /v1/context/, src/context.js decides the sub-route.
    ['/v1/context/providers', /pathname\.startsWith\('\/v1\/context\/'\)/.test(src)],
    ['/v1/context/profiles', /pathname\.startsWith\('\/v1\/context\/'\)/.test(src)],
    // Agents & Teams CRUD + HITL webhooks (0.277.0).
    ['/v1/agents/{agentId}', /\/v1\\\/agents\\\/\(\[a-zA-Z0-9_\.:@\+-\]\{1,120\}\)\$/.test(src)],
    ['/v1/teams/{teamName}', /\/v1\\\/teams\\\/\(\[a-zA-Z0-9_-\]\{1,64\}\)\$/.test(src)],
    ['/v1/teams/hooks/{hookId}', /\/v1\\\/teams\\\/hooks\\\/\(\[a-zA-Z0-9_-\]\{4,64\}\)\$/.test(src)],
    // Async Coatcheck tickets for slow MCP hub tool calls (0.297.0).
    ['/v1/mcp/tasks/{taskId}', /\/v1\\\/mcp\\\/tasks\\\/\(\[\^\/\]\+\)\$/.test(src)],
  ];
  console.log(`contract: gateway ${GATEWAY} — ${literal.size} literal routes, ${regexRoutes.filter(([, on]) => on).length} regex families`);
  for (const p of literal) {
    if (specPaths.has(p)) continue;
    if (p in NOT_IN_SDK) continue;
    bad(`gateway serves ${p} but the spec does not have it (add it, or list it in NOT_IN_SDK with a reason)`);
  }
  for (const [tpl, on] of regexRoutes) {
    if (!on) bad(`expected the gateway to still serve the ${tpl} family — the regex in server.js changed; update contract.mjs`);
    else if (!specPaths.has(tpl) && !tpl.startsWith('/stt/')) bad(`gateway serves ${tpl} but the spec does not`);
  }
  for (const sp of specPaths) {
    const concrete = sp.replace(/\{[^}]+\}.*/, '');
    const served = literal.has(sp) || PROXIED.includes(sp) || regexRoutes.some(([tpl]) => sp.startsWith(tpl)) || (sp === '/v1/models' && /\\\/models\$\//.test(src)) || literal.has(concrete);
    if (!served) bad(`spec has ${sp} but server.js does not serve it`);
  }
  // The version the spec claims must not be ahead of the gateway's own.
  const v = /VERSION = '([^']+)'/.exec(src)?.[1];
  if (v && cmp(spec.info.version, v) > 0) bad(`spec info.version ${spec.info.version} is ahead of the gateway's VERSION ${v}`);
}

if (!existsSync(join(CLI, 'src', 'core', 'gateway-client.js'))) {
  console.log(`contract: cli repo not found at ${CLI} — skipping cli checks`);
} else {
  const src = readFileSync(join(CLI, 'src', 'core', 'gateway-client.js'), 'utf8');
  // `call('/v1/prefs')`, `call(\`/skills/${seg}\`)`, `call(\`/v1/history/get?id=…\`)` → the path template.
  const calls = new Set([...src.matchAll(/call\(\s*(?:'([^']+)'|`([^`]+)`)/g)].map((m) => (m[1] || m[2]).split('?')[0].replace(/\$\{[^}]+\}/g, '{x}')));
  console.log(`contract: cli ${CLI} — ${calls.size} gateway routes called`);
  for (const p of calls) {
    const concrete = p.replace(/\{x\}/g, 'abcd');
    if (specMatches(concrete) || p in NOT_IN_SDK || concrete in NOT_IN_SDK) continue;
    bad(`the CLI calls ${p} but the spec does not have it`);
  }
}

function cmp(a, b) {
  const pa = a.split('.').map(Number); const pb = b.split('.').map(Number);
  for (let i = 0; i < 3; i++) if ((pa[i] || 0) !== (pb[i] || 0)) return (pa[i] || 0) - (pb[i] || 0);
  return 0;
}

if (problems) { console.error(`contract: ${problems} problem(s)`); process.exit(1); }
console.log('contract: ok — the spec, the gateway and the CLI agree');
