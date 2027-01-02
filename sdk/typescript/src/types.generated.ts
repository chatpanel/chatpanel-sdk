// GENERATED FROM openapi/chatpanel-gateway.yaml BY tools/gen-core.mjs — DO NOT EDIT. Edit the spec, run `npm run gen:core`.
/* eslint-disable */

export interface Context {
  id: string;
  title: string;
  color: "blue" | "orange" | "green" | "purple" | "pink" | "teal" | "gray";
  about: string;
  keywords: Array<string>;
  counts?: {
    chat?: number;
    note?: number;
    meeting?: number;
    brief?: number;
  };
  /** The newest item's time (ms). */
  last?: number;
  updatedAt: number;
  /** How Chap answers inside it (v2, 0.156.0) — empty for a caller without read. */
  instructions?: string;
  /** What it points at, by reference (v2). A ref the caller cannot open in its own system is `locked` (name only) or absent (hidden), as the context's creator chose. */
  refs?: Array<ContextRef>;
  /** The MCP servers a turn inside it may find; null = every one (v2). */
  mcp_servers?: Array<string> | null;
  /** The skills a turn inside it may find; null = every one (v2). */
  skills?: Array<string> | null;
  access?: ContextAccess;
}

export type ContextTurn = {
  /** The binders' members — searched first and only. */
  ids?: Array<string>;
  /** One line for the hint on the last user message. */
  line?: string;
  /** The binders' instructions */
  instructions?: string;
  bases?: Array<{
    id?: string;
    title?: string;
    folder?: boolean;
  }>;
  /** Folders on the caller's computer its refs point at — browsed by the turn's read-only file tools, never indexed. */
  folders?: Array<{
    key?: string;
    name?: string;
    path?: string;
  }>;
  /** What it points at that this turn cannot reach (0.230.6): a knowledge base no longer on this gateway, a folder the caller named in `closed`. */
  closed?: {
    bases?: Array<{
      id?: string;
      title?: string;
    }>;
    folders?: Array<{
      key?: string;
      name?: string;
      path?: string;
    }>;
  };
  tools?: {
    mcp_servers?: Array<string> | null;
    skills?: Array<string> | null;
  };
  names?: Array<string>;
  contextIds?: Array<string>;
} | null;

export interface ContextRef {
  /** `<type>:<id>`. */
  key: string;
  type: "kb" | "folder" | "gw" | "bedrock" | "copilot-space" | "vector-store" | "file-search-store" | "notebook" | "mcp-resource";
  id?: string;
  name?: string;
  provider?: string;
  /** Overrides the context's choice for this ref. */
  noAccess?: "locked" | "hidden";
  /** The caller cannot open it in its own system; only its name is shown. */
  locked?: boolean;
  at?: number;
}

/** Who may reach the context — shown to its owner and managers only (v2, 0.156.0). */
export interface ContextAccess {
  /** Agents that may find and use it, by name; null = none. */
  agents?: Array<string> | null;
  /** A person's id or `group:<id>` → role. */
  people?: {
    [key: string]: "viewer" | "editor" | "manager";
  };
  /** What a viewer sees of a ref they cannot open in its own system. */
  noAccess?: "locked" | "hidden";
}

export interface ContextEdit {
  name?: string;
  color?: "blue" | "orange" | "green" | "purple" | "pink" | "teal" | "gray";
  about?: string;
  keywords?: Array<string>;
  instructions?: string;
  mcp_servers?: Array<string> | null;
  skills?: Array<string> | null;
  /** Needs the manage role. */
  noAccess?: "locked" | "hidden";
  /** Needs the manage role. */
  agents?: Array<string> | null;
}

/** A domain object whose shape is owned by `@chatpanel/events`; the SDK carries it as-is. */
export interface AnyObject {
  [key: string]: unknown;
}

export interface ErrorResponse {
  error: string | {
    message: string;
    /** A stable machine word — `not_found`, `invalid_request`, `unavailable`, `auth`, `policy`, `sources_mine_only`, … */
    type?: string;
    /** A finer word when there is one — `agent_lane_token_required`, `org_policy`, `name_detection_failed`, `sources-mine-only`. */
    code?: string;
    /** With `name_detection_failed`: why — `error`, `timeout`, `starting`, `not-running`. */
    reason?: string;
  };
}

export interface Health {
  ok: boolean;
  /** The gateway's semver; every version gate reads this. */
  version: string;
  backend?: string;
  /** Redaction tier. */
  tier?: "basic" | "full";
  /** Present from 0.9.0 — this gateway can pair a client. */
  pairing?: boolean;
  managed?: AnyObject;
  managedBy?: string;
  bridge?: AnyObject;
  stt?: AnyObject;
  tts?: AnyObject;
  [key: string]: unknown;
}

export interface WhoAmI {
  ok: boolean;
  trust: "token" | "pinned" | "unpaired" | "local" | "web";
  /** True when this caller may reach token-gated routes. */
  paired: boolean;
  version: string;
}

export interface PolicySummary {
  org?: string;
  name?: string;
  signed: boolean;
  policyHash?: string;
  locks: Array<string>;
  enforces: {
    endpoints?: boolean;
    models?: boolean;
    agents?: boolean;
    routing?: boolean;
    redactionFloor?: "off" | "basic" | "full";
    egress?: boolean;
    sandbox?: boolean;
    [key: string]: unknown;
  };
  agents?: {
    allow?: Array<string>;
    deny?: Array<string>;
    permissionModeCap?: "default" | "acceptEdits" | "bypassPermissions";
  };
  redaction?: {
    floor?: "off" | "basic" | "full";
    holdOnDetectFailure?: boolean;
  };
  sandbox?: {
    mode?: string;
    reads?: string;
    required?: boolean;
  };
  [key: string]: unknown;
}

export interface PolicyResponse {
  ok: boolean;
  managed: boolean;
  policy: (PolicySummary);
}

export interface PairingCode {
  ok: boolean;
  code: string;
  display?: string;
  /** ms since epoch */
  expiresAt: number;
}

export interface Paired {
  ok: boolean;
  /** The gateway token. A secret — store it 0600 or in the platform keychain; never log it. */
  token: string;
  /** The bridge's token when this machine has one. */
  bridgeToken?: string;
}

export interface Audit {
  version?: string;
  startedAt?: number;
  [key: string]: unknown;
}

export interface Model {
  id: string;
  object: "model";
  owned_by?: string;
  provider?: string;
  /** 0.6.64+ */
  provider_type?: "agent" | "openai" | "anthropic";
  api?: string;
  endpoints?: Array<string>;
  /** 0.6.64+ for bridge agents — whether the CLI is installed. */
  available?: boolean;
  /** 0.6.66+ — false when a turn is known to fail for something the user can fix. */
  configured?: boolean;
  reason?: string;
  /** False when the agent cannot take per-turn tools. */
  tools?: boolean;
  /** 0.40.0+ — where the model runs, which is what a privacy ceiling reads: `device` on this machine, `trusted` on the private network, `any` a cloud. For a coding agent it is where its MODEL is (Codex → OpenAI is `any`; OpenCode over Ollama is `device`), never where the CLI process runs. Every row is served on the gateway's loopback address, so the address says nothing — read this field. */
  reach?: "device" | "trusted" | "any";
  [key: string]: unknown;
}

export interface ModelList {
  object: "list";
  data: Array<Model>;
}

export interface ChatMessage {
  role: "system" | "user" | "assistant" | "tool";
  content?: string | Array<ChatContentPart> | null;
  name?: string;
  tool_calls?: Array<AnyObject>;
  tool_call_id?: string;
  [key: string]: unknown;
}

/** One part of a multi-part message — `text`, `image_url`, … in the OpenAI shape. */
export interface ChatContentPart {
  type: string;
  text?: string;
  image_url?: AnyObject;
  [key: string]: unknown;
}

export interface ChatCompletionRequest {
  /** A model id from `GET /v1/models`; `claude/opus` names an agent and its model. */
  model: string;
  messages: Array<ChatMessage>;
  stream?: boolean;
  stream_options?: AnyObject;
  tools?: Array<AnyObject>;
  tool_choice?: unknown;
  temperature?: number;
  max_tokens?: number;
  chatpanel?: ChapTurnOptions;
  [key: string]: unknown;
}

export interface ChapTurnInstructions {
  /** Include the user's preferred response language from shared prefs (default true). */
  language?: boolean;
  /** Include the matching Coding Agents card systemPrompt when targeting an agent (default true). */
  agent?: boolean;
  /** Include today's date in system context and current time when the user asks for it (default true). */
  clock?: boolean;
  /** Knowledge base id or list of ids whose administrator instructions should be folded in. */
  kb?: string | Array<string>;
  /** Additional custom instruction text for this turn. */
  text?: string;
}

/** Optional ChatPanel gateway turn envelope (stripped before forwarding upstream). Enables gateway-side Chap context assembly — binders, memory recall, and instructions — for any OpenAI-compatible or SDK caller (gateway 0.274.0+). */
export interface ChapTurnOptions {
  /** Pin routing to a specific destination id. */
  destination?: string;
  /** Reach ceiling for this turn (device | trusted | any). */
  reach?: string;
  run?: AnyObject;
  /** Binder (context) id, list of ids, or true to resolve binders for `chatId`. */
  binder?: boolean | string | Array<string>;
  /** Optional chat record id used when resolving binders for a conversation. */
  chatId?: string;
  /** Binder folder ref keys out of reach on the calling device. */
  closedFolders?: Array<string>;
  /** Recall and fold the user's durable memory into this turn (`true` uses prefs mode; `'all'`, `'preferences'`, `'instructions'`, or `'off'` overrides). */
  memory?: boolean | "all" | "preferences" | "instructions" | "off";
  /** Fold clock, response language, agent card prompt, KB instructions, and/or custom text into the turn's system message. */
  instructions?: boolean | string | ChapTurnInstructions;
  /** Caller timezone offset in minutes (same sign as Date.getTimezoneOffset()) for date/time lines. */
  tzOffsetMinutes?: number;
}

export interface ChatCompletion {
  id: string;
  object: string;
  created?: number;
  model?: string;
  choices: Array<{
    index?: number;
    message?: ChatMessage;
    finish_reason?: string | null;
    [key: string]: unknown;
  }>;
  usage?: AnyObject;
  [key: string]: unknown;
}

/** One `data:` frame of a streamed completion. */
export interface ChatCompletionChunk {
  id: string;
  object: string;
  model?: string;
  choices: Array<{
    index?: number;
    delta?: AnyObject;
    finish_reason?: string | null;
    [key: string]: unknown;
  }>;
  usage?: AnyObject;
  [key: string]: unknown;
}

/** The runtime — Settings › Runtime's one document (docs/sandboxing.md S1). */
export interface RuntimeDocument {
  /** the bridge's /health.sandbox: enabled, mode, runtime, reason?, extras, ownSessions, refused[] (names only), provisioned? (Windows) */
  sandbox?: AnyObject;
  processes?: {
    /** every process running for the user — the bridge's (kind agent | warm | mcp | probe) and the gateway's own workers (kind worker): id, kind, engine, command (basename), label, pid, since, sandbox (the record), refused[] — never argv or env (0.19.1) */
    all?: Array<AnyObject>;
    /** id, command (basename), pid, since, sandbox (the record), refused[] — never argv or env */
    localMcp?: Array<AnyObject>;
    warm?: AnyObject;
  };
  /** every container the engine has, running or not: name, image, state, status, ports[], ours (a chatpanel- name), engine (0.19.1) */
  containers?: Array<AnyObject>;
  /** { id, engine, host, at } newest first */
  refused?: Array<AnyObject>;
  bridge?: {
    ok?: boolean;
    version?: string;
  };
  /** podman/docker: { installed, version?, running?, machine? }; preferred; install? { command, url, note } */
  engines?: AnyObject;
  /** Per catalogue service (searxng · reranker · opendecision): { id, label, image, container, port, blurb, provides, engine, state, url, configured, answering } — a capability container also { model, default, models: [{ id, label, lang, tier, approxMB, ramMB, licence, recommended, installed, note, unavailable?, ramNote? }], machine: { engineRamMB } } (gateway 0.22+). */
  services?: AnyObject;
  /** rerank and decide answered by the gateway itself, the default since gateway 0.57.0 (a container service above is the alternative): per capability { provider (embedded | container | remote | none — who serves it now), model (when embedded), models: [{ id, label, mb, languages, note }] (the curated list a person may pick; the first is the default), threads, state (idle | downloading | loading | ready | down), progress?, error? }. Pick one with POST /config capabilities.<id> { provider: 'embedded', model } or turn it off with { provider: 'none' }. */
  inProcess?: AnyObject;
}

export interface RuntimeActionResult {
  ok: boolean;
  error?: string;
  already?: boolean;
  url?: string;
  answering?: boolean;
  install?: AnyObject;
  /** The capabilities the service now stands behind (gateway 0.20+). */
  provides?: Array<string>;
  /** The model the container runs, on a start or a model pick (gateway 0.22+). */
  model?: string;
  /** A model pick re-created a running container. */
  restarted?: boolean;
  /** A model pick that fits but is tight for the engine's memory. */
  note?: string;
  /** `delete-model` (gateway 0.172+): the bytes removed from the disk. */
  freed?: number;
  /** `delete-model`: how many files and folders went. */
  removed?: number;
  plan?: RuntimePlan;
}

export interface RuntimeRecipe {
  ok: boolean;
  /** owner/name:QUANT — what to pass as the service's model. */
  model: string;
  quant: string;
  /** The weights' general.architecture; null when the header could not be read. */
  arch?: string | null;
  layout?: "main" | "alt";
  /** The weights file in the repo (the first shard of a split model). */
  main?: string;
  /** Bytes of the weights for this quant. */
  size?: number;
  /** Weights + projector + draft against about three quarters of the memory; null when the memory is unknown. */
  fits?: boolean | null;
  ramGB?: number;
  quants: Array<{
    quant: string;
    size: number;
    fits?: boolean | null;
  }>;
  projector?: null | {
    path: string;
    size?: number;
  };
  draft?: null | {
    path: string;
    size?: number;
    /** llama-server --spec-type: draft-dspark, draft-mtp, draft-eagle3, draft-dflash or draft-simple. */
    spec: string;
  };
}

/** Whether a local model fits in memory (gateway 0.74+) — `GET /v1/runtime/plan`, and on a start the live-memory check refused. */
export interface RuntimePlan {
  ok: boolean;
  service?: string;
  model?: string;
  /** Weights + KV cache + 10% headroom. */
  needMB?: number;
  weightsMB?: number;
  /** The KV cache for the context; null when the model's config.json is not on disk. */
  kvMB?: number;
  context?: number;
  contextCounted?: boolean;
  source?: "heatwatch" | "total-memory";
  fits?: boolean;
  /** Heatwatch's answer; null without it. */
  live?: {
    fits?: boolean;
    needMB?: number;
    availableMB?: number;
    shortfallMB?: number;
    fitsGPULimit?: boolean;
    gpuWiredLimitMB?: number;
    /** The apps to close to make room. */
    close?: Array<string>;
  };
  /** One sentence for the person. */
  advice?: string;
}

export interface CapabilitiesDocument {
  capabilities: Array<Capability>;
  server: {
    name: string;
    version: string;
    /** Where this provider's egress audit is served. */
    audit?: string;
  };
}

export interface Capability {
  id: "detect" | "decide" | "rerank" | "embed" | "stt" | "tts" | "search" | "read" | "ocr";
  /** The standard route for this capability on this provider. */
  route: string;
  /** Model capabilities (detect, decide, rerank, embed, stt, tts): the models offered. Required for those. */
  models?: Array<string>;
  /** Provider capabilities (search, read): the providers offered — a SearXNG, a SERP scraper, an extractor. Required for those. */
  providers?: Array<string>;
  /** One of `models`, or of `providers`. */
  default?: string;
  /** detect: the loaded model's label vocabulary, BIOES prefixes stripped. Empty until a model is loaded. */
  labels?: Array<string>;
  /** detect: the tokenizer's limit; null when effectively unbounded. */
  maxTokens?: number | null;
  requirements?: AnyObject;
  stats?: CapabilityStats;
  /** state (off | loading | downloading | ready | error | external), name, dtype, error… */
  runtime?: AnyObject;
  /** stt: the session route for live dictation. */
  streaming?: string;
  /** tts: the voices route. */
  voices?: string;
}

export interface CapabilityStats {
  calls: number;
  p50Ms?: number;
  p95Ms?: number;
  maxMs?: number;
  lastMs?: number;
  charsPerSec?: number | null;
}

export interface KeptAudio {
  /** Sessions kept. */
  count: number;
  /** Their size on disk. */
  bytes: number;
  /** Where they are, on this computer. */
  folder: string;
  /** Kept sessions still being recorded. */
  open: number;
  /** This gateway can delete one meeting's audio (0.238.0+). */
  forgets?: boolean;
  /** Newest first (at most 200). */
  sessions: Array<{
    id?: string | null;
    dir: string;
    startedAt?: number | null;
    endedAt?: number | null;
    seconds?: number | null;
  }>;
}

export interface KeptAudioRemoved {
  ok?: boolean;
  /** Sessions deleted. */
  removed: number;
  /** Sessions that could not be deleted; tried again at the next deletion or sweep. */
  failed: number;
  /** Sessions still recording; deleted when they end. */
  recording: number;
}

export interface DictationEditRequest {
  /** One finished utterance from speech-to-text, as heard (up to 2,000 characters). */
  utterance: string;
  /** What this dictation wrote so far; only its last 4,000 characters are read. */
  text?: string;
  /** The speech session the utterance was heard on. When that session is kept (opened with `keep: true`), the decision — the line heard, the command, what the shared rules type — is written beside its audio; nothing is written for one that is not kept. */
  session?: string;
  /** Where the utterance was said, for the kept record's typed text (events dictation-edit.js). Absent: dictation. */
  capture?: "dictation" | "room" | "meeting";
}

export interface DictationEditDecision {
  kind: "text" | "scratch" | "replace" | "change" | "rename_speaker" | "language" | "transform" | "transform_stop";
  /** scratch / replace / transform: how much it covers; from_now_on (transform) is a standing mode. */
  scope?: "last_sentence" | "last_paragraph" | "all" | "from_now_on";
  /** replace: the new words, as the utterance spells them. */
  text?: string;
  /** change: the written words to swap. */
  find?: string;
  /** change: what they become. */
  to?: string;
  /** rename_speaker: the label, e.g. 'Speaker 3'. */
  speaker?: string;
  /** rename_speaker: who that speaker is. */
  name?: string;
  /** language: an ISO 639-1 code. */
  language?: string;
}

export interface DictationEditStatus {
  /** ready, loading, downloading, error or off (not started yet). */
  state: string;
  ok?: boolean;
  model: string;
  error?: string | null;
  /** false on the standalone binary, which cannot run the model. */
  available?: boolean;
  approxMB?: number;
  enabled: boolean;
  onDisk: boolean;
  configured?: boolean;
}

export interface DictationEditResponse {
  decision: DictationEditDecision;
  /** The model's probability for the kind; an instruction under 0.9 is already answered as text. */
  confidence: number;
  /** When the answer is text: the likeliest command, if at least 5 % likely — a near-miss for the activity log (a line read as words at 0.899, change behind it). Absent otherwise. Since gateway 0.173.6. */
  heard?: string;
  /** How likely `heard` was. Since gateway 0.173.6. */
  heardConfidence?: number;
  ms?: number;
  model?: string | null;
  /** The engine's state: ready, loading, downloading, error or off. */
  state: string;
}

export interface DetectRequest {
  text: string;
  /** A model this provider lists; 404 otherwise. */
  model?: string;
  /** Keep only these of the model's labels. */
  labels?: Array<string>;
  /** Refused before running if the provider's record predicts it cannot be met. */
  budgetMs?: number;
  /** Return every span the provider finds, second-guessing none (redaction strictness 'strict'). A provider that does not filter ignores it. Since gateway 0.76.0. */
  strict?: boolean;
}

export interface DetectedEntity {
  value: string;
  /** The model's own label. */
  type: string;
  /** Character offset into the request text. */
  start: number;
  end: number;
  score: number;
}

export interface DetectResponse {
  entities: Array<DetectedEntity>;
  model: string;
  ms: number;
  runtime?: AnyObject;
}

export interface RerankRequest {
  query: string;
  documents: Array<string>;
  /** Return only the best this many. */
  top_n?: number;
  /** The model this provider serves; 404 otherwise. */
  model?: string;
  /** Refused before dialling if the gateway's record predicts it cannot be met. */
  budgetMs?: number;
}

export interface RerankResult {
  /** Into the request's documents. */
  index: number;
  relevance_score: number;
}

export interface RerankResponse {
  /** Distinct indexes, best first; at most top_n. */
  results: Array<RerankResult>;
  model: string;
  ms: number;
}

export interface DecideOption {
  value: string;
  /** What the option means — travels to the model as its criterion. */
  describe?: string;
}

export interface DecideQuestion {
  type: "choice" | "score" | "noul";
  instructions: string;
  /** choice: the values to pick from; score: the rubric, in order. A noul has none. */
  options?: Array<string | DecideOption>;
}

export interface DecideRequest {
  /** The text judged. */
  state: string;
  /** Keyed by identifier ([A-Za-z_][A-Za-z0-9_]*). */
  questions: {
    [key: string]: DecideQuestion;
  };
  /** The model this provider serves; 404 otherwise. */
  model?: string;
  budgetMs?: number;
}

export interface DecideAnswerOption {
  /** A string (choice, score rubric entry) or a boolean (noul). */
  value: unknown;
  p: number;
}

export interface DecideAnswer {
  /** choice: the option picked; score: a number on the rubric; noul: a boolean. */
  value: unknown;
  /** The probability of `value` — read it as one only when the response says `calibrated`. */
  p: number;
  /** The whole distribution. */
  options: Array<DecideAnswerOption>;
  /** The provider's own confidence, when it reports one. */
  confidence?: number;
}

export interface DecideResponse {
  /** One per question asked, under the same key. */
  answers: {
    [key: string]: DecideAnswer;
  };
  model: string;
  ms: number;
  /** Whether `p` is a calibrated probability. false for a zero-shot NLI concentration. */
  calibrated?: boolean;
}

export interface WebSearchRequest {
  q: string;
  limit?: number;
  /** en or en-US; honoured by SearXNG. */
  lang?: string;
  /** A hostname — the site: operator. */
  site?: string;
  /** Honoured by SearXNG (time_range); week maps to month. */
  freshness?: "day" | "week" | "month" | "year";
  /** Read the top N results in this request. */
  read?: number;
  /** One of the providers `GET /v1/capabilities` lists for `search`; 404 otherwise. */
  provider?: string;
  budgetMs?: number;
  /** Ask several engines at once for this search: `auto` (when it pays — a question about today, a slow engine, a weak answer), `always`, `never`. Default: the person's setting (Auto). Since gateway 0.233.0. */
  fanout?: "auto" | "always" | "never";
  /** Research the question: asked a few ways, the top pages read in full, one link followed from an index page, a second round when the pages do not answer. `read` is ignored and `budgetMs` is the whole pass's budget (45 000 ms when absent). Since gateway 0.245.0; an older gateway ignores it. */
  deep?: boolean;
}

export interface WebSearchResult {
  rank: number;
  url: string;
  title: string;
  snippet: string;
  /** The engine that produced it (SearXNG: the first of `engines`; serp: the engine asked — `duckduckgo`, `startpage`, `bing`, or `api:<id>` for a search API such as `api:exa`). Since gateway 0.79.0 every result carries it; the provider id when nothing finer is known. */
  engine?: string;
  /** The kind of door it came through: `gateway` · `searxng` · `api` (a search API) · `page` (a results page read) · `browser` (the person's own browser). A client meeting a value it does not know shows it as it is. Since gateway 0.79.0. */
  via?: string;
  /** Every engine that returned it — SearXNG's own, or (since gateway 0.233.0) the engines a fan-out asked. */
  engines?: Array<string>;
  /** SearXNG's fused score. */
  score?: number;
  publishedDate?: string;
  /** Present for the top `read` results. Never on a researched search (`deep`), whose results carry `text`. */
  read?: ReadResponse;
  /** A researched search (`deep`, gateway 0.245.0+): the source's date and how much of it was read, in the gateway's own words — and, for a page reached by following a link, the rank of the source that linked it. */
  note?: string;
  /** A researched search: how much of the source was read — `full` · `parts` (a long page: the passages that match the question) · `cut` (only its beginning could be read) · `engine` (not opened: the text the search engine sent) · `snippet` (it could not be read: the search snippet) · `unread` (not opened: the search snippet). A client meeting a value it does not know shows it as it is. Since gateway 0.245.0. */
  state?: string;
  /** A researched search: the source's date as `YYYY-MM-DD`, when the page or its result states one. Since gateway 0.245.0. */
  date?: string;
  /** A researched search: what was read of the page, for a `state` of `full`, `parts`, `cut` or `engine` — untrusted page text, as plain data. Absent for `snippet` and `unread`, whose words are in `snippet`. Since gateway 0.245.0. */
  text?: string;
}

/** What a researched search (`deep`) did — counts, the queries asked and the verdict. Nothing a page wrote is in it but the figures under `agree` and `differ`. */
export interface WebSearchInquiry {
  /** Every query that was asked, in order — the question as written first. */
  queries: Array<string>;
  /** Rounds of searching and reading. */
  rounds?: number;
  /** Pages opened and read (`full`, `parts` or `cut`). */
  read: number;
  /** Pages reached by following one link from an index page. */
  hops?: number;
  /** Whether what was read carries the question — the model's verdict when there is one, else the rule's (the share of the question's words the pages read carry). */
  covered?: boolean;
  /** `yes`, `partly` or `no` when a model on the host judged the pages; empty when none did. The gateway's own route asks no model (0.245.x): empty. */
  verdict?: string;
  /** The share of the question's words the pages read carry. Absent when nothing came back. */
  share?: number;
  /** Figures the question is about that two or more sources state. */
  agree?: Array<{
    /** The figure as written, with its unit. */
    shown?: string;
    /** The ranks of the sources that state it. */
    sources?: Array<number>;
  }>;
  /** One unit with different values across sources — offered to be checked, never settled here. */
  differ?: Array<{
    unit?: string;
    values?: Array<{
      shown?: string;
      /** The source's rank. */
      rank?: number;
    }>;
  }>;
  /** What the inbound cleaner met in the pages, by code and count only — never the text. */
  findings?: Array<{
    code?: string;
    count?: number;
  }>;
  /** How many times the cleaner found text addressed to an assistant rather than a reader (the `addressed-to-assistant` finding). The text is still returned, as data. */
  flagged?: number;
  ms?: number;
}

export interface WebSearchResponse {
  results: Array<WebSearchResult>;
  /** SearXNG's direct answers, when it had any. */
  answers?: Array<string>;
  suggestions?: Array<string>;
  /** What was actually asked. */
  engines?: Array<string>;
  /** SearXNG engines that did not answer. */
  unresponsive?: Array<string>;
  /** Layer-1 redaction removed something from the query. */
  redacted?: boolean;
  /** The query as sent, when `redacted`. */
  query?: string;
  provider: string;
  ms: number;
  trail?: SearchTrail;
  /** Present when several engines were asked at once (since gateway 0.233.0): why (`fresh` · `slow` · `weak` · `always`) and which. Gateways 0.236.0 and later may also have sent `learning`; it is no longer sent. */
  fanout?: {
    why?: string;
    engines?: Array<string>;
  };
  /** What a results page read in a browser said beside its results (since gateway 0.243.0): bounded plain text and its related searches — never markup, never an address. Untrusted, as the results are. */
  page?: {
    /** The engine whose results page it was. */
    engine: string;
    text?: string;
    related?: Array<string>;
  };
  /** A researched search (`deep`, gateway 0.245.0+): how many searches were run and pages read, and how the sources are to be treated — the gateway's own words, for a caller to put OUTSIDE whatever it marks as page text. */
  lead?: string;
  /** A researched search: one line per figure that more than one source states, and per figure that differs between sources, each with its source's rank. Absent when there is nothing to compare. Since gateway 0.245.0. */
  compare?: string;
  /** Present on a researched search (`deep`) only. Since gateway 0.245.0. */
  inquiry?: WebSearchInquiry;
}

export interface SearchStatus {
  engines: Array<{
    /** `searxng`, a results page (`bing`, `duckduckgo`…) or `api:<id>`. */
    id: string;
    name: string;
    kind: string;
    enabled: boolean;
    /** The person put it here; otherwise its place is Auto (its score). */
    pinned: boolean;
    score?: number;
    success?: number;
    searches?: number;
    ms?: number;
    lastFailure?: string;
    lastFailureAt?: number;
    windows?: {
      [key: string]: {
        cap?: number;
        used?: number;
        headroom?: number;
        source?: "provider" | "declared";
      };
    };
    allowance?: {
      left?: number;
      limit?: number;
      resetAt?: number;
      source?: "provider" | "counted";
      period?: string;
      reserve?: boolean;
    };
    restingUntil?: number;
    reason?: string;
  }>;
  /** The person's pins, first to last. */
  order: Array<string>;
  spread?: boolean;
  fanout: "auto" | "always" | "never";
  resting?: Array<SearchTrailResting>;
  /** `off` · `unknown` · `ready` · `down`. */
  searxng?: string;
  /** Which browser, if any, reads a results page that refused a plain request. Since gateway 0.243.0. */
  browser?: {
    /** What the person chose: `own` (the default) · `separate` · `off`. */
    setting?: string;
    /** What reads them now: `own` (their browser, in the background) · `separate` (the gateway's own profile) · `http` (no browser). */
    lane?: string;
    /** The same in a sentence, for a person. */
    says?: string;
    own?: {
      connected?: boolean;
      reads?: boolean;
    };
    separate?: {
      available?: boolean;
    };
  };
}

/** What the search did — each provider and engine asked, what it did, which are resting — and how it ended. Optional on every response that carries it; an older gateway sends none. Since gateway 0.79.0. */
export interface SearchTrail {
  /** How it ended: `answered` (results came back) · `nothing` (engines answered, none had anything) · `blocked` (every engine asked refused or timed out) · `resting` (nothing was asked: every engine is resting after earlier refusals) · `offline` (every engine failed at the network) · `no-engines`. A client meeting a value it does not know treats it as no results. */
  status: string;
  /** In the order asked: the provider tried first (`searxng`, or each engine and API `serp` asked), then the other provider when the first came back empty. */
  asked: Array<SearchTrailAsk>;
  /** Engines resting after refusing earlier, and until when. */
  resting: Array<SearchTrailResting>;
}

export interface SearchTrailAsk {
  /** The engine or provider asked — `searxng`, `serp`, `duckduckgo`, `startpage`, `bing`, `api:<id>`. */
  id: string;
  /** `answered` · `empty` (answered, found nothing) · `refused` (a refusing status, a timeout or no answer at all) · `cancelled` (a fan-out had its answer first; since gateway 0.233.0). */
  outcome: string;
  /** Why it refused: `rate-limit` · `quota` · `key` · `challenge` (a bot check) · `js-only` · `blocked` · `timeout` · `network` · `server` · `paced` (held back at its own cap). Since gateway 0.233.0. */
  reason?: string;
  /** `browser` when the results page was read in a browser. */
  via?: string;
  ms?: number;
  /** How many results it returned. */
  found?: number;
  /** The HTTP status of a refusal (429, 403, …), when there was one. */
  status?: number;
  /** It did not answer within its share of the budget. */
  timedOut?: boolean;
  /** It failed at the network — no status at all. */
  network?: boolean;
}

export interface SearchTrailResting {
  /** The resting engine. */
  id: string;
  /** When it may be asked again, ms since epoch. */
  until: number;
}

export interface OcrReaders {
  readers: Array<{
    /** What `reader` takes. */
    id: string;
    label?: string;
    where: "device" | "trusted" | "any";
    /** `ocr` (a model made to read pages), `system` or `model` (a chat model that sees). More may come. */
    kind: string;
  }>;
  /** What `auto` means now. */
  default?: string | null;
  /** The most pages one call reads. */
  maxPages: number;
}

export interface OcrRequest {
  /** The file name; the bytes decide what it is. */
  name?: string;
  /** The PDF or image, base64. At most 64 MB decoded. */
  data: string;
  /** Which pages, 1-based. Absent: the first ones. */
  pages?: Array<number>;
  /** `auto` (the default), `system`, or a reader's `id`. */
  reader?: string;
  /** `true` allows a reader outside this machine and network to be sent the page. */
  cloud?: boolean;
}

export interface OcrPage {
  page: number;
  /** Markdown, each table where it stood. */
  text: string;
  /** The page's tables as data: `rows` and `cols` (how many), `head` (how many rows are the heading) and `cells`, each `{ r, c, rs?, cs?, text }`. */
  tables?: Array<{
    [key: string]: unknown;
  }>;
  /** Why this page has no text. */
  error?: string;
}

export interface OcrResponse {
  /** SHA-256 of the bytes. */
  hash: string;
  /** Who read. */
  reader: string;
  /** Where it runs. */
  where: "device" | "trusted" | "any";
  /** How many pages the document has. */
  of: number;
  pages: Array<OcrPage>;
  ms: number;
}

/** Either `name` + `data` (open a document) or `hash` + `page` (read one page of an open document). */
export interface ExtractRequest {
  /** The file name — its extension helps tell office formats apart. */
  name?: string;
  /** The client's guess at the type (e.g. `pdf`, `docx`); the bytes decide. */
  type?: string;
  /** The whole file, base64. At most 64 MB decoded. */
  data?: string;
  /** The `hash` an open call returned. */
  hash?: string;
  /** The page to read, 1-based. */
  page?: number;
  /** Refused before parsing if the worker's record predicts it cannot be met. */
  budgetMs?: number;
}

export interface ExtractResponse {
  /** SHA-256 of the bytes — the document's identity for page calls. */
  hash: string;
  /** What the bytes are: pdf, docx, xlsx, pptx, odt, ods, odp, md, txt, csv, html. */
  type: string;
  pages: number;
  /** The document's own title, when it declares one; else empty. */
  title?: string;
  /** A PDF with no text layer: its pages are empty and need OCR: `/v1/ocr` reads them. */
  scanned?: boolean;
  /** Present on a page call. */
  page?: number;
  /** The page's text, on a page call. May be empty. With `markdown`, headings are Markdown (`## Section`). */
  text?: string;
  /** The pages' headings are written as Markdown (`##`, `###` …) — a PDF's headings found by size, by its own outline and by numbered titles; its running headers and footers are left out of the text. Absent: plain text. */
  markdown?: boolean;
  /** Per page, the page number printed on it (`'17'`, `'iv'`), read from its running header or footer; `null` where none is printed. Index 0 is page 1. */
  labels?: Array<string | null>;
  /** The document's own outline (a PDF's bookmarks), two levels deep. */
  outline?: Array<ExtractOutlineEntry>;
  /** `chatpanel-extract`. */
  provider: string;
  ms: number;
}

export interface ExtractOutlineEntry {
  title: string;
  /** The page it points at (1-based); 0 when it points nowhere. */
  page: number;
  /** 1 for a top-level entry, 2 under it. */
  level: number;
}

export interface ExtractContextRequest {
  /** The question the documents are read for — its content words pick the pages of a long document. */
  question: string;
  /** Each document as its bytes (`name` + `data`, optionally `type`) or as the `hash` `/v1/extract` returned for one already open (optionally `name`, the title the block shows). */
  documents: Array<{
    name?: string;
    type?: string;
    data?: string;
    hash?: string;
  }>;
  /** The answering model's window in tokens — sizes the share the documents may take. Absent: a small window's share. */
  window?: number;
  /** The share outright, in characters; overrides `window`. */
  budgetChars?: number;
}

export interface ExtractContextResponse {
  /** The block to put BEFORE the question; null when nothing could be read. */
  attachment: {
    kind?: "prefetch";
    prefetch?: "document";
    title?: string;
    /** Per document: a one-sentence head naming it and its pages (a sentence, not a tag — an on-device model judges the prompt's language before reading it), then `--- page n ---` and that page's text. */
    text?: string;
    chars?: number;
    cites?: Array<{
      title?: string;
      page?: number;
    }>;
    docs?: Array<{
      id?: string;
      title?: string;
      of?: number;
      pages?: Array<number>;
      how?: "whole" | "pages";
    }>;
  };
  read: Array<{
    id?: string;
    title?: string;
    /** The document's page count. */
    of?: number;
    /** The pages in the block. */
    pages?: Array<number>;
    how?: "whole" | "pages";
    /** The document's hash — reuse it on the next call. */
    hash?: string;
  }>;
  skipped: Array<{
    id?: string;
    title?: string;
    why?: string;
  }>;
  how: "whole" | "pages" | "none";
  budgetChars: number;
  /** `chatpanel-extract`. */
  provider: string;
  ms: number;
}

export interface EmbedRequest {
  /** A string, or 1–256 strings. */
  input: string | Array<string>;
  /** The model `GET /v1/capabilities` lists for `embed`; 404 otherwise. */
  model?: string;
  /** What the texts are — a model with instruction prefixes (E5) prefixes each accordingly. */
  kind?: "query" | "passage";
  budgetMs?: number;
}

export interface EmbedResponse {
  object: "list";
  data: Array<{
    object: "embedding";
    index: number;
    /** Unit length. */
    embedding: Array<number>;
  }>;
  model: string;
  usage?: {
    prompt_tokens?: number;
    total_tokens?: number;
  };
  ms: number;
}

export interface KbAccess {
  /** `all`, or the agent names (lower-case) that may use the base — the owner always may. */
  agents: "all" | Array<string>;
}

export interface KbAccessRequest {
  /** `all`, or the agent names to grant. */
  agents: "all" | Array<string>;
}

export interface KbAccessResponse {
  access: KbAccess;
}

/** A base's own instructions for the model that answers from it, set by its administrator. */
export interface KbInstructions {
  text: string;
  /** `off`: a person's own instructions are not sent with this base. */
  personal: "allow" | "off";
  /** When they were last set (ms since the epoch). */
  at?: number;
}

export interface KbSight {
  /** `auto`, `off`, or the id of a model that can look at a page. */
  model: string;
  /** Allow a model that runs outside this machine and network: the page is sent to it as it is. */
  cloud?: boolean;
}

export interface KbSightResponse {
  sight: KbSight;
  /** The model that would be asked now; '' when none can. */
  by: string;
  /** Pages still to be shown to it. */
  waiting: number;
}

export interface KbStructureRequest {
  /** Model id used to map document structure (e.g. claude/haiku). */
  model: string;
  /** Optional subset of document ids to map; defaults to all documents in the base. */
  docs?: Array<string>;
  /** Rebuild even when stored anchors match the current document hash and structure version. */
  force?: boolean;
}

export interface KbStructureResponse {
  /** Persisted document structure objects keyed by document id. */
  anchors: {
    [key: string]: unknown;
  };
}

export interface KbStructureBuildResponse {
  built: number;
  skipped: number;
  errors: Array<{
    doc?: string;
    error?: string;
  }>;
  anchors: {
    [key: string]: unknown;
  };
}

export interface KbInstructionsRequest {
  /** '' clears them. */
  text?: string;
  personal?: "allow" | "off";
}

export interface KbInstructionsResponse {
  instructions: KbInstructions;
  /** May this caller set them — the gateway's token, not a team copy. A client draws one box for a person's own base, the administrator's read-only beside the person's own otherwise. */
  canInstruct?: boolean;
}

export interface KbOkResponse {
  ok: boolean;
}

export interface KbList {
  /** With `view=card` (gateway 0.147.0). */
  cards?: Array<KbCard>;
  /** With `view=card`, for the owner: each configured gateway's bases, or why it did not answer. */
  remote?: Array<{
    gateway?: string;
    id?: string;
    host?: string;
    cards?: Array<KbCard>;
    error?: string;
  }>;
  kbs?: Array<{
    id: string;
    name: string;
    docs: number;
    updatedAt?: number;
    vectors?: number;
    model?: string;
    access?: KbAccess;
  }>;
}

/** A step in the order of authority: a tag, several tags of equal standing, or `{ tags, always }`. */
export type KbPreferGroup = string | Array<string> | {
  tags: Array<string>;
  /** An extraction reads this step even when an earlier one answered — for what amends it. */
  always?: boolean;
};

/** What a base is read from. `tags`/`docs`: only these. `notTags`/`notDocs`: never these, whatever else allows them. A request's own filters narrow it further; `filters.policy: off` looks past it. */
export interface KbPolicy {
  tags?: Array<string>;
  notTags?: Array<string>;
  docs?: Array<string>;
  notDocs?: Array<string>;
  /** The order of authority, the first step the most authoritative. */
  prefer?: Array<KbPreferGroup>;
}

/** The facts a base is read for. A key not named here is dropped. An empty object clears the catalog. */
export interface KbCatalog {
  id?: string;
  version?: string;
  title?: string;
  /** How to read these documents, told to the model with every field. */
  guide?: string;
  groups?: Array<KbCatalogGroup>;
  fields?: Array<KbCatalogField>;
}

export interface KbCatalogGroup {
  id: string;
  title?: string;
  /** Who reads these fields. */
  role?: string;
  roleTitle?: string;
  /** How to read this group's fields. */
  guide?: string;
}

export interface KbCatalogField {
  /** Its own within the group; where groups share it, an extraction calls it `group/id`. */
  id: string;
  title?: string;
  meaning?: string;
  group?: string;
  type?: "string" | "number" | "integer" | "boolean" | "enum" | "date";
  unit?: string;
  /** The choices of an `enum`: words, or `{ value, meaning }`. */
  values?: Array<string | KbCatalogChoice>;
  /** As returned: what each choice stands for. */
  means?: {
    [key: string]: string;
  };
  many?: boolean;
  min?: number;
  max?: number;
  /** One of the few to read first. */
  core?: boolean;
  /** The words documents use for it: searched. */
  terms?: Array<string>;
  /** What it is mistaken for: told to the model, never searched. */
  avoid?: Array<string>;
  /** The headings documents usually set it out under: told to whoever chooses among titles. */
  headings?: Array<string>;
  guide?: string;
  /** The id of the field it repeats. */
  sameAs?: string;
}

export interface KbCatalogChoice {
  value: string;
  meaning?: string;
}

export interface KbCatalogResponse {
  catalog: KbCatalog | null;
}

/** The catalog a base keeps, counted. */
export interface KbCatalogSummary {
  id?: string;
  version?: string;
  title: string;
  groups: number;
  fields: number;
  core: number;
}

export interface KbPolicyResponse {
  policy: KbPolicy | null;
}

/** The documents it is for - `docs`, `urls`, `withTag` - and what is known of them. `null` clears a key. */
export interface KbMark {
  docs?: Array<string>;
  /** Every version of what is published there. */
  urls?: Array<string>;
  withTag?: string;
  tags?: Array<string> | null;
  addTags?: Array<string>;
  removeTags?: Array<string>;
  validFrom?: string | null;
  validTo?: string | null;
  /** What the dates rest on. */
  basis?: string | null;
  /** Published, not adopted: it holds on no day. */
  proposed?: boolean | null;
  /** Kept, and never read. */
  excluded?: boolean | null;
  /** Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused. */
  official?: string | null;
  /** Why it is excluded. */
  why?: string | null;
  /** Pages that say where the rest is, beyond those found; or one found that is none (`off`). Replaces what was said before. */
  guides?: Array<KbGuideMark> | null;
}

export interface KbMarksRequest {
  marks: Array<KbMark>;
}

export interface KbMarksResponse {
  /** Document ids. */
  changed: Array<string>;
  /** Ids and addresses that name no document here. */
  missing: Array<string>;
  kb?: KbStatus;
}

/** Whether a document holds today, since when, and what that rests on. */
export interface KbStanding {
  /** Only `in_force` is read by a search that asks for nothing else. */
  state: "in_force" | "replaced" | "ended" | "not_yet" | "proposed" | "excluded";
  from?: string;
  /** The first day it no longer holds. */
  to?: string;
  /** False: nobody stated its first day. It is read, and it is not proof. */
  dated: boolean;
  basis?: string;
  /** The document that replaced it. */
  by?: string;
  why?: string;
}

/** Structure filters (gateway 0.147.0): only passages on pages [from, to], with a printed page label, in a section whose path contains a string, of one form, in documents of these types. */
export interface KbFilters {
  pages?: Array<number>;
  label?: string;
  section?: string;
  form?: "prose" | "list" | "table";
  types?: Array<string>;
  docs?: Array<string>;
  /** Never these (gateway 0.207.0+). */
  notDocs?: Array<string>;
  /** Only documents with one of these tags (gateway 0.207.0+). */
  tags?: Array<string>;
  /** Never documents with one of these tags (gateway 0.207.0+). */
  notTags?: Array<string>;
  /** `off`: look past the base's saved policy (gateway 0.207.0+). */
  policy?: "on" | "off";
  /** Read each document's version that held on this day (gateway 0.203.0+); without it, the one that holds now. */
  asOf?: string;
  /** `all`: every version, the past ones marked `past` (gateway 0.203.0+). */
  versions?: "current" | "all";
}

export interface KbCard {
  id: string;
  name: string;
  /** `team`: copied from a bucket by revision; `remote`: held on another gateway. */
  kind: "local" | "team" | "remote";
  /** The gateway that holds a remote base. */
  gateway?: string;
  docs?: number;
  pages?: number;
  chunks?: number;
  vectors?: number;
  entities?: number;
  notes?: number;
  /** Percent of passages meaning search reaches. */
  coverage?: number;
  types?: Array<{
    type?: string;
    docs?: number;
    chunks?: number;
    share?: number;
  }>;
  records?: KbRecordCounts;
  strip?: Array<{
    section?: string;
    doc?: string;
    chars?: number;
    share?: number;
    table?: boolean;
  }>;
  health?: Array<{
    id?: string;
    severity?: "ok" | "info" | "warn" | "risk";
    label?: string;
    value?: number;
    action?: string;
  }>;
  pill?: {
    severity?: string;
    label?: string;
  };
  updatedAt?: number;
  syncedAt?: number;
  team?: {
    revision?: number;
    builtAt?: number;
    builtBy?: string;
    /** The store, its region, the bucket and prefix — never a key. */
    where?: {
      [key: string]: unknown;
    };
    freshness?: {
      state?: "current" | "updating" | "behind" | "offline" | "never";
      label?: string;
      [key: string]: unknown;
    };
  };
  /** Whether this computer has a file to show. */
  reveal?: boolean;
  [key: string]: unknown;
}

export interface KbWholeGraph {
  nodes: Array<{
    id?: string;
    kind?: string;
    label?: string;
    count?: number;
    weight?: number;
    doc?: string;
  }>;
  edges: Array<{
    from?: string;
    to?: string;
    kind?: string;
    weight?: number;
  }>;
  communities: Array<{
    id?: string;
    label?: string;
    members?: Array<string>;
    size?: number;
  }>;
  total?: {
    nodes?: number;
    edges?: number;
  };
  /** The Library only: every thing it holds, each beside the names it says. */
  items?: Array<{
    id: string;
    /** Its title. */
    label: string;
    type?: string;
    kind: "videos" | "meetings" | "notes" | "chats";
    date?: number;
    /** Ids of `nodes`, the ones it is most about first. */
    near?: Array<string>;
  }>;
}

export interface KbPageStrip {
  doc: string;
  title?: string;
  pages: Array<{
    page?: number;
    label?: string;
    passages?: number;
    chars?: number;
    forms?: {
      prose?: number;
      list?: number;
      table?: number;
    };
  }>;
}

/** A document id, the index of a kept folder, or nothing (the base's folder). */
export interface KbRevealRequest {
  doc?: string;
  source?: number;
}

export interface KbRevealResponse {
  ok: boolean;
  revealed: "file" | "folder" | "index";
}

export interface ContextRequest {
  query: string;
  sources?: Array<string>;
  filters?: KbFilters;
  max_tokens?: number;
  limit?: number;
  deadline_ms?: number;
  rerank?: boolean;
  /** When set to fast/strict/formal, attaches a cryptographic Evidence Manifest and provider completeness certificate. */
  verify?: "off" | "fast" | "strict" | "formal";
}

export interface ContextChunk {
  id: string;
  source: {
    /** kb, web, bedrock, gw. */
    type: string;
    /** The base id, the engine, the provider id. */
    provider: string;
    /** kb://<base>/<passage>, a web url, an s3:// location. */
    uri?: string;
    name?: string;
    /** The other gateway that answered, when one did. */
    gateway?: string;
  };
  title?: string;
  content: string;
  /** The provider's own score (not comparable across providers). */
  rawScore?: number;
  /** 0–1 within this answer, after fusion. */
  score: number;
  tokens: number;
  at?: number;
  /** For a passage: kb, kbName, doc, page, label, section, form, cite, lanes. */
  meta?: {
    [key: string]: unknown;
  };
}

export interface ContextResponse {
  query?: string;
  chunks: Array<ContextChunk>;
  tokens: number;
  /** Ranked passages that did not fit max_tokens. */
  dropped?: Array<string>;
  providers: {
    [key: string]: {
      ms?: number;
      count?: number;
      error?: string;
      timedOut?: boolean;
      redacted?: boolean;
    };
  };
  reranked?: boolean;
  ms?: number;
  certificate?: VerificationCertificate;
}

export interface CloudProfileList {
  profiles: Array<{
    /** aws: the shared credentials file (any S3-compatible store, Bedrock) · oci: an OCI config profile (OCI Object Storage, its own API). */
    from: "aws" | "oci";
    name: string;
    region?: string;
    /** The profile's endpoint_url */
    endpoint?: string;
    usable: boolean;
    /** Why a profile cannot sign here. */
    why?: string;
  }>;
}

export interface ContextProviderList {
  providers: Array<{
    id: string;
    kind?: "bedrock" | "gateway" | "bucket";
    type: string;
    /** What to put in `sources`. */
    source?: string;
    name?: string;
    configured?: boolean;
    enabled?: boolean;
    remote?: boolean;
    host?: string;
    hasKey?: boolean;
    hasToken?: boolean;
    trusted?: boolean;
    [key: string]: unknown;
  }>;
}

/** One configured provider. bedrock: region, knowledgeBaseId, accessKeyId, secretAccessKey, sessionToken? · gateway: url (https), token, trusted? · bucket: provider (oci|r2|aws|minio|b2|custom), endpoint?, namespace? (OCI), accountId? (R2), region, bucket, prefix, addressing (path|virtual), role (replica|builder), kbId, pollMinutes, credentials { accessKeyId, secretAccessKey } or { profile, from: aws|oci } (a profile on the gateway's computer — GET /v1/context/profiles; an OCI config profile signs OCI's own API and finds the namespace itself). A Bedrock source may also name credentials { profile }. */
export interface ContextProviderEdit {
  id: string;
  kind?: "bedrock" | "gateway" | "bucket";
  name?: string;
  enabled?: boolean;
  remove?: boolean;
  [key: string]: unknown;
}

/** Where the gateway can send a turn — an API provider or a local CLI agent. The key is never returned. */
export interface Destination {
  /** Its name ("Example AI", "claude"). */
  id: string;
  type: "api" | "agent";
  models: Array<string>;
  /** api: the provider's base URL. */
  baseUrl?: string;
  /** api: the API shape it speaks. */
  protocol?: "openai" | "anthropic";
  /** api: a key is saved. */
  hasKey?: boolean;
  /** agent: the bridge agent that runs it. */
  agent?: string;
  /** Set when an engine the Runtime started serves it. */
  service?: string;
  /** Made from a panel endpoint; deleting that endpoint removes it. */
  fromEndpoint?: boolean;
  endpointId?: string;
  [key: string]: unknown;
}

export interface DestinationInput {
  /** Letters, numbers, spaces and . _ : @ + ( ) - ; no slashes. */
  id: string;
  type?: "api" | "agent";
  models?: Array<string> | string;
  /** api: required, http(s). */
  baseUrl?: string;
  protocol?: "openai" | "anthropic";
  /** api: write-only. Leave out to keep the saved one (same address only). */
  apiKey?: string;
  agent?: string;
}

export interface DestinationList {
  destinations: Array<Destination>;
}

export interface DestinationSaved {
  destination: Destination;
  /** The saved key was not kept because the address changed — ask for it again. */
  keyDropped: boolean;
}

export interface KbCreateRequest {
  /** Chosen by the caller; made up when absent. */
  id?: string;
  name?: string;
  /** `off`: words and graph only, no vectors. */
  embed?: "auto" | "off";
}

/** The pages that carry a picture, known from a PDF's first reading, and what became of them (`knowledge.pictures`). */
export interface KbDocumentPictures {
  found: number;
  described: number;
  /** Looked at, and nothing to say: a logo, a border. */
  nothing: number;
  failed: number;
  waiting: number;
  /** Statements left out because a figure in them is not on the page. */
  dropped: number;
  /** The pages that ARE a picture and whose writing nobody has read: `3787-4007, 84`. */
  unread?: string;
}

export interface KbDocument {
  id: string;
  title: string;
  pages: number;
  /** Pages past the reader's limit: in the file, not in the index (gateway 0.199.0+). */
  unread?: number;
  /** The pages that were read, when only some were asked for. */
  only?: string;
  tables?: KbDocumentTables;
  guides?: Array<KbGuide>;
  /** Pages of a PDF with a table the reader is not sure of. A model on this machine that sees is shown them when one can answer, in the background, and the document is read again with both readings: a table is laid out as the model saw it only where every figure is printed on the page. Who that model is: knowledge.setSight. */
  doubts?: Array<number>;
  /** Pages whose words were read off a picture: a scan, or a page whose text layer is not words. */
  offPicture?: Array<number>;
  /** Of them, those written out by the model the base names. */
  seenPages?: Array<{
    page: number;
    /** Of the words OCR read there, the share the model's page has too (0 to 1). */
    shared: number;
    /** How many words OCR read. With few, nothing speaks for or against the page. */
    witness: number;
  }>;
  pictures?: KbDocumentPictures;
  /** Passages. */
  chunks: number;
  type?: string;
  source?: {
    kind?: "file" | "url" | "bytes" | "text";
    path?: string;
    url?: string;
    name?: string;
  };
  addedAt?: number;
  /** What it is a version of. */
  work?: string;
  /** When the same content was last added again. */
  checkedAt?: number;
  validFrom?: string;
  /** The first day it no longer holds. */
  validTo?: string;
  /** The caller's own words for what it is — what `filters.tags`, a policy and `prefer` go by (gateway 0.207.0+). */
  tags?: Array<string>;
  /** Published, not adopted: it holds on no day (gateway 0.207.0+). */
  proposed?: boolean;
  /** What its dates rest on (gateway 0.207.0+). */
  basis?: string;
  /** Where it is published. */
  official?: string;
  excluded?: boolean;
  standing?: KbStanding;
  /** Another version holds now, or it has ended: kept, and left out of a search that does not ask for it. */
  past?: boolean;
}

export interface KbStatus {
  id: string;
  name: string;
  v?: number;
  createdAt?: number;
  updatedAt?: number;
  docs: number;
  chunks: number;
  notes: number;
  /** Notes awaiting acceptance. */
  proposed?: number;
  /** Documents an older reader read: a sync with `rebuild` reads them again. */
  readBefore?: number;
  vectors: number;
  /** The embedding model the vectors came from. */
  model?: string;
  dims?: number;
  embed?: "auto" | "off";
  entities: number;
  edges: number;
  /** The tightest provenance of its documents (`internal`, `web`, or empty). */
  reach?: string;
  access?: KbAccess;
  instructions?: KbInstructions;
  policy?: KbPolicy;
  catalog?: KbCatalogSummary;
  /** May this caller set the base's instructions (GET /v1/kb/{id} only). */
  canInstruct?: boolean;
  documents: Array<KbDocument>;
  records?: KbRecordCounts;
  /** On disk. */
  bytes?: number;
  /** The folder on disk — to a caller with the token only. */
  dir?: string;
}

export interface KbStatusResponse {
  kb: KbStatus;
  existed?: boolean;
  ok?: boolean;
}

export interface KbDocuments {
  documents: Array<KbDocument>;
}

/** One source: `name` + `data`, or `path`, or `files`, or `url`, or `text`. */
export interface KbAddRequest {
  /** The file name (with `data`); the title for `text` when none is given. */
  name?: string;
  /** A type hint (`pdf`, `docx`); the bytes decide. */
  type?: string;
  /** The whole file, base64, at most 64 MB decoded. */
  data?: string;
  /** A file or folder on this machine (token-gated). */
  path?: string;
  /** Many files on this machine in one call (token-gated, gateway 0.200.0+): the base is indexed and written once for all of them. One that cannot be read, or that says the same as a document already there, is in `skipped` with why. */
  files?: Array<KbAddFile>;
  /** With `files`: `false` answers once the words are indexed; vectors are made in the background (gateway 0.201.0+). */
  embed?: boolean;
  /** With a folder: walk subfolders. */
  recursive?: boolean;
  /** With a folder: only these extensions (`*.pdf`, `.md`). */
  include?: Array<string>;
  /** A public http(s) page, read as Markdown; a link to a video, as its transcript. */
  url?: string;
  /** Plain text or Markdown, up to 4 M characters. */
  text?: string;
  /** With `text`: the http(s) address it was read from (gateway 0.184.0+). The document opens there, and a transcript read from a video link is kept as that video, cited at its moments. */
  sourceUrl?: string;
  /** With a recording: how long the answer may be held before it is 202 (gateway 0.184.0+). Default 5000. */
  waitMs?: number;
  title?: string;
  /** Provenance to record on the document (`internal` narrows a turn that uses it). */
  reach?: string;
}

export interface KbAddFile {
  path: string;
  title?: string;
  /** The http(s) address it came from, kept with the document. Added again from the same address, unchanged content adds nothing and changed content is the next version of it (gateway 0.203.0+). */
  url?: string;
  /** Read only these pages of it — `1-386`, `2, 10-14`; they keep their numbers. For a file that reprints another document, or one no longer in force (gateway 0.205.0+). */
  pages?: string;
  /** What it is a version of, when its address does not say: editions published at addresses of their own. */
  work?: string;
  /** The day it took effect. Without one, the day it was first added stands in. */
  validFrom?: string;
  /** The first day it no longer holds. */
  validTo?: string;
  /** The caller's own words for what it is — what `filters.tags`, a policy and `prefer` go by (gateway 0.207.0+). */
  tags?: Array<string>;
  /** Published, not adopted: it holds on no day (gateway 0.207.0+). */
  proposed?: boolean;
  /** What its dates rest on (gateway 0.207.0+). */
  basis?: string;
}

export interface KbAddRunning {
  running: boolean;
  /** How far it is, as a sentence to pass on. */
  message: string;
  progress?: VideoProgress;
  /** Empty: nothing has been added yet. */
  added: Array<AnyObject>;
  skipped?: Array<AnyObject>;
}

export interface VideoProgress {
  stage?: "waiting" | "fetching" | "loading" | "transcribing";
  /** Seconds of the recording heard so far. */
  seconds?: number;
  /** Its length in seconds, once known. */
  of?: number;
  /** About how many seconds of work are left. */
  left?: number;
}

/** One of `url` or `path`. */
export interface VideoTranscriptRequest {
  /** An http(s) link: a YouTube video, a media file, or a page that plays one. */
  url?: string;
  /** The full path of a video or audio file on this machine (the owner's own client, on this machine). */
  path?: string;
  /** With `url`: addresses the person's own tab saw the page's player load, tried before the page. */
  media?: Array<string>;
  /** With `url`: what the page calls it. */
  title?: string;
  /** How long the answer may be held before it is 202. */
  waitMs?: number;
}

export interface VideoTranscriptResponse {
  transcript: VideoTranscript;
}

export interface VideoTranscript {
  title: string;
  url?: string;
  path?: string;
  language?: string;
  /** `captions`, or `speech`: a speech model's words, where a name may be misspelt. */
  source?: string;
  /** Transcribed from its sound. */
  heard?: boolean;
  durationSec?: number;
  /** Markdown: what it is, then `## Transcript` with a `[m:ss]` moment on each paragraph. */
  text: string;
  chars?: number;
}

export interface VideoTranscriptRunning {
  running: boolean;
  /** How far it is, as a sentence to pass on. */
  message: string;
  progress?: VideoProgress;
}

export interface KbAddResponse {
  added: Array<{
    id: string;
    title: string;
    pages: number;
    chunks: number;
    replaced?: boolean;
    /** A PDF with no text layer: indexed empty. */
    scanned?: boolean;
    /** Relative to the folder given. */
    path?: string;
    /** It is a version: the one before it, empty when it is the oldest. */
    follows?: string;
  }>;
  /** With `files`: those whose document is already here as it is (gateway 0.203.0+). `back`: an earlier version published again. */
  unchanged?: Array<{
    path: string;
    id: string;
    back?: boolean;
  }>;
  skipped: Array<{
    path?: string;
    url?: string;
    why?: string;
  }>;
  /** Passages given a vector in this call. */
  embedded?: number;
  kb: KbStatus;
  ms?: number;
}

/** The Library only, and only to a caller who may read `/v1/history`: how many of the person's records it answers from. A kind with none is absent. */
export interface KbRecordCounts {
  meeting?: number;
  note?: number;
  chat?: number;
}

export interface KbItems {
  /** How many match, over every page. */
  total: number;
  items: Array<{
    /** A document's id, or a record's (`meeting:…`, `note:…`, `chat:…`). */
    id: string;
    title: string;
    type: "youtube" | "video" | "meeting" | "note" | "chat";
    date?: number;
  }>;
}

/** A table as its cells, whatever it was read from: enough to draw it again. A merged cell is one cell with `rs` or `cs`. A raised mark is written in place, `80[^1]`, and its note is in `notes`. */
export interface KbTable {
  /** `p2862.1`: its page, and its place there. */
  id?: string;
  page?: number;
  caption?: string;
  rows: number;
  cols: number;
  /** How many of its first rows are headings. */
  head: number;
  cells: Array<KbTableCell>;
  notes?: Array<KbTableNote>;
  /** What its cells were known by: `ruled` drawn lines, `across` lines drawn only under its rows, `spaced` or `spacing` words lined up with white between them, `markup` the file's own, `seen` its layout from a model on this machine that was shown the page, every figure of it found in the page's own print. More may come. */
  how: string;
  /** The reading was checked and held. */
  sure: boolean;
  /** What did not hold, when it is not sure. */
  why?: Array<string>;
  /** Where it stands on the page: left, bottom, right, top, in the page's points (a PDF). */
  box?: Array<number>;
  /** The size of that page. */
  of?: Array<number>;
  /** `[2, 3]`: the second of three pages it goes over. */
  part?: Array<number>;
  /** The id of its first part. */
  first?: string;
}

export interface KbTableCell {
  r: number;
  c: number;
  /** Rows it covers, when more than one. */
  rs?: number;
  /** Columns it covers, when more than one. */
  cs?: number;
  text: string;
  /** How far a label is set in: what is under what. */
  in?: number;
  box?: Array<number>;
}

export interface KbTableNote {
  mark?: string;
  text: string;
  /** In a citation: what the mark stands on - the `value`, its `row`, its `column` or the `caption`. */
  on?: string;
  /** In a citation: the value is stated by this note, not by a cell. */
  states?: boolean;
  page?: number;
  box?: Array<number>;
}

/** How a value was read out of a table: its row, its column, its notes and its place - said by code from the table's cells, never by the model. */
export interface KbCellCite {
  id?: string;
  caption: string;
  /** As on the table (KbTable). */
  how: string;
  sure: boolean;
  why?: Array<string>;
  page?: number;
  box?: Array<number>;
  of?: Array<number>;
  part?: Array<number>;
  cell?: KbTableCell;
  /** The headings of its row, from the outermost in. */
  row: Array<string>;
  column: Array<string>;
  notes: Array<KbTableNote>;
  /** When a note states the value: the cells that carry the note. */
  on?: Array<{
    [key: string]: unknown;
  }>;
}

/** What an answer rests on and the base does not hold. Fetch it, add it to the base, and ask for `fields` again. */
export interface KbNeed {
  /** As a person would say it: `Ordinance 127376`. */
  ref: string;
  kind: string;
  number: string;
  key: string;
  /** A document of its own, not a section. */
  document?: boolean;
  /** The passage that sends there. */
  from: string;
  /** Its words. */
  why: string;
  /** In `report.needs`: the fields that rest on it. */
  fields?: Array<string>;
}

/** Pages of a document that say where the rest is. */
export interface KbGuide {
  kind: "contents" | "references";
  title: string;
  /** `161-181`. */
  pages: string;
  entries: number;
  /** How many of its entries are in the document. */
  points: number;
  by: "found" | "person";
  /** Found, and left out by a person. */
  off?: boolean;
  sample?: Array<string>;
}

export interface KbGuideMark {
  /** `161-181`. */
  pages: string;
  kind?: "contents" | "references";
  off?: boolean;
}

export interface KbDocumentTables {
  read: number;
  doubted: number;
  /** How many were known by each means (`how` of a KbTable). */
  how: {
    [key: string]: number;
  };
  /** The first doubted ones: `{ page, caption, why }`. */
  see?: Array<{
    [key: string]: unknown;
  }>;
}

export interface KbPassage {
  /** `<doc>#<n>`, or `note:<id>`. */
  id: string;
  doc?: string;
  title?: string;
  kind?: "text" | "note";
  page?: number;
  /** Past `page` when one sentence crosses a page break — the passage is the sentence whole. */
  pageEnd?: number;
  /** The page number printed on `page` (`'iv'`, `'17'`) — what a reader of the document calls it. Absent when none is printed. */
  label?: string;
  /** The printed number of `pageEnd`, when the passage crosses a page break. */
  labelEnd?: string;
  /** The heading path, ` › `-joined. */
  section?: string;
  /** What the passage is: running prose, mostly list items, or a table (a passage of its own, Markdown rows, cut only between rows with the header row repeated). Absent on a note. */
  form?: "prose" | "list" | "table";
  text: string;
  table?: KbTable;
  chars?: number;
  /** The fused rank score (RRF) — only its order means anything. */
  score?: number;
  /** Each lane's own score (`text`, `vector`, `rerank`), comparable within one query. */
  scores?: {
    [key: string]: number;
  };
  rerank?: number;
  lanes?: Array<"text" | "vector" | "graph" | "notes" | "rerank">;
  /** For a graph hit: the node(s) it was reached through. */
  via?: Array<string>;
  /** As the model is told to write it: `[report.pdf p.12]`. */
  cite?: string;
  /** Its document's. */
  tags?: Array<string>;
  /** Words a law removes, printed `((like this))`, followed across the passages they were cut into: `all` — nothing in this one is in force (a search puts it after what is, an extraction does not read it); `start` — it begins inside a removal that ends within it. Absent otherwise. */
  struck?: "all" | "start";
  /** What it is from: a document's type, or `meeting`, `note`, `chat` in the Library. */
  type?: string;
  /** Of one of the person's records, as a model is told it: `meeting, 2026-11-03`. */
  origin?: string;
  /** Of one of the person's records. */
  date?: number;
  /** A note's. */
  status?: "proposed" | "accepted";
  /** How many more passages of the same section say these very words (a caption on every sheet); only the first is returned. */
  same?: number;
  /** A note's passage ids. */
  cites?: Array<string>;
}

export interface KbSearchRequest {
  query: string;
  limit?: number;
  /** Graph expansion of the best hits; 0 = off. */
  hops?: number;
  /** Only these documents. */
  docs?: Array<string>;
  /** The caller's own phrasings, searched too (a gateway before 0.259.0 reads the first 6). */
  queries?: Array<string>;
  /** Only passages that name one of these - a model, a plan, a part number - by itself, in a range (`C-4 through C-9`) or as its family. */
  about?: Array<string>;
  /** `false`: skip the reranker. */
  rerank?: boolean;
  /** Give each table passage its `table`, cell by cell, to draw it. `GET …/passages/{pid}` always has it. */
  tables?: boolean;
  /** Words to count in every passage, not only the best. One with a capital or a figure is matched as written, any other in either case. */
  count?: Array<string>;
  budgetMs?: number;
  filters?: KbFilters;
  /** The order of authority, over the base's own: each step down costs a passage a few places. */
  prefer?: Array<KbPreferGroup>;
  /** Record ids never to answer with (`chat:…`) — the conversation that is asking. */
  exclude?: Array<string>;
}

export interface KbSearchResponse {
  results: Array<KbPassage>;
  instructions?: KbInstructions;
  /** How many candidates each lane found. */
  lanes: {
    text?: number;
    vector?: number;
    graph?: number;
    notes?: number;
  };
  /** The query shapes searched. */
  queries: Array<string>;
  ms: number;
  /** Pages this search could not see. Absent when there are none. */
  unread?: Array<KbUnread>;
  /** One for each word of the request's `count`, in its order. */
  count?: Array<KbWordCount>;
}

/** A document's pages that are a picture — a scan, a map sheet with a caption — whose writing is in no passage. */
export interface KbUnread {
  doc: string;
  title: string;
  /** How many pages. */
  n: number;
  /** Which, the longest runs first: `3787-4007, 84`; ends in `…` when cut. */
  pages: string;
}

export interface KbWordCount {
  word: string;
  /** How often it stands in the passages. */
  places: number;
  /** On how many pages. */
  pages: number;
  /** The first of those pages. */
  on: Array<number>;
  /** The word with what is joined to it (`LR3`, `LR3-40 (M)`), the most frequent first. */
  forms: Array<{
    text: string;
    n: number;
    /** Where it stands first. */
    page: number;
    /** The passage it stands in first. */
    id: string;
  }>;
  /** Forms not listed. */
  more?: number;
}

export interface KbExtractField {
  id: string;
  /** What the field is called; the id's words when absent. */
  title?: string;
  /** What it means — searched, and told to the model. */
  description?: string;
  section?: string;
  type?: "string" | "number" | "integer" | "boolean" | "enum" | "date";
  /** The choices of an `enum`. */
  values?: Array<string>;
  /** The field may hold several values; otherwise two for one case are a conflict. */
  many?: boolean;
  min?: number;
  max?: number;
  unit?: string;
  /** Other words documents use for it: the first 15 are searched. */
  terms?: Array<string>;
  /** What it is mistaken for: told to the model, never searched. */
  avoid?: Array<string>;
  /** The headings documents usually set it out under: told to whoever chooses among titles. */
  headings?: Array<string>;
  /** How to read it, in plain words: told to the model. */
  guide?: string;
  /** The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+). */
  sameAs?: string;
}

export interface KbKnownValue {
  /** As the documents state it. */
  value: unknown;
  appliesTo?: string;
  /** The address of the document that states it — outlives the index, as a passage id does not. */
  url?: string;
  doc?: string;
  page?: number;
}

export interface KbScoreRequest {
  /** The answers a person has checked, one entry a field. */
  known: Array<{
    id: string;
    /** Every value the documents state; `[]` when they state none. */
    values?: Array<KbKnownValue>;
    /** Values looked at and found wrong. */
    not?: Array<KbKnownValue>;
  }>;
  /** What `knowledge.extract` returned. */
  fields: Array<KbExtractResult>;
  before?: KbScore;
}

export interface KbScore {
  rows: Array<{
    id: string;
    result: "right" | "partial" | "wrong" | "missed" | "invented" | "error" | "not_run";
    /** `{ value, lost, why?, rank? }` for each value not given. */
    missing?: Array<{
      [key: string]: unknown;
    }>;
    /** Values given that are not among the known ones. */
    wrong?: Array<unknown>;
  }>;
  /** `results` by kind, `found` (share of the known values), `right` (share of the fields), `lost` by stage. */
  report?: {
    [key: string]: unknown;
  };
  /** Against `before`: `fixed`, `broken`, `same`, and `ok` — nothing that was right is lost. */
  change?: {
    [key: string]: unknown;
  };
}

export interface KbExtractCase {
  id: string;
  /** Other ways the documents write it, besides the id. */
  names?: Array<string>;
  /** The parts of the documents that set it out: a chapter's or a section's number (`23.45`), or the words of a heading. It is looked for there, with the other cases of the same place, and a figure for it printed elsewhere does not end the search. */
  places?: Array<string>;
}

/** What to look for: `schema`, `fields` or `catalog`, one of them; with none, the catalog kept with the base (gateway 0.259.0+). */
export interface KbExtractRequest {
  /** Any JSON Schema; its leaves are the fields, each `id` its path (`fees[].amount`). `x-unit`, `x-terms` (the words documents use), `x-avoid` (what it is mistaken for), `x-guide` (how to read it), `x-headings` (the headings it is usually set out under) and `x-same-as` (the path of the field it repeats) are read too. */
  schema?: {
    [key: string]: unknown;
  };
  fields?: Array<KbExtractField>;
  catalog?: KbCatalog;
  /** From a catalog: only the fields of these groups. */
  groups?: Array<string>;
  /** From a catalog: only the fields these roles read. */
  roles?: Array<string>;
  /** From a catalog: only the ones marked `core`. */
  core?: boolean;
  /** Only these: an id and everything under it, a pattern (`*.amount`), or a section's title (gateway 0.204.0+). A name that is no field is an error, never an empty run. */
  only?: Array<string>;
  /** What every field is wanted for — plans, regions, models: a name, or `{ id, names, places }` where the documents write one several ways or set it out in a part of its own. Each is answered by itself (gateway 0.204.0+). */
  cases?: Array<string | KbExtractCase>;
  /** What every field is about, in the documents' words — searched, and told to the model. */
  scope?: string;
  /** A model (from `GET /v1/models`) that reads; token-gated. None: the map of evidence. */
  model?: string;
  /** Absent or `false`: no record. Record in each field's `trace.steps` what every stage was given and passed on: what the search found and by which lanes, which passages the model was shown, what it proposed and why a value was refused (gateway 0.206.0+). `text` also keeps each call's `prompt` and the model's `answer`, word for word (gateway 0.210.0+). */
  steps?: boolean | "text";
  /** Send each step and each field as it happens. */
  stream?: boolean;
  /** Another model for the second look — a very small one calls all its own values right. */
  checkModel?: string;
  /** Only these documents. */
  docs?: Array<string>;
  filters?: KbFilters;
  /** The order of authority, over the base's own: a field is looked up in one group of documents at a time, in the next only while it has no value, and in an `always` group in any case. */
  prefer?: Array<KbPreferGroup>;
  /** Read at a time; the next as many when those state nothing, or while a field of many values still gains some. */
  passages?: number;
  /** When a field is still not answered: how many times the model may say where else to look — other words, a section a passage points to, the text around one — and have it searched and read (gateway 0.200.0+). */
  seek?: number;
  /** How many times to go where the words of a value send the reader - a section, a table - and read it for the same field. What the base does not hold is in `report.needs`. */
  follow?: number;
  /** More kinds of document these texts name by number, as they write them: `Technical Memo`. */
  refWords?: Array<string>;
  parallel?: number;
}

export interface KbExtractCite {
  passage: string;
  kb?: string;
  doc: string;
  title?: string;
  page: number;
  /** The number printed on the page. */
  label?: string;
  section?: string;
  cite?: string;
  url?: string;
  k?: string;
  /** From a version that does not hold on the day asked about. */
  past?: boolean;
  /** `picture`: read from a picture by a model. */
  form?: string;
  table?: KbCellCite;
  /** On a field's `passages`: the share of the field's own words it carries. */
  cover?: number;
}

export interface KbExtractValue {
  /** Typed as the field is; as written, when rejected. */
  value: unknown;
  unit?: string;
  /** The case it is limited to, in the document's words. */
  appliesTo?: string;
  /** With `cases` asked: which of them it is for, read by code from its words, its table's caption and heading, or its place. Empty: it names none. */
  cases?: Array<string>;
  /** How `cases` is known where its words name none: `place`, the part of the document it is printed in; `column`, the column or table of the case it was read from (gateway 0.260.0+). */
  casesBy?: "place" | "column";
  /** The line's own label counts in multiples ("Thousands of Sq. Ft."): `value` is the figure as printed, times this. */
  times?: number;
  /** The amount as printed, where the words give it in another unit of the field's kind ("42 inches" for 3.5 feet): `value` is in the field's own. */
  printed?: string;
  /** The part of the documents it stands in holds for the case only on this condition (an overlay, a program): what must be true, in a few words. */
  when?: string;
  quote: string;
  /** With an order of authority: the step it came from (gateway 0.207.0+). */
  group?: string;
  /** An earlier step states something else for the same case (gateway 0.207.0+). */
  differs?: boolean;
  /** When the quote is a row of a table: the headings of its columns (gateway 0.203.2+). */
  columns?: string;
  cite?: KbExtractCite;
  /** Why a person should look at it: the table it was read from did not check out, or it was given without the condition it stands under. */
  doubt?: string;
  /** It was reached through another passage (`from`) that sends the reader to `ref`. */
  via?: {
    ref?: string;
    from?: string;
  };
  /** The second look was read and did not refuse it. */
  confirmed?: boolean;
  /** On a rejected value: the check it failed. */
  why?: string;
  /** On one refused by the second look: what the quote is about. */
  is?: string;
}

export interface KbExtractResult {
  id: string;
  title: string;
  /** `rule`: no number is stated, and `rules` says how it is set (gateway 0.261.0+). */
  state: "found" | "conflict" | "rule" | "not_stated" | "no_evidence" | "not_reached" | "error" | "evidence" | "weak";
  values: Array<KbExtractValue>;
  /** For a number: what the documents state in words in its place, each quoted and cited; `value` is those words. */
  rules?: Array<KbExtractValue>;
  rejected: Array<KbExtractValue>;
  passages: Array<KbExtractCite>;
  error?: string;
  /** Answered by this field's lookup. */
  sameAs?: string;
  needs?: Array<KbNeed>;
  /** With `cases` asked: each by its state. `general`: no value of its own, and one that is limited to no case. */
  cases?: Array<{
    case: string;
    state: "found" | "general" | "rule" | "not_stated" | "not_reached" | "error" | "evidence" | "weak" | "no_evidence";
    /** With no `model`: the passages that name this case and answer the field. Empty with `general`: only rules for all cases were found. */
    passages?: Array<string>;
  }>;
  /** Its passages or its time ran out while they were still giving values: there may be more than these. */
  more?: boolean;
  /** What was searched, read and spent; `lost` says where a field with no value was lost (search, read, gate). */
  trace: {
    queries?: Array<string>;
    read?: Array<string>;
    rounds?: number;
    /** Each time it was looked for elsewhere: `{ searches, around, fresh }` — leads asked for, and passages not read before that they brought. */
    seeks?: Array<{
      [key: string]: unknown;
    }>;
    /** Each place it was sent to: `{ ref, from, state, passages }` - `opened`, `read` already, `empty`, `missing`. */
    follows?: Array<{
      [key: string]: unknown;
    }>;
    calls?: number;
    searchMs?: number;
    modelMs?: number;
    lost?: string;
  };
}

export interface KbExtractResponse {
  fields: Array<KbExtractResult>;
  /** Counts only, no content: fields by state, values refused by reason, calls and time. With `filters.asOf`, `undated` names the documents relied on whose first day nobody stated. With `cases`, `casesLeft` names those time ran out on, field by field. `alike` pairs fields defined in the same words that are not declared `sameAs`. */
  report: {
    [key: string]: unknown;
  };
  reach?: KbReach;
  /** The fields not reached, for the next call's `only`. */
  next: Array<string>;
  model?: string;
}

/** With `cases` and a `model`: which parts of the documents the cases are under, settled from their titles before anything is looked up. */
export interface KbReach {
  /** Parts set out for other cases only: not searched, and no value is taken from them. */
  others: Array<KbReachPart>;
  /** Parts that hold on a condition: a value from one carries it in `when`. */
  sometimes: Array<KbReachPart>;
}

export interface KbReachPart {
  doc: string;
  /** The headings it stands under, joined by ` › `. */
  path: string;
  when?: string;
}

/** One frame of a streamed extraction. */
export interface KbExtractFrame {
  type: "step" | "field" | "done" | "error";
  /** On a `step`: it begins, or it is over. */
  at?: "start" | "end";
  /** On a `step`: the field's name. */
  title?: string;
  /** On a `step`, the field's id; on a `field`, the field as `fields` would hold it. */
  field?: string | KbExtractResult;
  /** `stage` (search, read, propose, confirm, seek) and what it was given and passed on; with `steps: text`, the `prompt` too. */
  step?: {
    [key: string]: unknown;
  };
  /** On `done`. */
  report?: {
    [key: string]: unknown;
  };
  reach?: KbReach;
  /** On `done`: the fields not reached. */
  next?: Array<string>;
  model?: string;
  /** On `error`: `message`. */
  error?: {
    [key: string]: unknown;
  };
}

export interface KbPicturesRequest {
  /** A model that can look at a picture (from `GET /v1/models`). */
  model: string;
  /** Only these documents. */
  docs?: Array<string>;
  /** At most this many pictures in this call. */
  limit?: number;
  parallel?: number;
  /** Look at every picture afresh. */
  again?: boolean;
  /** The pictures may leave this machine. */
  cloud?: boolean;
}

export interface KbPicturesResponse {
  described?: number;
  calls?: number;
  /** Pictures not looked at yet. */
  left: number;
  [key: string]: unknown;
}

export interface KbVersions {
  works: Array<{
    work: string;
    title: string;
    versions: Array<{
      doc: string;
      title: string;
      /** When it was added: the latest day it can have begun, not the day it did. */
      seen: number;
      checked?: number;
      validFrom?: string;
      validTo?: string;
      holds: boolean;
    }>;
  }>;
}

/** A run of `extract`: the schema it asked and the `fields` it returned. */
export interface KbRun {
  schema?: {
    [key: string]: unknown;
  };
  fields?: Array<KbExtractField>;
  answers?: Array<KbExtractResult>;
}

export interface KbChangesRequest {
  /** A date, or a time in ms. Without it, everything. */
  since?: string | number;
  /** Only these documents, whenever they were added. */
  docs?: Array<string>;
  /** Statements listed per document and kind; `more` counts the rest. */
  limit?: number;
  /** The schema as it is now. */
  schema?: {
    [key: string]: unknown;
  };
  fields?: Array<KbExtractField>;
  before?: KbRun;
  /** A new run, to compare with `before.answers`. */
  answers?: Array<KbExtractResult>;
}

export interface KbStatement {
  text?: string;
  before?: string;
  after?: string;
  page?: number;
  pageBefore?: number;
  section?: string;
  chunk?: string;
  /** A figure moved. */
  numbers?: {
    before?: Array<string>;
    after?: Array<string>;
  };
}

export interface KbChanges {
  documents: Array<{
    doc: string;
    title: string;
    work?: string;
    is: "new" | "version";
    /** The version it is compared with. */
    before?: string;
    holds: boolean;
    /** Statements in both. */
    same: number;
    changed: Array<KbStatement>;
    added: Array<KbStatement>;
    removed: Array<KbStatement>;
    more?: {
      [key: string]: number;
    };
  }>;
  /** Documents that do not hold now, or were taken out of the base. */
  gone: Array<string>;
  plan?: {
    ask?: Array<{
      id: string;
      why: string;
    }>;
    keep?: Array<string>;
  };
  schema?: {
    added?: Array<string>;
    removed?: Array<string>;
    changed?: Array<{
      id?: string;
      what?: Array<string>;
    }>;
    same?: Array<string>;
  };
  answers?: {
    same?: Array<string>;
    changed?: Array<{
      id?: string;
      title?: string;
      added?: Array<KbExtractValue>;
      removed?: Array<KbExtractValue>;
    }>;
    /** The same values, for cases worded differently. */
    cases?: Array<{
      id?: string;
      title?: string;
      added?: Array<KbExtractValue>;
      removed?: Array<KbExtractValue>;
    }>;
    /** One run did not answer for it: nothing is known of a change. */
    unknown?: Array<string>;
  };
}

export interface KbResearchRequest {
  question: string;
  /** The person's answer to a previous `ask` (a document title, or `all`). */
  answer?: string;
  /** `false`: never pause; search every document. */
  ask?: boolean;
  /** A model (from `GET /v1/models`) for the evidence check; token-gated. */
  model?: string;
  /** The previous response's `frame`, for a follow-up. */
  previous?: {
    [key: string]: unknown;
  };
  /** What the person asked before this: a message that only points back ("are you sure?", "why did we miss it?") is searched as that question. One with a subject of its own is not. */
  earlier?: string;
  /** Only these documents. */
  docs?: Array<string>;
  /** Formal verification tier for the researched passages and optional summary. */
  verify?: "off" | "fast" | "strict" | "formal";
  /** When true with `model`, produces and formally verifies a Proof-Carrying Summary. */
  summarize?: boolean;
  /** Effective date (YYYY-MM-DD) for standing checks. */
  asOf?: string;
}

export interface KbResearchResponse {
  /** The block for the model (`kind: prefetch`, `prefetch: kb`), or null. */
  attachment?: {
    id?: string;
    kind?: string;
    prefetch?: string;
    title?: string;
    text?: string;
    chars?: number;
    cites?: Array<{
      [key: string]: unknown;
    }>;
  };
  /** What was read, grouped by document in page order (or the outline for a whole-document ask). */
  read: Array<{
    [key: string]: unknown;
  }>;
  hits: Array<{
    id?: string;
    doc?: string;
    title?: string;
    page?: number;
    section?: string;
    cite?: string;
    lanes?: Array<string>;
    via?: Array<string>;
  }>;
  queries: Array<string>;
  /** The check's answer when a model was given. */
  verdict?: "yes" | "partly" | "no" | null;
  rounds: number;
  /** The question for the person, when the hits split evenly across documents. */
  ask?: {
    question?: string;
    options?: Array<string>;
    kind?: string;
    step?: string;
  };
  /** How it was searched, in words. */
  how?: string;
  /** Verified summary prose when `summarize: true` was requested. */
  summary?: string;
  verification?: VerifyResponse;
  certificate?: VerificationCertificate;
  frame?: {
    whole?: boolean;
    docs?: Array<string>;
  };
  /** Asked for ALL of something ("how many zones are there", "list all permit types"): the one place in the documents that establishes it (events kb-setout.js). `n` and `marks` are its list counted by code, given only when the rows are certain — a name and its short mark each, under a heading. To find every form the documents write of each mark, pass `marks` as `count` to the search. The list is what the documents set out: forms that exist only on a map or in a register outside them are not in it. */
  setOut?: {
    doc: string;
    /** The view key for links into the document, when this gateway signs them. */
    k?: string;
    page: number;
    section: string;
    cite: string;
    /** Its passages, in the document's order. */
    ids: Array<string>;
    /** How many rows its list has. */
    n?: number;
    /** The short name each row gives. */
    marks?: Array<string>;
  };
  /** The table family read for the question, as data (events kb-research.js readFamily): when the answer is a row of one kind of table repeated per schedule — the same title line, or with none the same columns — every such table in the document, in page order, each schedule with its name (its lead-in lines), page and citation, and only the rows the question names (`rowsOnly`). Identical rows are one group whose `also` names every other schedule they serve. Complete even when the block had room for only some of it. Null when the question asked of no such family. */
  family?: {
    /** The tables' title line; empty for a family of columns. */
    title: string;
    /** The column headings after the first, lower-cased, for a family with no title. */
    columns?: string;
    doc: string;
    /** The view key for links into the document, when this gateway signs them. */
    k?: string;
    /** How many tables of the family were read. */
    tables: number;
    /** Only the rows the question names are given (false: every table whole). */
    rowsOnly: boolean;
    groups: Array<{
      /** The table's passage id. */
      id: string;
      /** What names its schedule: its lead-in lines (and, for columns, its own first heading). */
      name: string;
      page: number;
      section?: string;
      cite: string;
      /** The table's header row. */
      head?: string;
      /** Its rows, cells joined by ` | `, in the document's words. */
      rows: Array<string>;
      /** The other schedules whose rows are the same. */
      also: Array<{
        id?: string;
        name?: string;
        page?: number;
        section?: string;
        cite?: string;
      }>;
    }>;
  };
  ms: number;
}

export interface KbGraphRequest {
  /** A name, a defined term, a section or a topic — or a passage id as a search prints it (`d3f2a1b4c5d6#12`). */
  node: string;
  /** A second node: the path from `node` to it. */
  to?: string;
  /** The question the walk is for (since 0.149.0): `passages` and `next` are ranked toward it. */
  query?: string;
  hops?: number;
  kinds?: Array<"doc" | "section" | "entity" | "topic" | "note" | "chunk">;
  limit?: number;
}

export interface KbGraphResponse {
  node: {
    id?: string;
    kind?: string;
    label?: string;
  };
  neighbours: Array<{
    id?: string;
    kind?: string;
    label?: string;
    weight?: number;
    via?: Array<{
      [key: string]: unknown;
    }>;
  }>;
  to?: string;
  path?: Array<{
    id?: string;
    label?: string;
    kind?: string;
  }>;
  /** Since 0.149.0 — the passages one step reaches, each with why: `defines it`, `uses it`, `mentions it`, `the section on it`, `in this section`, `refers to it`, `it refers to <Table 3>`, `this passage`. */
  passages?: Array<{
    id?: string;
    why?: string;
    title?: string;
    page?: number;
    /** The printed page label. */
    label?: string;
    section?: string;
    cite?: string;
    /** The passage's first characters; read the whole one by id. */
    text?: string;
    /** How much of the question it answers (with `query`). */
    relevance?: number;
  }>;
  /** Since 0.149.0 — the names to step to next, toward the question when one was sent. */
  next?: Array<{
    id?: string;
    label?: string;
    kind?: string;
    weight?: number;
    relevance?: number;
  }>;
  message?: string;
}

export interface KbPage {
  doc: string;
  title?: string;
  page: number;
  pages: number;
  text: string;
}

export interface KbOutline {
  outline: Array<{
    doc?: string;
    section?: string;
    level?: number;
    page?: number;
    chunks?: number;
    chars?: number;
    /** The first passage id of the section. */
    first?: string;
  }>;
}

export interface KbNote {
  id: string;
  text: string;
  cites?: Array<string>;
  by?: string;
  status: "proposed" | "accepted";
  at: number;
}

export interface KbNotes {
  notes: Array<KbNote>;
}

export interface KbNoteRequest {
  text: string;
  cites?: Array<string>;
  /** `accepted` is honoured from a caller with the token only. */
  status?: "proposed" | "accepted";
  by?: string;
}

export interface KbNoteResponse {
  note: KbNote;
  removed?: boolean;
}

export interface KbNoteStatusRequest {
  status: "proposed" | "accepted" | "removed";
}

export interface KbEmbedResponse {
  embedded: number;
  /** Passages still without a vector: a call works for about two minutes, the rest goes on in the background; ask again to wait for more (gateway 0.204.1+). */
  left?: number;
  vectors: number;
  model?: string;
  dims?: number;
  /** `ready`, `idle`, `loading`, `downloading`, `down`, `off`. */
  state: string;
  progress?: {
    [key: string]: unknown;
  };
}

export interface ReadRequest {
  /** Absolute http(s) URL of a public page. */
  url: string;
  format?: "markdown" | "text";
  /** Cut at a section boundary near this length; `truncated` says so. */
  maxChars?: number;
  /** A search snippet to stand in for the content when the page cannot be read. */
  snippet?: string;
  /** One of the providers `GET /v1/capabilities` lists for `read`; 404 otherwise. */
  provider?: string;
  /** Refused before fetching if the provider's record predicts it cannot be met. */
  budgetMs?: number;
  /** The person asked about THIS link (gateway 0.184.0+): a recording with no captions is transcribed from its sound. Not finished in time is 503 `transcribing` with `progress`; ask again. Leave it off for reads made in bulk. */
  listen?: boolean;
}

export interface ReadSection {
  /** The page's own heading id when it has one, else a slug — cite as `url#id`. */
  id: string;
  heading: string;
  level: number;
  /** Character offset of the heading line into the content. */
  offset: number;
}

export interface ReadRestriction {
  /** `robots` and `tdm` come only from a hosted (crawler) provider; on the user's machine the reader is a user agent. */
  reason: "login" | "paywall" | "rate_limited" | "robots" | "tdm";
  detail?: string;
}

export interface ReadResponse {
  /** Where to CITE the page: the same-origin canonical, else where the fetch landed. Fragments dropped. */
  url: string;
  /** The URL that was asked for. */
  requested?: string;
  title: string;
  author?: string;
  /** As the page declared it (ISO date or datetime when it gave one). */
  published?: string;
  /** The hostname of `url`. */
  site?: string;
  lang?: string;
  format: "markdown" | "text";
  /** The content, when `format` is markdown. */
  markdown?: string;
  /** The content, when `format` is text. */
  text?: string;
  /** Length of the content field. */
  chars: number;
  truncated: boolean;
  sections: Array<ReadSection>;
  /** When the page was fetched (the cached copy's time on a cache hit). */
  fetched?: string;
  cached?: boolean;
  provider: string;
  ms: number;
  /** Set when the page was not read as the article; the content is then the request's `snippet`. */
  restricted?: ReadRestriction | null;
}

export interface RedactionPreview {
  /** What the model would receive. */
  text: string;
  count: number;
  sanitized?: number;
  tier?: "basic" | "full";
  /** Placeholder tokens and their types — never the real values. */
  entities?: Array<AnyObject>;
  detector?: AnyObject;
}

export type RecordType = "chat" | "note" | "meeting" | "brief";

export interface SearchFilters {
  type?: RecordType;
  /** ms since epoch */
  since?: number;
  /** ms since epoch */
  before?: number;
  limit?: number;
}

export type SearchRequest = (SearchFilters) & ({
  query: string;
  offset?: number;
  facets?: FacetConstraints;
});

export type SmartSearchRequest = (SearchFilters) & ({
  /** The natural-language question. */
  question: string;
  /** 2–4 keyword phrasings of your own; they lead. */
  queries?: Array<string>;
  maxQueries?: number;
  /** Constraints of your own (they win over what the question states), or `false` to rank by the words alone. Omitted: the question is read for a person, an act, a topic and a kind. */
  facets?: FacetConstraints | boolean;
});

/** Who, what was done, about what — matched against the facets stored with each meeting, chat and note (who spoke which line; whether a line decides, takes something on, asks, is left unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern; the record's topics; what a line carries). They re-rank the keyword results (`boost`, the default) or keep only exact matches (`filter`); records the facets alone find join within the same filters. Never the only signal: a question with none is ranked as before. */
export interface FacetConstraints {
  /** Names as spoken (first or full). */
  people?: Array<string>;
  /** The person asking ("what did I promise"). */
  self?: boolean;
  says?: Array<"decision" | "commitment" | "action" | "question" | "unanswered" | "disagreement" | "agreement" | "recommendation" | "experience" | "concern">;
  /** The people named owe something (an action item assigned to them). */
  owes?: boolean;
  topics?: Array<string>;
  contains?: Array<"link" | "figure" | "date" | "code">;
  kind?: "meeting" | "chat" | "note";
  /** Words the matching line should carry. */
  terms?: Array<string>;
  mode?: "boost" | "filter";
}

/** The constraints the ranking used — the question's and the caller's together. */
export interface FacetsRead {
  people?: Array<string>;
  self?: boolean;
  says?: Array<string>;
  topics?: Array<string>;
  contains?: Array<string>;
  kind?: string;
  mode?: "boost" | "filter";
}

/** How the question was framed — the typed plan the store was queried with. */
export interface ResearchPlan {
  intent?: "find" | "latest" | "earliest" | "count" | "group" | "people" | "list" | "detail";
  /** meeting, note, chat — or empty for every kind. */
  kind?: string;
  names?: Array<string>;
  terms?: Array<string>;
  sort?: "relevance" | "newest" | "oldest";
  limit?: number;
  since?: number;
  after?: number;
  before?: number;
  /** person, month, week, day — or empty. */
  group?: string;
  readFull?: boolean;
  followUp?: boolean;
  target?: string | null;
  [key: string]: unknown;
}

/** What a follow-up continues — the `next` of the previous answer, passed back as `previous`. */
export interface ResearchFollowUp {
  plan: ResearchPlan;
  /** The record the answer pointed at. */
  top?: string | null;
  /** What the answer said (a date in it bounds "even later"). */
  answer?: string;
}

export interface ResearchRequest {
  /** The person's question, in their words. */
  question: string;
  previous?: ResearchFollowUp;
  /** A model id to read with (condense long records, check the evidence). Needs the gateway token; without one the parts are quoted as they are. */
  model?: string;
  /** A record that is not evidence — the conversation asking. */
  excludeId?: string;
  /** Constraints of your own for finding and listing (who, which act, which topic), or `false` to leave them out. Omitted: the question is read for them. */
  facets?: FacetConstraints | boolean;
}

export interface ResearchResponse {
  ok: boolean;
  question?: string;
  plan: ResearchPlan;
  /** How the store was searched, in words. */
  how: string;
  framedBy?: "rules" | "model";
  /** Every match in the store, not the rows returned. */
  count?: number | null;
  rows: Array<{
    id: string;
    kind?: string;
    title?: string;
    date?: number;
    snippet?: string;
    [key: string]: unknown;
  }>;
  groups?: Array<{
    key: string;
    count: number;
  }> | null;
  read: Array<{
    id: string;
    title?: string;
    date?: number;
    parts?: number;
    of?: number;
    speakers?: Array<{
      name?: string;
      lines?: number;
    }>;
    notes?: Array<string>;
  }>;
  memory?: Array<string>;
  rounds?: number;
  verdict?: string | null;
  ms?: number;
  next: ResearchFollowUp;
  /** The block to hand a model — null when nothing was found anywhere. */
  attachment?: {
    title: string;
    text: string;
  } | null;
  size?: number;
  newest?: number | null;
}

export interface SearchHit {
  id: string;
  score?: number;
  title?: string;
  type?: RecordType;
  date?: number;
  snippet?: string;
  /** Of `history.related`: true for a record about the same thing, false for one that only shares its words. */
  joined?: boolean;
  /** Which facets this record matched (person, act, said-there, topic, kind) — when facets ranked the results. */
  facetMatch?: Array<string>;
  [key: string]: unknown;
}

export interface SearchResponse {
  ok: boolean;
  size?: number;
  newest?: number;
  results: Array<SearchHit>;
  facets?: FacetsRead;
}

export type SmartSearchResponse = (SearchResponse) & ({
  queries?: Array<string>;
});

/** A record's guide (events record-guide.js). Each item carries `units`, the line indices it rests on. */
export interface RecordGuide {
  scope?: {
    kind?: string;
    units?: number;
    people?: number;
    line?: string;
    [key: string]: unknown;
  };
  facets?: Array<{
    facet: string;
    label: string;
    note?: string;
    values: Array<{
      value?: string;
      label?: string;
      count?: number;
      [key: string]: unknown;
    }>;
    [key: string]: unknown;
  }>;
  decided?: Array<{
    [key: string]: unknown;
  }>;
  owed?: Array<{
    [key: string]: unknown;
  }>;
  disputed?: Array<{
    [key: string]: unknown;
  }>;
  open?: Array<{
    [key: string]: unknown;
  }>;
  drove?: Array<{
    [key: string]: unknown;
  }>;
  exchanges?: Array<{
    [key: string]: unknown;
  }>;
  drew?: Array<{
    [key: string]: unknown;
  }>;
  note?: string;
  [key: string]: unknown;
}

export interface HistoryStatus {
  ok: boolean;
  size: number;
  newest?: number;
  bytes?: number;
  lossless?: {
    records?: number;
    newest?: number;
  } | null;
}

export interface HistoryItem {
  id: string;
  title?: string;
  type?: RecordType;
  date?: number;
  chars?: number;
  [key: string]: unknown;
}

export interface HistoryPage {
  ok: boolean;
  total: number;
  items: Array<HistoryItem>;
}

export interface HistoryRecord {
  id: string;
  title?: string;
  type?: RecordType;
  date?: number;
  text: string;
  [key: string]: unknown;
}

export interface RecordsPage {
  ok: boolean;
  /** Whole records; a tombstone carries `deletedAt`. */
  records: Array<AnyObject>;
  /** The cursor for the next page — pass it as `cursor` (or, paging by revision, as `after_rev`); absent on the last page. */
  next?: string;
  size?: number;
  newest?: number;
  /** The newest revision (gateway 0.63.0+). Each record carries its own `rev` too. */
  rev?: number;
  [key: string]: unknown;
}

/** One durable event in the CloudEvents 1.0 envelope. `seq`, `host`, `chatpanelv` are ChatPanel's extension attributes (the per-host order, the producer, the log schema version); `causes` is the comma-joined ids this event follows; `data` is the payload — refs and counts, never content. */
export interface CloudEvent {
  specversion: "1.0";
  id: string;
  /** `urn:chatpanel:host:<host>` */
  source: string;
  /** `net.chatpanel.<family>.<kind>` */
  type: string;
  time: string;
  datacontenttype?: string;
  seq: number;
  host: string;
  causes?: string;
  chatpanelv: number;
  data?: AnyObject;
  [key: string]: unknown;
}

/** `{ host: seq }` — the highest seq held per host. */
export interface EventsCursorMap {
  [key: string]: number;
}

export interface PushEventsRequest {
  events: Array<CloudEvent>;
}

export interface PushEventsResponse {
  ok: boolean;
  appended: number;
  /** Events already held — a retry's share. */
  duplicates: number;
  rejected: Array<{
    id?: string | null;
    /** `CLOUDEVENT` (envelope), `SEQ` (moved backwards), or event.js's `SHAPE` / `TYPE` / `PAYLOAD` / `VERSION`. */
    code: string;
    message: string;
  }>;
  cursor: EventsCursorMap;
}

export interface EventsCursor {
  ok: boolean;
  cursor: EventsCursorMap;
  count?: number;
}

export interface EventsDeleted {
  ok: boolean;
  /** How many events went. */
  deleted: number;
  host?: string;
  all?: boolean;
  cursor: EventsCursorMap;
}

export interface EventsDeleteDryRun {
  ok: false;
  /** What `force=1` would delete. */
  wouldDelete: number;
  host?: string;
  all?: boolean;
  error: {
    message: string;
    type: "confirm_required";
    code?: "confirm_required";
  };
}

export interface EventsPage {
  ok: boolean;
  events: Array<CloudEvent>;
  /** Pass back as `cursor` for the next page. */
  cursor: EventsCursorMap;
  more: boolean;
}

export interface EventsStats {
  ok: boolean;
  stats: {
    events?: number;
    bytes?: number;
    avgBytes?: number;
    span?: {
      [key: string]: unknown;
    };
    perDay?: {
      [key: string]: unknown;
    };
    hosts?: {
      [key: string]: unknown;
    };
    types?: {
      [key: string]: number;
    };
    turns?: {
      [key: string]: unknown;
    };
    /** `total`, `distinct`, `dedupHitRate` (percent). */
    refs?: {
      [key: string]: unknown;
    };
    toolCalls?: {
      [key: string]: unknown;
    };
    [key: string]: unknown;
  };
  /** `eventsPerYear`, `bytesPerYear`, `daysToCap` at the observed rate; null before there is a span. */
  year?: {
    [key: string]: unknown;
  } | null;
}

export interface EventsStreamEvent {
  /** The SSE event name. */
  event: "hello" | "cloudevent";
  cursor?: EventsCursorMap;
  count?: number;
  version?: string;
}

export interface PutRecordsRequest {
  /** Who is pushing — recorded on every record. */
  host?: string;
  at?: number;
  /** Whole records or tombstones. A record with `baseRev` (gateway 0.63.0+) is written only while the stored one is at that revision (0 = none stored); otherwise it comes back in `conflicts`. Without it the newer stamp wins. */
  records?: Array<AnyObject>;
  /** Sealed backup entries, opened with the stored passphrase. */
  entries?: Array<AnyObject>;
  /** Gateway 0.64.0+: a NOTE sent with a `baseRev` that is no longer current is merged against that version (title, tags and text three-way) instead of coming back in `conflicts`; the result is in `merged`. */
  merge?: boolean;
}

export interface PutRecordsResponse {
  ok: boolean;
  written: number;
  ids?: Array<string>;
  sealed?: number;
  size?: number;
  /** Each written record's new revision (gateway 0.63.0+). */
  revs?: {
    [key: string]: number;
  };
  /** The current record for each one sent with a `baseRev` that is no longer current — merge and send again. */
  conflicts?: Array<AnyObject>;
  /** Gateway 0.64.0+, with `merge: true`: each note merged from an outdated copy, as stored (with its new `rev`) — replace yours with it. */
  merged?: Array<AnyObject>;
  /** The newest revision after this write. */
  rev?: number;
  keptAudio?: KeptAudioRemoved;
}

export interface IngestRequest {
  upserts?: Array<{
    id: string;
    title?: string;
    type?: RecordType;
    date?: number;
    text: string;
    [key: string]: unknown;
  }>;
  removes?: Array<string>;
}

export interface Memory {
  id: string;
  text: string;
  kind?: string;
  scope?: string;
  tags?: Array<string>;
  createdAt?: number;
  updatedAt?: number;
  source?: MemorySource;
  [key: string]: unknown;
}

/** Who proposed the memory. There is no confirm dialog on a CLI, so attribution is the accountability. */
export interface MemorySource {
  /** The client — e.g. `sdk`, `cli`, `mcp`. */
  via?: string;
  surface?: string;
  agent?: string;
  ref?: string;
}

export interface MemoryList {
  ok: boolean;
  size?: number;
  memories: Array<Memory>;
}

export interface RecallRequest {
  text: string;
  scopes?: Array<string>;
  limit?: number;
  maxChars?: number;
}

export interface RecallResponse {
  ok: boolean;
  size?: number;
  memories: Array<Memory>;
  /** A prompt block carrying the recalled memories. */
  block?: string;
  [key: string]: unknown;
}

export interface RememberRequest {
  /** One short sentence. */
  text: string;
  kind?: string;
  scope?: string;
  tags?: Array<string>;
  source?: MemorySource;
}

export interface RememberResponse {
  ok: boolean;
  action: string;
  record: Memory;
  replaced?: Memory | null;
  size?: number;
}

export interface MemorySyncResponse {
  ok: boolean;
  size?: number;
  memories: Array<Memory>;
  [key: string]: unknown;
}

export interface HistoryStreamEvent {
  /** The SSE event name. */
  event: "hello" | "records";
  newest?: number;
  size?: number;
  version?: string;
  ids?: Array<string>;
  at?: number;
}

export type TaskStatus = "queued" | "running" | "waiting" | "paused" | "done" | "failed" | "stopped";

/** Whose material the whole task answers from, since gateway 0.247.0 (`takes` lists `sources`): `mine-only` closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; `mine-first` looks in the person's material first; `web-first` leads with the web. Absent or empty: the person's setting, as it stands while the task runs. A caller other than the person's own client can only narrow it to `mine-only`, and a value that is not one of the three reads as `mine-only`. When it is absent the `x-chatpanel-sources` header of the request is read instead. */
export type TaskSources = string;

export interface TaskCreate {
  /** The person's own words. */
  goal: string;
  /** `turn` starts as a fast durable turn and promotes in-place to `job` only when browser control, a coding agent, an ask, or sustained multi-step work is needed; `job` starts directly as a background job. */
  tier?: "turn" | "job";
  /** The model to run it with, or `auto` / `router:auto` to let the gateway route across available models; absent uses `tasks.model` if set, else auto-routes among available models. */
  model?: string;
  /** Optional reasoning and harness effort level (`low`, `medium`, `high`, `max`). */
  effort?: "low" | "medium" | "high" | "max";
  from?: "panel" | "desktop" | "cli" | "channel" | "phone" | "schedule" | "mcp";
  approvals?: TaskApprovals;
  browser?: TaskBrowser;
  sources?: TaskSources;
  /** Optional extra instructions scoped to this task. */
  instructions?: string;
  /** Set `agent` to hand the job directly to the named coding agent in its own session (`takes` includes `agent`). */
  runner?: "agent";
  /** Chat thread metadata (`id`, `title`, `ids`, `answerId`, `workingDir`) used when `runner: agent` resumes the chat's coding-agent session. */
  thread?: AnyObject;
  /** Open page snapshots attached beside the goal (`takes` includes `pages`). */
  pages?: Array<AnyObject>;
  /** Earlier conversation turns (`{ role, text }`) carried beside the goal (`takes` includes `earlier`). */
  earlier?: Array<AnyObject>;
  /** Knowledge bases (`{ id, name }`) attached to this task (`takes` includes `bases`). */
  bases?: Array<AnyObject>;
  /** Inline text attachments (`{ kind, title, text, url?, mime? }`) carried directly into the durable turn (`takes` includes `attachments`). */
  attachments?: Array<AnyObject>;
  budget?: {
    steps?: number;
    /** Active minutes; time spent waiting on the person does not count. */
    minutes?: number;
  };
}

/** When — wall clock, in the gateway's local time. `once` takes `at`; `interval` `everyMs`; `daily` `hour`, `minute` and `weekdaysOnly`; `weekly` also `weekday` (Sunday = 0); `cron` a five-field `expr`. */
export interface Schedule {
  kind: "once" | "interval" | "daily" | "weekly" | "cron";
  at?: number;
  everyMs?: number;
  hour?: number;
  minute?: number;
  weekday?: number;
  weekdaysOnly?: boolean;
  expr?: string;
}

export interface RoutineCreate {
  /** The person's own words — each run's goal. */
  goal: string;
  schedule: Schedule;
  approvals?: TaskApprovals;
  /** The model each run uses, or `auto` / `router:auto` to pick dynamically on each run; absent uses `tasks.model` if set, else auto-routes among available models. */
  model?: string;
  onMissed?: "skip" | "runOnce" | "runAll";
  budget?: {
    steps?: number;
    minutes?: number;
  };
}

export interface RoutinePatch {
  goal?: string;
  schedule?: Schedule;
  approvals?: TaskApprovals;
  model?: string;
  onMissed?: "skip" | "runOnce" | "runAll";
  enabled?: boolean;
  budget?: {
    steps?: number;
    minutes?: number;
  };
}

export interface Routine {
  id: string;
  title: string;
  /** Only when one routine is read (routines.get). */
  goal?: string;
  schedule: Schedule;
  /** The schedule in words */
  when: string;
  enabled: boolean;
  nextAt?: number;
  approvals: TaskApprovals;
  model?: string;
  budget?: {
    steps?: number;
    minutes?: number;
  };
  onMissed?: "skip" | "runOnce" | "runAll";
  runs: number;
  lastAt?: number;
  lastTaskId?: string;
  /** Why the last occurrence did not run; empty when it did. */
  note?: string;
  createdAt?: number;
  updatedAt?: number;
}

/** Where the task browses when it must act on a site (it searches and reads without a browser first): `own` is the person's Chrome, signed in, through the ChatPanel side panel, in a minimised window — only for a task that panel started, and the task carries on in `separate` when the panel is closed; `separate` is the gateway's own Chrome profile (gateway 0.192.0+). */
export type TaskBrowser = "own" | "separate";

/** Who says yes when the task would commit its person (gateway 0.188.0; events task-approval.js). ask — every commit waits for the person (the default, and what older tasks read as). never — the task commits nothing; a commit is refused and it finishes with what is left to do. auto — the gateway's on-device decide model may say yes, seeing only the person's own words, and only for a form step on a site they named; paying, booking, deleting, signing in, creating an account and posting always ask. trust — approval given once (gateway 0.197.0): every commit, and the task's hand-off to the person's coding agent, goes ahead with no judge; paying, booking, deleting, signing in, creating an account and posting still ask. A task created with no mode takes the person's shared Approvals setting. A client that predates it reads `trust` as `ask`. */
export type TaskApprovals = "ask" | "auto" | "trust" | "never";

export interface TaskChoice {
  choice: "done" | "skip" | "allow" | "deny" | "reply" | "stop";
  /** The card's words: I'm done, Skip, Allow, Deny, Reply, Stop task. */
  label: string;
}

export interface TaskNeed {
  /** Answer with this as needId. */
  id: string;
  kind: "takeover" | "approve" | "question";
  prompt: string;
  url?: string;
  /** An approval's kind of commit (null on other asks, and on approvals from before 0.189.0). */
  commit?: "submit" | "send-details" | "agree" | "pay" | "book" | "delete" | "signin" | "account" | "publish" | null;
  expiresAt: number;
  choices?: Array<TaskChoice>;
}

export interface TaskSummary {
  id: string;
  title: string;
  from?: string;
  status: TaskStatus;
  reason?: string;
  approvals?: TaskApprovals;
  browser?: TaskBrowser;
  need?: (TaskNeed);
  steps: number;
  budget?: {
    steps?: number;
    minutes?: number;
  };
  activeMs?: number;
  createdAt?: number;
  updatedAt?: number;
}

export interface TaskLogLine {
  n: number;
  at: number;
  kind: "step" | "note" | "steer" | "ask" | "answer" | "error" | "result";
  text: string;
}

/** The whole record (events agent-task.js), with its list row as `summary`. */
export interface Task {
  id: string;
  goal: string;
  title?: string;
  status: TaskStatus;
  result?: string;
  reason?: string;
  approvals?: TaskApprovals;
  browser?: TaskBrowser;
  sources?: TaskSources;
  log: Array<TaskLogLine>;
  /** Gateway 0.228.0+: the exchanges before the one now, oldest first. `goal` stays the first request and `result` the latest answer. */
  turns?: Array<{
    ask: string;
    answer?: string;
    status: "done" | "failed" | "stopped";
    reason?: string;
    at?: number;
  }>;
  /** Gateway 0.228.0+: the follow-up the task is on now; null when it is on its first request (`goal`). */
  ask?: {
    text?: string;
    at?: number;
    /** The log line this turn began at. */
    from?: number;
  };
  summary?: TaskSummary;
  [key: string]: unknown;
}

export interface AgentBrowserStatus {
  /** A Chromium-family browser is installed for tasks to use. */
  available?: boolean;
  running?: boolean;
  headless?: boolean;
  tabs?: number;
  reason?: string;
  /** Gateway 0.229.0+: the window opened for the person to sign in is still held open. */
  signIn?: boolean;
}

export interface TasksStreamEvent {
  /** `text` (gateway 0.191.0+) is what a running task's model is writing now — live, never stored; skip it if you only need moves. */
  type: "hello" | "task" | "text";
  /** On `hello`. */
  at?: number;
  /** The task that changed */
  id?: string;
  removed?: boolean;
  /** On `text`: the words so far in the model's current reply — its narration, or the answer it is writing. Each frame replaces the last. */
  text?: string;
}

export interface TaskEvent {
  type: "task";
  task: Task;
  summary: TaskSummary;
}

export interface TeamsStreamEvent {
  type: "hello" | "run";
  /** On `hello`. */
  at?: number;
  /** The run that changed. */
  id?: string;
  /** True when the run left the store. */
  removed?: boolean;
}

export interface PrefsEvent {
  type: "hello" | "changed";
  revision?: number;
  stamps?: {
    [key: string]: number;
  };
  /** The sections the other client wrote. */
  applied?: Array<string>;
  by?: string;
  [key: string]: unknown;
}

export interface PrefSection {
  value: unknown;
  updatedAt?: number;
  by?: string;
}

export interface Prefs {
  ok: boolean;
  revision: number;
  sections?: {
    [key: string]: PrefSection;
  };
  stamps?: {
    [key: string]: number;
  };
}

export interface PrefsWrite {
  sections: {
    [key: string]: PrefSection;
  };
  /** Which client is writing. */
  by?: string;
}

export interface PrefsWriteResult {
  ok: boolean;
  revision: number;
  applied?: Array<string>;
  kept?: Array<string>;
  [key: string]: unknown;
}

export interface RestoreItem {
  id: string;
  label: string;
  why: string;
}

export interface GatewaySettings {
  type: "chatpanel-gateway-settings";
  v?: number;
  /** The gateway that wrote it. */
  version?: string;
  config: AnyObject;
  notCarried?: Array<RestoreItem>;
  [key: string]: unknown;
}

export interface SettingsExport {
  ok: boolean;
  settings: AnyObject;
  gateway: GatewaySettings;
}

export interface SettingsImport {
  settings?: AnyObject;
  gateway?: GatewaySettings;
  [key: string]: unknown;
}

export interface SettingsImportResult {
  ok: boolean;
  /** The shared sections restored. */
  sections?: Array<string>;
  /** The gateway config sections restored. */
  applied?: Array<string>;
  redo?: Array<RestoreItem>;
}

export interface RunEvent {
  seq?: number;
  type: string;
  at?: number;
  payload?: AnyObject;
  [key: string]: unknown;
}

export interface TeamRun {
  id: string;
  client?: string;
  team?: AnyObject;
  status?: string;
  events?: Array<RunEvent>;
  [key: string]: unknown;
}

export interface TeamRunCreate {
  id?: string;
  /** Which client is running it. */
  client?: string;
  team?: AnyObject;
  request?: AnyObject;
}

export interface Project {
  id: string;
  status?: string;
  jobs?: Array<AnyObject>;
  [key: string]: unknown;
}

export interface QuarantinedSkill {
  id?: string;
  path?: string;
  source?: string;
  verdict?: "suspicious" | "dangerous";
  [key: string]: unknown;
}

/** An A2A Agent Card (protocol 1.0). Unknown fields are preserved, so a card from a later spec round-trips. */
export interface AgentCard {
  name: string;
  description: string;
  version: string;
  supportedInterfaces?: Array<{
    url?: string;
    /** JSONRPC, GRPC, HTTP+JSON — an open string, so an unknown binding is carried. */
    protocolBinding?: string;
    protocolVersion?: string;
    /** Echoed on every request to this interface when set. */
    tenant?: string;
  }>;
  provider?: {
    organization?: string;
    url?: string;
  };
  capabilities?: {
    streaming?: boolean;
    pushNotifications?: boolean;
    extendedAgentCard?: boolean;
    [key: string]: unknown;
  };
  defaultInputModes?: Array<string>;
  defaultOutputModes?: Array<string>;
  skills?: Array<{
    [key: string]: unknown;
  }>;
  iconUrl?: string;
  documentationUrl?: string;
  [key: string]: unknown;
}

/** Either `url` or `card` identifies the agent; either `text` or `message` is what to say. */
export interface A2ASendRequest {
  url?: string;
  card?: AgentCard;
  /** Shorthand for a one-part text message. */
  text?: string;
  /** A full A2A Message. */
  message?: {
    [key: string]: unknown;
  };
  /** Groups related interactions. */
  contextId?: string;
  /** Continues an existing task — how an input or auth stop is answered. */
  taskId?: string;
  /** Do not wait for a terminal or interrupted state. */
  returnImmediately?: boolean;
  auth?: string;
}

/** The reply, plus the two facts every caller derives — done, and what a person must do. */
export interface A2AResult {
  ok?: boolean;
  /** A2A returns one or the other; an agent answering at once creates no task. */
  kind?: "task" | "message";
  task?: {
    [key: string]: unknown;
  };
  message?: {
    [key: string]: unknown;
  };
  /** The answer as text — artifacts first, then what the agent actually said. */
  text?: string;
  done?: boolean;
  /** `answer` for TASK_STATE_INPUT_REQUIRED, `approval` for TASK_STATE_AUTH_REQUIRED, null otherwise. */
  needs?: "answer" | "approval";
}

/** An agent definition, read from whichever tool's dialect wrote it. */
export interface AgentDef {
  id: string;
  name?: string;
  purpose?: string;
  dialect?: "chatpanel" | "claude" | "codex" | "a2a";
  /** The folder it was read from: chatpanel, claude, codex, agents-dir, external. */
  source?: string;
  label?: string;
  /** Relative to the root it was found in. */
  path?: string;
  writable?: boolean;
  engine?: {
    [key: string]: unknown;
  };
  grants?: Array<string>;
  skills?: Array<string>;
  promptChars?: number;
  /** Only on `GET /agent-defs/{agentId}`. */
  prompt?: string;
  /** What the dialect could not map — an unmapped tool is reported, never widened into a grant. */
  warnings?: Array<string>;
  scanned?: {
    [key: string]: unknown;
  };
  [key: string]: unknown;
}

export interface AgentExportRequest {
  agent: AgentDef;
  /** The dialect to write. */
  to: "claude" | "codex" | "chatpanel";
  /** Only ever after a plan reported `theirs` and a person agreed. */
  overwrite?: boolean;
}

export interface AgentExportPlan {
  to?: string;
  label?: string;
  /** The exact file that would be written. */
  path?: string;
  /** Its rendered contents. */
  text?: string;
  exists?: boolean;
  /** `theirs` means ChatPanel did not write it, or it has been edited since. */
  status?: "new" | "ours" | "theirs";
  fidelity?: AgentFidelity;
}

/** What survives a trip into a dialect, derived from what that dialect declares it can express. */
export interface AgentFidelity {
  dialect?: string;
  lossless?: boolean;
  carried?: Array<string>;
  dropped?: Array<{
    field?: string;
    why?: string;
  }>;
}

export interface Skill {
  id: string;
  name?: string;
  description?: string;
  promptChars?: number;
  /** Only on `GET /skills/{skillId}`. */
  prompt?: string;
  [key: string]: unknown;
}

export interface Transcription {
  text: string;
  /** verbose_json only */
  task?: "transcribe";
  /** verbose_json only */
  language?: string;
  /** Seconds of audio; verbose_json only. */
  duration?: number;
  /** Who transcribed; verbose_json only. */
  provider?: "embedded" | "remote" | "container";
  took_ms?: number;
  /** verbose_json only. */
  segments?: Array<{
    id: number;
    start: number;
    end: number;
    text: string;
    /** With diarize=true. */
    speaker?: string;
  }>;
}

export interface FusionList {
  kinds: {
    [key: string]: {
      id?: string;
      label?: string;
      gain?: "recall" | "speed" | "reliability";
      what?: string;
      for?: Array<string>;
    };
  };
  fusions: Array<{
    id: string;
    kind: "union" | "draft" | "fallback";
    capability: string;
    label?: string;
    members: Array<string | {
      id: string;
      role?: "target" | "draft";
    }>;
    /** Read from the gateway’s state, not composed. */
    derived?: boolean;
    /** For a derived one: ner, or the runtime service. */
    source?: string;
    running?: boolean;
    /** The fusion in a sentence. */
    describe?: string;
  }>;
}

export interface BrowserInfo {
  kind: "chrome" | "edge" | "firefox" | "brave" | "opera" | "chromium" | "other";
  version?: string;
}

export interface LinkPairRequest {
  /** Absent is a phone. */
  kind?: "phone" | "partner";
  /** A phone pairing — what the phone calls this computer. */
  name?: string;
  partner?: {
    /** What the owner calls the partner. */
    name: string;
  };
  /** What the partner may reach: `models` (GET /v1/models), `chat` (POST /v1/chat/completions and /v1/messages to API models), `agents` (also the coding agents, as the owner's own turn runs them — the Coding Agents settings, the sandbox and the org policy decide what they may do, in the partner's own folder, and the owner answers their approval prompts; needs chat; 0.90.0+), `files` (its data, skills, subagents and instructions in that folder — /v1/link/files; needs agents; 0.92.0+). An array or a comma list; absent is models and chat. */
  scopes?: Array<"models" | "chat" | "agents" | "files"> | string;
  /** The partner's one path. Absent is the gateway's own route. */
  route?: "link" | "relay" | "tailscale" | "cloudflare";
  /** The https relay for `route relay`. */
  relay?: string;
  /** Where the partner's agents work (with `agents`, 0.90.0+): an absolute path or ~/…; absent is ~/.chatpanel/partners/<name>. Never the disk or the home folder. */
  folder?: string;
  /** The owner saw the preview and said yes. Without it nothing is issued. */
  confirm?: boolean;
}

export interface LinkPartnerPreview {
  partner: string;
  scopes: Array<string>;
  agents: boolean;
  route: string;
  /** The one host the partner's server will connect to. */
  host: string;
  /** Where its agents will work (with agents). */
  folder?: string;
  /** The confirmation as the owner reads it. */
  lines: Array<string>;
}

export interface LinkPairResult {
  /** A phone's QR text. */
  uri?: string;
  /** The QR as SVG. */
  svg?: string;
  /** Epoch ms when the code stops working. */
  expiresAt?: number;
  /** The device id it pairs. */
  room?: string;
  /** Partner pairings — false is a preview only. */
  confirmed?: boolean;
  preview?: LinkPartnerPreview;
  /** A partner's one-time `cplink1.` code — give it to the partner through a channel you trust. */
  code?: string;
  kind?: string;
  partner?: {
    name?: string;
  };
  scopes?: Array<string>;
  route?: string;
  host?: string;
}

export interface LinkRouteRequest {
  route: "link" | "relay" | "tailscale" | "cloudflare";
  /** The relay (relay) or this computer's tunnel address (tailscale */
  url?: string;
  /** A tunnel route keeps ChatPanel Link as the phones' fallback unless false. */
  fallback?: boolean;
}

export interface RuntimePlugins {
  ok?: boolean;
  engines?: Array<{
    id: string;
    label: string;
    /** local | remote for a manifest; local | container for a built-in. */
    kind: string;
    builtin?: boolean;
    /** shipped | own */
    source?: string;
    provides?: Array<string>;
    [key: string]: unknown;
  }>;
  refused?: Array<{
    file?: string;
    error?: string;
  }>;
}

export interface TailscaleState {
  state: "missing" | "stopped" | "no-https" | "ready" | "serving";
  /** This computer's https://…ts.net origin. */
  address?: string | null;
  /** The tailnet's DNS name (never its owner's email). */
  tailnet?: string;
  serving?: boolean;
  /** Another target already on the Link path — setting up replaces it. */
  servingOther?: string;
  /** What the person does about a state that is not ready. */
  why?: string;
  /** The Settings row every client draws (events tailscaleRow) — the words, and the one action to offer. */
  row?: {
    text?: string;
    action?: "setup" | "remove" | "install" | "admin" | null;
  };
}

export interface LinkApproval {
  id: string;
  /** The partner whose agent asks. */
  partner: string;
  device?: string;
  /** The partner's conversation (`partner.<device>.<thread>`), or the turn's own. */
  conversation?: string;
  /** Who asks and what kind of action — "Atlas’s agent asks — run a command?" */
  title: string;
  /** The command */
  body: string;
  tool?: string;
  createdAt: number;
  /** When it becomes a no. */
  expiresAt: number;
}

export interface LinkPartnerFile {
  /** Relative to the partner's folder. */
  path: string;
  size: number;
  modifiedAt?: number;
}

export interface LinkDevice {
  id: string;
  kind?: "phone" | "partner";
  name: string;
  pairedAt?: number | null;
  lastSeen?: number | null;
  online?: boolean;
  /** tunnel or relay, while online. */
  via?: string | null;
  partner?: {
    name?: string;
  };
  scopes?: Array<string>;
  /** A partner's route */
  route?: string | null;
  host?: string;
  /** A tunnel partner whose door shut when the gateway's route moved — pair it again to move it. */
  routeClosed?: boolean;
  /** Where a partner's agents work (0.90.0+, with agents). */
  folder?: string;
  staleRelay?: string;
  tunnelNeedsRelink?: boolean;
}

export interface LinkStatus {
  enabled: boolean;
  route?: string;
  relay?: string | null;
  tunnel?: string | null;
  problem?: string;
  routes?: Array<{
    [key: string]: unknown;
  }>;
  setup?: {
    [key: string]: unknown;
  };
  devices: Array<LinkDevice>;
  /** A phone code waiting to be scanned. */
  pairing?: {
    [key: string]: unknown;
  } | null;
  /** A partner code waiting to be used. */
  partnerPairing?: {
    [key: string]: unknown;
  } | null;
  agentSessions?: boolean;
}

export interface BrowserStatus {
  connected: boolean;
  /** Calls waiting on the browser. */
  pending: number;
  /** A browser holds the stream but has not announced yet. */
  waiting?: boolean;
  browser?: BrowserInfo;
  /** The extension's version. */
  extension?: string;
  /** The page tool: { name, description, parameters } — hand it to a model as it is. */
  spec?: {
    [key: string]: unknown;
  };
  /** The guidance that goes with the tool. */
  system?: string;
  /** The full specs behind the dispatcher (gateway 0.59.1+) — a hub lists each action with its own arguments. */
  actions?: Array<{
    [key: string]: unknown;
  }>;
  /** The browser runs agent tasks' browsing (gateway 0.192.0+). */
  jobs?: boolean;
}

export interface BrowserCall {
  /** A page action: open_tab, navigate, read_page, inspect_page, fill_form, click_by_text, screenshot, describe… */
  action: string;
  args?: {
    [key: string]: unknown;
  };
  /** What the person asked for — shown to them when the browser asks to be used. */
  task?: string;
  timeoutMs?: number;
}

export interface BrowserCallResult {
  ok: boolean;
  /** The page action's result — its text, or text with a screenshot. */
  result: string | {
    text: string;
    /** A data URL. */
    image?: string;
  };
}

export interface BrowserStreamEvent {
  event: "hello" | "call" | "cancel" | "replaced";
  /** On `hello`. */
  session?: string;
  /** On `hello` — the gateway's. */
  version?: string;
  /** On `call` and `cancel`. */
  id?: string;
  action?: string;
  args?: {
    [key: string]: unknown;
  };
  task?: string;
}

export interface BrowserAnnounce {
  session: string;
  browser?: BrowserInfo;
  extension?: string;
  spec: {
    [key: string]: unknown;
  };
  system?: string;
  /** Optional — the full specs behind the dispatcher. */
  actions?: Array<{
    [key: string]: unknown;
  }>;
  /** The browser also runs an agent task's browsing in a window of its own (gateway 0.192.0+). Those calls come only from the task host — POST /v1/browser/call refuses job_* actions. */
  jobs?: boolean;
}

export interface BrowserResult {
  session: string;
  id: string;
  result: string | {
    text: string;
    image?: string;
  };
}

export interface McpServerSummary {
  id: string;
  name: string;
  transport: "http" | "stdio";
  enabled: boolean;
  /** Origin and pathname only (query and credentials stripped). */
  url?: string;
  policyBlocked?: boolean;
  backoffUntil?: number;
  lastError?: string;
  oauth?: {
    connected?: boolean;
    issuer?: string;
    stale?: boolean;
    by?: string;
  };
}

export interface McpServersResponse {
  ok: boolean;
  servers: Array<McpServerSummary>;
}

export interface McpToolSpec {
  /** Globally unique prefixed name (`mcp_<server>_<tool>`). */
  name: string;
  /** Native tool name advertised by the MCP server. */
  rawName: string;
  server: string;
  serverId: string;
  description?: string;
  inputSchema?: {
    [key: string]: unknown;
  };
  annotations?: {
    [key: string]: unknown;
  };
}

export interface McpToolsResponse {
  ok: boolean;
  servers: Array<McpServerSummary>;
  tools: Array<McpToolSpec>;
}

export interface McpCallRequest {
  /** Optional server id */
  server?: string;
  /** Prefixed (`mcp_<server>_<tool>`) or raw server tool name. */
  tool: string;
  /** JSON arguments for the tool. */
  arguments?: {
    [key: string]: unknown;
  };
}

export interface McpCallResponse {
  ok: boolean;
  server: string;
  serverId: string;
  tool: string;
  prefixedTool?: string;
  text: string;
  isError?: boolean;
  signIn?: {
    [key: string]: unknown;
  };
}

/** Consensus configuration for quorum-pattern teams. */
export interface TeamQuorum {
  mode?: "majority" | "unanimous" | "judge";
  threshold?: number;
}

/** Bounded maker-checker critique loop settings. */
export interface TeamLoop {
  maxRounds?: number;
  targetRole?: string;
  reviewerRole?: string;
}

/** Shared Knowledge Bases, Binders, and automatic output publishing settings for a team. */
export interface TeamWorkspace {
  kbIds?: Array<string>;
  binderIds?: Array<string>;
  autoSaveNote?: boolean;
  outputBinderId?: string;
  outputBinderTitle?: string;
}

/** Scoped Knowledge Bases and Binders attached to a specific role node. */
export interface TeamRoleContext {
  kbIds?: Array<string>;
  binderIds?: Array<string>;
}

export interface TeamRole {
  id: string;
  name?: string;
  mode?: "model" | "subagent" | "recipe" | "team";
  prefer?: "cheap" | "balanced" | "strong";
  model?: string;
  agent?: string;
  recipe?: string;
  subteam?: string;
  prompt?: string;
  /** Concise expected deliverable handed off by this role. */
  output?: string;
  grants?: Array<string>;
  dependsOn?: Array<string>;
  /** Board events that wake this role asynchronously (event-driven blackboard). */
  listen?: Array<"mention" | "finding" | "draft" | "question" | "decision" | "revision_requested">;
  maxRuns?: number;
  context?: TeamRoleContext;
  [key: string]: unknown;
}

export interface TeamDefinition {
  name: string;
  description?: string;
  /** Orchestration topology pattern. */
  pattern?: "dag" | "quorum" | "event" | "loop" | "router" | "hierarchy";
  plan?: "fixed" | "planner";
  merge?: "judge" | "converge" | "concat" | "first";
  judge?: string;
  quorum?: TeamQuorum;
  loop?: TeamLoop;
  workspace?: TeamWorkspace;
  roles: Array<TeamRole>;
  budget: AnyObject;
  enabled?: boolean;
  builtin?: boolean;
  createdAt?: number;
  [key: string]: unknown;
}

export interface VerifyRequest {
  action?: "verify" | "check_certificate";
  mode?: "off" | "fast" | "strict" | "formal";
  summary?: string;
  question?: string;
  claims?: Array<{
    [key: string]: unknown;
  }>;
  passages?: Array<{
    [key: string]: unknown;
  }>;
  docs?: Array<{
    [key: string]: unknown;
  }>;
  rules?: Array<{
    [key: string]: unknown;
  }>;
  facts?: Array<{
    [key: string]: unknown;
  }>;
  datalogRules?: Array<{
    [key: string]: unknown;
  }>;
  bindings?: {
    [key: string]: unknown;
  };
  kb?: string;
  contextId?: string;
  model?: string;
  asOf?: string;
  conformalAlpha?: 0.01 | 0.05 | 0.1;
  layers?: {
    [key: string]: boolean;
  };
  closedOrDenied?: Array<{
    [key: string]: unknown;
  }>;
  hiddenRefs?: Array<{
    [key: string]: unknown;
  }>;
  complete?: boolean;
  sign?: boolean;
  playground?: boolean;
  certificate?: VerificationCertificate;
  evidence?: Array<{
    [key: string]: unknown;
  }>;
  [key: string]: unknown;
}

export interface VerificationCertificate {
  version: number;
  mode?: "off" | "fast" | "strict" | "formal";
  verdict: "verified" | "provisional" | "issues_found" | "unverified" | "skipped";
  completeness: "complete" | "bounded" | "partial";
  manifestHash?: string;
  merkleRoot?: string;
  queryHash?: string;
  counts?: {
    [key: string]: number;
  };
  scope?: {
    [key: string]: unknown;
  };
  standing?: {
    [key: string]: unknown;
  };
  nonInterference?: {
    [key: string]: unknown;
  };
  issuedAt?: number;
  signature?: {
    alg?: string;
    keyId?: string;
    value?: string;
  };
  [key: string]: unknown;
}

export interface VerifyResponse {
  ok?: boolean;
  mode?: "off" | "fast" | "strict" | "formal";
  summary?: string;
  claims?: Array<{
    [key: string]: unknown;
  }>;
  conflicts?: Array<{
    [key: string]: unknown;
  }>;
  evidence?: Array<{
    [key: string]: unknown;
  }>;
  smtLib2?: string;
  certificate?: VerificationCertificate;
  note?: string;
  quotaExceeded?: boolean;
  quota?: {
    [key: string]: unknown;
  };
  signature?: {
    [key: string]: unknown;
  };
  drift?: {
    [key: string]: unknown;
  };
  valid?: boolean;
  [key: string]: unknown;
}

export interface VerifyUsageResponse {
  ok: boolean;
  plan: "free" | "pro" | "team";
  usage: {
    [key: string]: unknown;
  };
  quota: {
    [key: string]: unknown;
  };
  config: {
    [key: string]: unknown;
  };
}

export interface VerifyPresetsResponse {
  ok: boolean;
  presets: Array<{
    [key: string]: unknown;
  }>;
}

