# GENERATED FROM openapi/chatpanel-gateway.yaml BY tools/gen-core.mjs — DO NOT EDIT. Edit the spec, run `npm run gen:core`.
from typing import Any, Dict, List, Literal, NotRequired, TypedDict, Union

class Context(TypedDict, total=False):
    """Context"""
    id: str
    title: str
    color: Literal["blue", "orange", "green", "purple", "pink", "teal", "gray"]
    about: str
    keywords: List[str]
    counts: NotRequired[Dict[str, Any]]
    last: NotRequired[int]  # The newest item's time (ms).
    updatedAt: int
    instructions: NotRequired[str]  # How Chap answers inside it (v2, 0.156.0) — empty for a caller without read.
    refs: NotRequired[List["ContextRef"]]  # What it points at, by reference (v2). A ref the caller cannot open in its own system is `locked` (name only) or absent (hidden), as the context's creator chose.
    mcp_servers: NotRequired[Union[List[str], None]]  # The MCP servers a turn inside it may find; null = every one (v2).
    skills: NotRequired[Union[List[str], None]]  # The skills a turn inside it may find; null = every one (v2).
    access: NotRequired["ContextAccess"]


ContextTurn = Union[Dict[str, Any], None]

class ContextRef(TypedDict, total=False):
    """ContextRef"""
    key: str  # `<type>:<id>`.
    type: Literal["kb", "folder", "gw", "bedrock", "copilot-space", "vector-store", "file-search-store", "notebook", "mcp-resource"]
    id: NotRequired[str]
    name: NotRequired[str]
    provider: NotRequired[str]
    noAccess: NotRequired[Literal["locked", "hidden"]]  # Overrides the context's choice for this ref.
    locked: NotRequired[bool]  # The caller cannot open it in its own system; only its name is shown.
    at: NotRequired[int]


class ContextAccess(TypedDict, total=False):
    """Who may reach the context — shown to its owner and managers only (v2, 0.156.0)."""
    agents: NotRequired[Union[List[str], None]]  # Agents that may find and use it, by name; null = none.
    people: NotRequired[Dict[str, Literal["viewer", "editor", "manager"]]]  # A person's id or `group:<id>` → role.
    noAccess: NotRequired[Literal["locked", "hidden"]]  # What a viewer sees of a ref they cannot open in its own system.


class ContextEdit(TypedDict, total=False):
    """ContextEdit"""
    name: NotRequired[str]
    color: NotRequired[Literal["blue", "orange", "green", "purple", "pink", "teal", "gray"]]
    about: NotRequired[str]
    keywords: NotRequired[List[str]]
    instructions: NotRequired[str]
    mcp_servers: NotRequired[Union[List[str], None]]
    skills: NotRequired[Union[List[str], None]]
    noAccess: NotRequired[Literal["locked", "hidden"]]  # Needs the manage role.
    agents: NotRequired[Union[List[str], None]]  # Needs the manage role.


AnyObject = Dict[str, Any]
"""A domain object whose shape is owned by `@chatpanel/events`; the SDK carries it as-is."""

class ErrorResponse(TypedDict, total=False):
    """ErrorResponse"""
    error: Union[str, Dict[str, Any]]


class Health(TypedDict, total=False):
    """Health"""
    ok: bool
    version: str  # The gateway's semver; every version gate reads this.
    backend: NotRequired[str]
    tier: NotRequired[Literal["basic", "full"]]  # Redaction tier.
    pairing: NotRequired[bool]  # Present from 0.9.0 — this gateway can pair a client.
    managed: NotRequired["AnyObject"]
    managedBy: NotRequired[str]
    bridge: NotRequired["AnyObject"]
    stt: NotRequired["AnyObject"]
    tts: NotRequired["AnyObject"]


class WhoAmI(TypedDict, total=False):
    """WhoAmI"""
    ok: bool
    trust: Literal["token", "pinned", "unpaired", "local", "web"]
    paired: bool  # True when this caller may reach token-gated routes.
    version: str


class PolicySummary(TypedDict, total=False):
    """PolicySummary"""
    org: NotRequired[str]
    name: NotRequired[str]
    signed: bool
    policyHash: NotRequired[str]
    locks: List[str]
    enforces: Dict[str, Any]
    agents: NotRequired[Dict[str, Any]]
    redaction: NotRequired[Dict[str, Any]]
    sandbox: NotRequired[Dict[str, Any]]


class PolicyResponse(TypedDict, total=False):
    """PolicyResponse"""
    ok: bool
    managed: bool
    policy: Dict[str, Any]


class PairingCode(TypedDict, total=False):
    """PairingCode"""
    ok: bool
    code: str
    display: NotRequired[str]
    expiresAt: int  # ms since epoch


class Paired(TypedDict, total=False):
    """Paired"""
    ok: bool
    token: str  # The gateway token. A secret — store it 0600 or in the platform keychain; never log it.
    bridgeToken: NotRequired[str]  # The bridge's token when this machine has one.


class Audit(TypedDict, total=False):
    """Audit"""
    version: NotRequired[str]
    startedAt: NotRequired[int]


class Model(TypedDict, total=False):
    """Model"""
    id: str
    object: Literal["model"]
    owned_by: NotRequired[str]
    provider: NotRequired[str]
    provider_type: NotRequired[Literal["agent", "openai", "anthropic"]]  # 0.6.64+
    api: NotRequired[str]
    endpoints: NotRequired[List[str]]
    available: NotRequired[bool]  # 0.6.64+ for bridge agents — whether the CLI is installed.
    configured: NotRequired[bool]  # 0.6.66+ — false when a turn is known to fail for something the user can fix.
    reason: NotRequired[str]
    tools: NotRequired[bool]  # False when the agent cannot take per-turn tools.
    reach: NotRequired[Literal["device", "trusted", "any"]]  # 0.40.0+ — where the model runs, which is what a privacy ceiling reads: `device` on this machine, `trusted` on the private network, `any` a cloud. For a coding agent it is where its MODEL is (Codex → OpenAI is `any`; OpenCode over Ollama is `device`), never where the CLI process runs. Every row is served on the gateway's loopback address, so the address says nothing — read this field.


class ModelList(TypedDict, total=False):
    """ModelList"""
    object: Literal["list"]
    data: List["Model"]


class ChatMessage(TypedDict, total=False):
    """ChatMessage"""
    role: Literal["system", "user", "assistant", "tool"]
    content: NotRequired[Union[str, List["ChatContentPart"], None]]
    name: NotRequired[str]
    tool_calls: NotRequired[List["AnyObject"]]
    tool_call_id: NotRequired[str]


class ChatContentPart(TypedDict, total=False):
    """One part of a multi-part message — `text`, `image_url`, … in the OpenAI shape."""
    type: str
    text: NotRequired[str]
    image_url: NotRequired["AnyObject"]


class ChatCompletionRequest(TypedDict, total=False):
    """ChatCompletionRequest"""
    model: str  # A model id from `GET /v1/models`; `claude/opus` names an agent and its model.
    messages: List["ChatMessage"]
    stream: NotRequired[bool]
    stream_options: NotRequired["AnyObject"]
    tools: NotRequired[List["AnyObject"]]
    tool_choice: NotRequired[Any]
    temperature: NotRequired[float]
    max_tokens: NotRequired[int]
    chatpanel: NotRequired["ChapTurnOptions"]


class ChapTurnInstructions(TypedDict, total=False):
    """ChapTurnInstructions"""
    language: NotRequired[bool]  # Include the user's preferred response language from shared prefs (default true).
    agent: NotRequired[bool]  # Include the matching Coding Agents card systemPrompt when targeting an agent (default true).
    clock: NotRequired[bool]  # Include today's date in system context and current time when the user asks for it (default true).
    kb: NotRequired[Union[str, List[str]]]  # Knowledge base id or list of ids whose administrator instructions should be folded in.
    text: NotRequired[str]  # Additional custom instruction text for this turn.


class ChapTurnOptions(TypedDict, total=False):
    """Optional ChatPanel gateway turn envelope (stripped before forwarding upstream). Enables gateway-side Chap context assembly — binders, memory recall, and instructions — for any OpenAI-compatible or SDK caller (gateway 0.274.0+)."""
    destination: NotRequired[str]  # Pin routing to a specific destination id.
    reach: NotRequired[str]  # Reach ceiling for this turn (device | trusted | any).
    run: NotRequired["AnyObject"]
    binder: NotRequired[Union[bool, str, List[str]]]  # Binder (context) id, list of ids, or true to resolve binders for `chatId`.
    chatId: NotRequired[str]  # Optional chat record id used when resolving binders for a conversation.
    closedFolders: NotRequired[List[str]]  # Binder folder ref keys out of reach on the calling device.
    memory: NotRequired[Union[bool, Literal["all", "preferences", "instructions", "off"]]]  # Recall and fold the user's durable memory into this turn (`true` uses prefs mode; `'all'`, `'preferences'`, `'instructions'`, or `'off'` overrides).
    instructions: NotRequired[Union[bool, str, "ChapTurnInstructions"]]  # Fold clock, response language, agent card prompt, KB instructions, and/or custom text into the turn's system message.
    tzOffsetMinutes: NotRequired[int]  # Caller timezone offset in minutes (same sign as Date.getTimezoneOffset()) for date/time lines.


class ChatCompletion(TypedDict, total=False):
    """ChatCompletion"""
    id: str
    object: str
    created: NotRequired[int]
    model: NotRequired[str]
    choices: List[Dict[str, Any]]
    usage: NotRequired["AnyObject"]


class ChatCompletionChunk(TypedDict, total=False):
    """One `data:` frame of a streamed completion."""
    id: str
    object: str
    model: NotRequired[str]
    choices: List[Dict[str, Any]]
    usage: NotRequired["AnyObject"]


class RuntimeDocument(TypedDict, total=False):
    """The runtime — Settings › Runtime's one document (docs/sandboxing.md S1)."""
    sandbox: NotRequired["AnyObject"]  # the bridge's /health.sandbox: enabled, mode, runtime, reason?, extras, ownSessions, refused[] (names only), provisioned? (Windows)
    processes: NotRequired[Dict[str, Any]]
    containers: NotRequired[List["AnyObject"]]  # every container the engine has, running or not: name, image, state, status, ports[], ours (a chatpanel- name), engine (0.19.1)
    refused: NotRequired[List["AnyObject"]]  # { id, engine, host, at } newest first
    bridge: NotRequired[Dict[str, Any]]
    engines: NotRequired["AnyObject"]  # podman/docker: { installed, version?, running?, machine? }; preferred; install? { command, url, note }
    services: NotRequired["AnyObject"]  # Per catalogue service (searxng · reranker · opendecision): { id, label, image, container, port, blurb, provides, engine, state, url, configured, answering } — a capability container also { model, default, models: [{ id, label, lang, tier, approxMB, ramMB, licence, recommended, installed, note, unavailable?, ramNote? }], machine: { engineRamMB } } (gateway 0.22+).
    inProcess: NotRequired["AnyObject"]  # rerank and decide answered by the gateway itself, the default since gateway 0.57.0 (a container service above is the alternative): per capability { provider (embedded | container | remote | none — who serves it now), model (when embedded), models: [{ id, label, mb, languages, note }] (the curated list a person may pick; the first is the default), threads, state (idle | downloading | loading | ready | down), progress?, error? }. Pick one with POST /config capabilities.<id> { provider: 'embedded', model } or turn it off with { provider: 'none' }.


class RuntimeActionResult(TypedDict, total=False):
    """RuntimeActionResult"""
    ok: bool
    error: NotRequired[str]
    already: NotRequired[bool]
    url: NotRequired[str]
    answering: NotRequired[bool]
    install: NotRequired["AnyObject"]
    provides: NotRequired[List[str]]  # The capabilities the service now stands behind (gateway 0.20+).
    model: NotRequired[str]  # The model the container runs, on a start or a model pick (gateway 0.22+).
    restarted: NotRequired[bool]  # A model pick re-created a running container.
    note: NotRequired[str]  # A model pick that fits but is tight for the engine's memory.
    freed: NotRequired[int]  # `delete-model` (gateway 0.172+): the bytes removed from the disk.
    removed: NotRequired[int]  # `delete-model`: how many files and folders went.
    plan: NotRequired["RuntimePlan"]


class RuntimeRecipe(TypedDict, total=False):
    """RuntimeRecipe"""
    ok: bool
    model: str  # owner/name:QUANT — what to pass as the service's model.
    quant: str
    arch: NotRequired[Union[str, None]]  # The weights' general.architecture; null when the header could not be read.
    layout: NotRequired[Literal["main", "alt"]]
    main: NotRequired[str]  # The weights file in the repo (the first shard of a split model).
    size: NotRequired[int]  # Bytes of the weights for this quant.
    fits: NotRequired[Union[bool, None]]  # Weights + projector + draft against about three quarters of the memory; null when the memory is unknown.
    ramGB: NotRequired[float]
    quants: List[Dict[str, Any]]
    projector: NotRequired[Union[None, Dict[str, Any]]]
    draft: NotRequired[Union[None, Dict[str, Any]]]


class RuntimePlan(TypedDict, total=False):
    """Whether a local model fits in memory (gateway 0.74+) — `GET /v1/runtime/plan`, and on a start the live-memory check refused."""
    ok: bool
    service: NotRequired[str]
    model: NotRequired[str]
    needMB: NotRequired[int]  # Weights + KV cache + 10% headroom.
    weightsMB: NotRequired[int]
    kvMB: NotRequired[int]  # The KV cache for the context; null when the model's config.json is not on disk.
    context: NotRequired[int]
    contextCounted: NotRequired[bool]
    source: NotRequired[Literal["heatwatch", "total-memory"]]
    fits: NotRequired[bool]
    live: NotRequired[Dict[str, Any]]  # Heatwatch's answer; null without it.
    advice: NotRequired[str]  # One sentence for the person.


class CapabilitiesDocument(TypedDict, total=False):
    """CapabilitiesDocument"""
    capabilities: List["Capability"]
    server: Dict[str, Any]


class Capability(TypedDict, total=False):
    """Capability"""
    id: Literal["detect", "decide", "rerank", "embed", "stt", "tts", "search", "read", "ocr"]
    route: str  # The standard route for this capability on this provider.
    models: NotRequired[List[str]]  # Model capabilities (detect, decide, rerank, embed, stt, tts): the models offered. Required for those.
    providers: NotRequired[List[str]]  # Provider capabilities (search, read): the providers offered — a SearXNG, a SERP scraper, an extractor. Required for those.
    default: NotRequired[str]  # One of `models`, or of `providers`.
    labels: NotRequired[List[str]]  # detect: the loaded model's label vocabulary, BIOES prefixes stripped. Empty until a model is loaded.
    maxTokens: NotRequired[Union[int, None]]  # detect: the tokenizer's limit; null when effectively unbounded.
    requirements: NotRequired["AnyObject"]
    stats: NotRequired["CapabilityStats"]
    runtime: NotRequired["AnyObject"]  # state (off | loading | downloading | ready | error | external), name, dtype, error…
    streaming: NotRequired[str]  # stt: the session route for live dictation.
    voices: NotRequired[str]  # tts: the voices route.


class CapabilityStats(TypedDict, total=False):
    """CapabilityStats"""
    calls: int
    p50Ms: NotRequired[float]
    p95Ms: NotRequired[float]
    maxMs: NotRequired[float]
    lastMs: NotRequired[float]
    charsPerSec: NotRequired[Union[float, None]]


class KeptAudio(TypedDict, total=False):
    """KeptAudio"""
    count: int  # Sessions kept.
    bytes: int  # Their size on disk.
    folder: str  # Where they are, on this computer.
    open: int  # Kept sessions still being recorded.
    forgets: NotRequired[bool]  # This gateway can delete one meeting's audio (0.238.0+).
    sessions: List[Dict[str, Any]]  # Newest first (at most 200).


class KeptAudioRemoved(TypedDict, total=False):
    """KeptAudioRemoved"""
    ok: NotRequired[bool]
    removed: int  # Sessions deleted.
    failed: int  # Sessions that could not be deleted; tried again at the next deletion or sweep.
    recording: int  # Sessions still recording; deleted when they end.


class DictationEditRequest(TypedDict, total=False):
    """DictationEditRequest"""
    utterance: str  # One finished utterance from speech-to-text, as heard (up to 2,000 characters).
    text: NotRequired[str]  # What this dictation wrote so far; only its last 4,000 characters are read.
    session: NotRequired[str]  # The speech session the utterance was heard on. When that session is kept (opened with `keep: true`), the decision — the line heard, the command, what the shared rules type — is written beside its audio; nothing is written for one that is not kept.
    capture: NotRequired[Literal["dictation", "room", "meeting"]]  # Where the utterance was said, for the kept record's typed text (events dictation-edit.js). Absent: dictation.


class DictationEditDecision(TypedDict, total=False):
    """DictationEditDecision"""
    kind: Literal["text", "scratch", "replace", "change", "rename_speaker", "language", "transform", "transform_stop"]
    scope: NotRequired[Literal["last_sentence", "last_paragraph", "all", "from_now_on"]]  # scratch / replace / transform: how much it covers; from_now_on (transform) is a standing mode.
    text: NotRequired[str]  # replace: the new words, as the utterance spells them.
    find: NotRequired[str]  # change: the written words to swap.
    to: NotRequired[str]  # change: what they become.
    speaker: NotRequired[str]  # rename_speaker: the label, e.g. 'Speaker 3'.
    name: NotRequired[str]  # rename_speaker: who that speaker is.
    language: NotRequired[str]  # language: an ISO 639-1 code.


class DictationEditStatus(TypedDict, total=False):
    """DictationEditStatus"""
    state: str  # ready, loading, downloading, error or off (not started yet).
    ok: NotRequired[bool]
    model: str
    error: NotRequired[Union[str, None]]
    available: NotRequired[bool]  # false on the standalone binary, which cannot run the model.
    approxMB: NotRequired[float]
    enabled: bool
    onDisk: bool
    configured: NotRequired[bool]


class DictationEditResponse(TypedDict, total=False):
    """DictationEditResponse"""
    decision: "DictationEditDecision"
    confidence: float  # The model's probability for the kind; an instruction under 0.9 is already answered as text.
    heard: NotRequired[str]  # When the answer is text: the likeliest command, if at least 5 % likely — a near-miss for the activity log (a line read as words at 0.899, change behind it). Absent otherwise. Since gateway 0.173.6.
    heardConfidence: NotRequired[float]  # How likely `heard` was. Since gateway 0.173.6.
    ms: NotRequired[float]
    model: NotRequired[Union[str, None]]
    state: str  # The engine's state: ready, loading, downloading, error or off.


class DetectRequest(TypedDict, total=False):
    """DetectRequest"""
    text: str
    model: NotRequired[str]  # A model this provider lists; 404 otherwise.
    labels: NotRequired[List[str]]  # Keep only these of the model's labels.
    budgetMs: NotRequired[float]  # Refused before running if the provider's record predicts it cannot be met.
    strict: NotRequired[bool]  # Return every span the provider finds, second-guessing none (redaction strictness 'strict'). A provider that does not filter ignores it. Since gateway 0.76.0.


class DetectedEntity(TypedDict, total=False):
    """DetectedEntity"""
    value: str
    type: str  # The model's own label.
    start: int  # Character offset into the request text.
    end: int
    score: float


class DetectResponse(TypedDict, total=False):
    """DetectResponse"""
    entities: List["DetectedEntity"]
    model: str
    ms: float
    runtime: NotRequired["AnyObject"]


class RerankRequest(TypedDict, total=False):
    """RerankRequest"""
    query: str
    documents: List[str]
    top_n: NotRequired[int]  # Return only the best this many.
    model: NotRequired[str]  # The model this provider serves; 404 otherwise.
    budgetMs: NotRequired[float]  # Refused before dialling if the gateway's record predicts it cannot be met.


class RerankResult(TypedDict, total=False):
    """RerankResult"""
    index: int  # Into the request's documents.
    relevance_score: float


class RerankResponse(TypedDict, total=False):
    """RerankResponse"""
    results: List["RerankResult"]  # Distinct indexes, best first; at most top_n.
    model: str
    ms: float


class DecideOption(TypedDict, total=False):
    """DecideOption"""
    value: str
    describe: NotRequired[str]  # What the option means — travels to the model as its criterion.


class DecideQuestion(TypedDict, total=False):
    """DecideQuestion"""
    type: Literal["choice", "score", "noul"]
    instructions: str
    options: NotRequired[List[Union[str, "DecideOption"]]]  # choice: the values to pick from; score: the rubric, in order. A noul has none.


class DecideRequest(TypedDict, total=False):
    """DecideRequest"""
    state: str  # The text judged.
    questions: Dict[str, "DecideQuestion"]  # Keyed by identifier ([A-Za-z_][A-Za-z0-9_]*).
    model: NotRequired[str]  # The model this provider serves; 404 otherwise.
    budgetMs: NotRequired[float]


class DecideAnswerOption(TypedDict, total=False):
    """DecideAnswerOption"""
    value: Any  # A string (choice, score rubric entry) or a boolean (noul).
    p: float


class DecideAnswer(TypedDict, total=False):
    """DecideAnswer"""
    value: Any  # choice: the option picked; score: a number on the rubric; noul: a boolean.
    p: float  # The probability of `value` — read it as one only when the response says `calibrated`.
    options: List["DecideAnswerOption"]  # The whole distribution.
    confidence: NotRequired[float]  # The provider's own confidence, when it reports one.


class DecideResponse(TypedDict, total=False):
    """DecideResponse"""
    answers: Dict[str, "DecideAnswer"]  # One per question asked, under the same key.
    model: str
    ms: float
    calibrated: NotRequired[bool]  # Whether `p` is a calibrated probability. false for a zero-shot NLI concentration.


class WebSearchRequest(TypedDict, total=False):
    """WebSearchRequest"""
    q: str
    limit: NotRequired[int]
    lang: NotRequired[str]  # en or en-US; honoured by SearXNG.
    site: NotRequired[str]  # A hostname — the site: operator.
    freshness: NotRequired[Literal["day", "week", "month", "year"]]  # Honoured by SearXNG (time_range); week maps to month.
    read: NotRequired[int]  # Read the top N results in this request.
    provider: NotRequired[str]  # One of the providers `GET /v1/capabilities` lists for `search`; 404 otherwise.
    budgetMs: NotRequired[float]
    fanout: NotRequired[Literal["auto", "always", "never"]]  # Ask several engines at once for this search: `auto` (when it pays — a question about today, a slow engine, a weak answer), `always`, `never`. Default: the person's setting (Auto). Since gateway 0.233.0.
    deep: NotRequired[bool]  # Research the question: asked a few ways, the top pages read in full, one link followed from an index page, a second round when the pages do not answer. `read` is ignored and `budgetMs` is the whole pass's budget (45 000 ms when absent). Since gateway 0.245.0; an older gateway ignores it.


class WebSearchResult(TypedDict, total=False):
    """WebSearchResult"""
    rank: int
    url: str
    title: str
    snippet: str
    engine: NotRequired[str]  # The engine that produced it (SearXNG: the first of `engines`; serp: the engine asked — `duckduckgo`, `startpage`, `bing`, or `api:<id>` for a search API such as `api:exa`). Since gateway 0.79.0 every result carries it; the provider id when nothing finer is known.
    via: NotRequired[str]  # The kind of door it came through: `gateway` · `searxng` · `api` (a search API) · `page` (a results page read) · `browser` (the person's own browser). A client meeting a value it does not know shows it as it is. Since gateway 0.79.0.
    engines: NotRequired[List[str]]  # Every engine that returned it — SearXNG's own, or (since gateway 0.233.0) the engines a fan-out asked.
    score: NotRequired[float]  # SearXNG's fused score.
    publishedDate: NotRequired[str]
    read: NotRequired["ReadResponse"]  # Present for the top `read` results. Never on a researched search (`deep`), whose results carry `text`.
    note: NotRequired[str]  # A researched search (`deep`, gateway 0.245.0+): the source's date and how much of it was read, in the gateway's own words — and, for a page reached by following a link, the rank of the source that linked it.
    state: NotRequired[str]  # A researched search: how much of the source was read — `full` · `parts` (a long page: the passages that match the question) · `cut` (only its beginning could be read) · `engine` (not opened: the text the search engine sent) · `snippet` (it could not be read: the search snippet) · `unread` (not opened: the search snippet). A client meeting a value it does not know shows it as it is. Since gateway 0.245.0.
    date: NotRequired[str]  # A researched search: the source's date as `YYYY-MM-DD`, when the page or its result states one. Since gateway 0.245.0.
    text: NotRequired[str]  # A researched search: what was read of the page, for a `state` of `full`, `parts`, `cut` or `engine` — untrusted page text, as plain data. Absent for `snippet` and `unread`, whose words are in `snippet`. Since gateway 0.245.0.


class WebSearchInquiry(TypedDict, total=False):
    """What a researched search (`deep`) did — counts, the queries asked and the verdict. Nothing a page wrote is in it but the figures under `agree` and `differ`."""
    queries: List[str]  # Every query that was asked, in order — the question as written first.
    rounds: NotRequired[int]  # Rounds of searching and reading.
    read: int  # Pages opened and read (`full`, `parts` or `cut`).
    hops: NotRequired[int]  # Pages reached by following one link from an index page.
    covered: NotRequired[bool]  # Whether what was read carries the question — the model's verdict when there is one, else the rule's (the share of the question's words the pages read carry).
    verdict: NotRequired[str]  # `yes`, `partly` or `no` when a model on the host judged the pages; empty when none did. The gateway's own route asks no model (0.245.x): empty.
    share: NotRequired[float]  # The share of the question's words the pages read carry. Absent when nothing came back.
    agree: NotRequired[List[Dict[str, Any]]]  # Figures the question is about that two or more sources state.
    differ: NotRequired[List[Dict[str, Any]]]  # One unit with different values across sources — offered to be checked, never settled here.
    findings: NotRequired[List[Dict[str, Any]]]  # What the inbound cleaner met in the pages, by code and count only — never the text.
    flagged: NotRequired[int]  # How many times the cleaner found text addressed to an assistant rather than a reader (the `addressed-to-assistant` finding). The text is still returned, as data.
    ms: NotRequired[float]


class WebSearchResponse(TypedDict, total=False):
    """WebSearchResponse"""
    results: List["WebSearchResult"]
    answers: NotRequired[List[str]]  # SearXNG's direct answers, when it had any.
    suggestions: NotRequired[List[str]]
    engines: NotRequired[List[str]]  # What was actually asked.
    unresponsive: NotRequired[List[str]]  # SearXNG engines that did not answer.
    redacted: NotRequired[bool]  # Layer-1 redaction removed something from the query.
    query: NotRequired[str]  # The query as sent, when `redacted`.
    provider: str
    ms: float
    trail: NotRequired["SearchTrail"]
    fanout: NotRequired[Dict[str, Any]]  # Present when several engines were asked at once (since gateway 0.233.0): why (`fresh` · `slow` · `weak` · `always`) and which. Gateways 0.236.0 and later may also have sent `learning`; it is no longer sent.
    page: NotRequired[Dict[str, Any]]  # What a results page read in a browser said beside its results (since gateway 0.243.0): bounded plain text and its related searches — never markup, never an address. Untrusted, as the results are.
    lead: NotRequired[str]  # A researched search (`deep`, gateway 0.245.0+): how many searches were run and pages read, and how the sources are to be treated — the gateway's own words, for a caller to put OUTSIDE whatever it marks as page text.
    compare: NotRequired[str]  # A researched search: one line per figure that more than one source states, and per figure that differs between sources, each with its source's rank. Absent when there is nothing to compare. Since gateway 0.245.0.
    inquiry: NotRequired["WebSearchInquiry"]  # Present on a researched search (`deep`) only. Since gateway 0.245.0.


class SearchStatus(TypedDict, total=False):
    """SearchStatus"""
    engines: List[Dict[str, Any]]
    order: List[str]  # The person's pins, first to last.
    spread: NotRequired[bool]
    fanout: Literal["auto", "always", "never"]
    resting: NotRequired[List["SearchTrailResting"]]
    searxng: NotRequired[str]  # `off` · `unknown` · `ready` · `down`.
    browser: NotRequired[Dict[str, Any]]  # Which browser, if any, reads a results page that refused a plain request. Since gateway 0.243.0.


class SearchTrail(TypedDict, total=False):
    """What the search did — each provider and engine asked, what it did, which are resting — and how it ended. Optional on every response that carries it; an older gateway sends none. Since gateway 0.79.0."""
    status: str  # How it ended: `answered` (results came back) · `nothing` (engines answered, none had anything) · `blocked` (every engine asked refused or timed out) · `resting` (nothing was asked: every engine is resting after earlier refusals) · `offline` (every engine failed at the network) · `no-engines`. A client meeting a value it does not know treats it as no results.
    asked: List["SearchTrailAsk"]  # In the order asked: the provider tried first (`searxng`, or each engine and API `serp` asked), then the other provider when the first came back empty.
    resting: List["SearchTrailResting"]  # Engines resting after refusing earlier, and until when.


class SearchTrailAsk(TypedDict, total=False):
    """SearchTrailAsk"""
    id: str  # The engine or provider asked — `searxng`, `serp`, `duckduckgo`, `startpage`, `bing`, `api:<id>`.
    outcome: str  # `answered` · `empty` (answered, found nothing) · `refused` (a refusing status, a timeout or no answer at all) · `cancelled` (a fan-out had its answer first; since gateway 0.233.0).
    reason: NotRequired[str]  # Why it refused: `rate-limit` · `quota` · `key` · `challenge` (a bot check) · `js-only` · `blocked` · `timeout` · `network` · `server` · `paced` (held back at its own cap). Since gateway 0.233.0.
    via: NotRequired[str]  # `browser` when the results page was read in a browser.
    ms: NotRequired[float]
    found: NotRequired[int]  # How many results it returned.
    status: NotRequired[int]  # The HTTP status of a refusal (429, 403, …), when there was one.
    timedOut: NotRequired[bool]  # It did not answer within its share of the budget.
    network: NotRequired[bool]  # It failed at the network — no status at all.


class SearchTrailResting(TypedDict, total=False):
    """SearchTrailResting"""
    id: str  # The resting engine.
    until: int  # When it may be asked again, ms since epoch.


class OcrReaders(TypedDict, total=False):
    """OcrReaders"""
    readers: List[Dict[str, Any]]
    default: NotRequired[Union[str, None]]  # What `auto` means now.
    maxPages: int  # The most pages one call reads.


class OcrRequest(TypedDict, total=False):
    """OcrRequest"""
    name: NotRequired[str]  # The file name; the bytes decide what it is.
    data: str  # The PDF or image, base64. At most 64 MB decoded.
    pages: NotRequired[List[int]]  # Which pages, 1-based. Absent: the first ones.
    reader: NotRequired[str]  # `auto` (the default), `system`, or a reader's `id`.
    cloud: NotRequired[bool]  # `true` allows a reader outside this machine and network to be sent the page.


class OcrPage(TypedDict, total=False):
    """OcrPage"""
    page: int
    text: str  # Markdown, each table where it stood.
    tables: NotRequired[List[Dict[str, Any]]]  # The page's tables as data: `rows` and `cols` (how many), `head` (how many rows are the heading) and `cells`, each `{ r, c, rs?, cs?, text }`.
    error: NotRequired[str]  # Why this page has no text.


class OcrResponse(TypedDict, total=False):
    """OcrResponse"""
    hash: str  # SHA-256 of the bytes.
    reader: str  # Who read.
    where: Literal["device", "trusted", "any"]  # Where it runs.
    of: int  # How many pages the document has.
    pages: List["OcrPage"]
    ms: float


class ExtractRequest(TypedDict, total=False):
    """Either `name` + `data` (open a document) or `hash` + `page` (read one page of an open document)."""
    name: NotRequired[str]  # The file name — its extension helps tell office formats apart.
    type: NotRequired[str]  # The client's guess at the type (e.g. `pdf`, `docx`); the bytes decide.
    data: NotRequired[str]  # The whole file, base64. At most 64 MB decoded.
    hash: NotRequired[str]  # The `hash` an open call returned.
    page: NotRequired[int]  # The page to read, 1-based.
    budgetMs: NotRequired[float]  # Refused before parsing if the worker's record predicts it cannot be met.


class ExtractResponse(TypedDict, total=False):
    """ExtractResponse"""
    hash: str  # SHA-256 of the bytes — the document's identity for page calls.
    type: str  # What the bytes are: pdf, docx, xlsx, pptx, odt, ods, odp, md, txt, csv, html.
    pages: int
    title: NotRequired[str]  # The document's own title, when it declares one; else empty.
    scanned: NotRequired[bool]  # A PDF with no text layer: its pages are empty and need OCR: `/v1/ocr` reads them.
    page: NotRequired[int]  # Present on a page call.
    text: NotRequired[str]  # The page's text, on a page call. May be empty. With `markdown`, headings are Markdown (`## Section`).
    markdown: NotRequired[bool]  # The pages' headings are written as Markdown (`##`, `###` …) — a PDF's headings found by size, by its own outline and by numbered titles; its running headers and footers are left out of the text. Absent: plain text.
    labels: NotRequired[List[Union[str, None]]]  # Per page, the page number printed on it (`'17'`, `'iv'`), read from its running header or footer; `null` where none is printed. Index 0 is page 1.
    outline: NotRequired[List["ExtractOutlineEntry"]]  # The document's own outline (a PDF's bookmarks), two levels deep.
    provider: str  # `chatpanel-extract`.
    ms: float


class ExtractOutlineEntry(TypedDict, total=False):
    """ExtractOutlineEntry"""
    title: str
    page: int  # The page it points at (1-based); 0 when it points nowhere.
    level: int  # 1 for a top-level entry, 2 under it.


class ExtractContextRequest(TypedDict, total=False):
    """ExtractContextRequest"""
    question: str  # The question the documents are read for — its content words pick the pages of a long document.
    documents: List[Dict[str, Any]]  # Each document as its bytes (`name` + `data`, optionally `type`) or as the `hash` `/v1/extract` returned for one already open (optionally `name`, the title the block shows).
    window: NotRequired[int]  # The answering model's window in tokens — sizes the share the documents may take. Absent: a small window's share.
    budgetChars: NotRequired[int]  # The share outright, in characters; overrides `window`.


class ExtractContextResponse(TypedDict, total=False):
    """ExtractContextResponse"""
    attachment: Dict[str, Any]  # The block to put BEFORE the question; null when nothing could be read.
    read: List[Dict[str, Any]]
    skipped: List[Dict[str, Any]]
    how: Literal["whole", "pages", "none"]
    budgetChars: int
    provider: str  # `chatpanel-extract`.
    ms: float


class EmbedRequest(TypedDict, total=False):
    """EmbedRequest"""
    input: Union[str, List[str]]  # A string, or 1–256 strings.
    model: NotRequired[str]  # The model `GET /v1/capabilities` lists for `embed`; 404 otherwise.
    kind: NotRequired[Literal["query", "passage"]]  # What the texts are — a model with instruction prefixes (E5) prefixes each accordingly.
    budgetMs: NotRequired[float]


class EmbedResponse(TypedDict, total=False):
    """EmbedResponse"""
    object: Literal["list"]
    data: List[Dict[str, Any]]
    model: str
    usage: NotRequired[Dict[str, Any]]
    ms: float


class KbAccess(TypedDict, total=False):
    """KbAccess"""
    agents: Union[Literal["all"], List[str]]  # `all`, or the agent names (lower-case) that may use the base — the owner always may.


class KbAccessRequest(TypedDict, total=False):
    """KbAccessRequest"""
    agents: Union[Literal["all"], List[str]]  # `all`, or the agent names to grant.


class KbAccessResponse(TypedDict, total=False):
    """KbAccessResponse"""
    access: "KbAccess"


class KbInstructions(TypedDict, total=False):
    """A base's own instructions for the model that answers from it, set by its administrator."""
    text: str
    personal: Literal["allow", "off"]  # `off`: a person's own instructions are not sent with this base.
    at: NotRequired[int]  # When they were last set (ms since the epoch).


class KbSight(TypedDict, total=False):
    """KbSight"""
    model: str  # `auto`, `off`, or the id of a model that can look at a page.
    cloud: NotRequired[bool]  # Allow a model that runs outside this machine and network: the page is sent to it as it is.


class KbSightResponse(TypedDict, total=False):
    """KbSightResponse"""
    sight: "KbSight"
    by: str  # The model that would be asked now; '' when none can.
    waiting: int  # Pages still to be shown to it.


class KbStructureRequest(TypedDict, total=False):
    """KbStructureRequest"""
    model: str  # Model id used to map document structure (e.g. claude/haiku).
    docs: NotRequired[List[str]]  # Optional subset of document ids to map; defaults to all documents in the base.
    force: NotRequired[bool]  # Rebuild even when stored anchors match the current document hash and structure version.


class KbStructureResponse(TypedDict, total=False):
    """KbStructureResponse"""
    anchors: Dict[str, Any]  # Persisted document structure objects keyed by document id.


class KbStructureBuildResponse(TypedDict, total=False):
    """KbStructureBuildResponse"""
    built: int
    skipped: int
    errors: List[Dict[str, Any]]
    anchors: Dict[str, Any]


class KbInstructionsRequest(TypedDict, total=False):
    """KbInstructionsRequest"""
    text: NotRequired[str]  # '' clears them.
    personal: NotRequired[Literal["allow", "off"]]


class KbInstructionsResponse(TypedDict, total=False):
    """KbInstructionsResponse"""
    instructions: "KbInstructions"
    canInstruct: NotRequired[bool]  # May this caller set them — the gateway's token, not a team copy. A client draws one box for a person's own base, the administrator's read-only beside the person's own otherwise.


class KbOkResponse(TypedDict, total=False):
    """KbOkResponse"""
    ok: bool


class KbList(TypedDict, total=False):
    """KbList"""
    cards: NotRequired[List["KbCard"]]  # With `view=card` (gateway 0.147.0).
    remote: NotRequired[List[Dict[str, Any]]]  # With `view=card`, for the owner: each configured gateway's bases, or why it did not answer.
    kbs: NotRequired[List[Dict[str, Any]]]


KbPreferGroup = Union[str, List[str], Dict[str, Any]]
"""A step in the order of authority: a tag, several tags of equal standing, or `{ tags, always }`."""

class KbPolicy(TypedDict, total=False):
    """What a base is read from. `tags`/`docs`: only these. `notTags`/`notDocs`: never these, whatever else allows them. A request's own filters narrow it further; `filters.policy: off` looks past it."""
    tags: NotRequired[List[str]]
    notTags: NotRequired[List[str]]
    docs: NotRequired[List[str]]
    notDocs: NotRequired[List[str]]
    prefer: NotRequired[List["KbPreferGroup"]]  # The order of authority, the first step the most authoritative.


class KbCatalog(TypedDict, total=False):
    """The facts a base is read for. A key not named here is dropped. An empty object clears the catalog."""
    id: NotRequired[str]
    version: NotRequired[str]
    title: NotRequired[str]
    guide: NotRequired[str]  # How to read these documents, told to the model with every field.
    groups: NotRequired[List["KbCatalogGroup"]]
    fields: NotRequired[List["KbCatalogField"]]


class KbCatalogGroup(TypedDict, total=False):
    """KbCatalogGroup"""
    id: str
    title: NotRequired[str]
    role: NotRequired[str]  # Who reads these fields.
    roleTitle: NotRequired[str]
    guide: NotRequired[str]  # How to read this group's fields.


class KbCatalogField(TypedDict, total=False):
    """KbCatalogField"""
    id: str  # Its own within the group; where groups share it, an extraction calls it `group/id`.
    title: NotRequired[str]
    meaning: NotRequired[str]
    group: NotRequired[str]
    type: NotRequired[Literal["string", "number", "integer", "boolean", "enum", "date"]]
    unit: NotRequired[str]
    values: NotRequired[List[Union[str, "KbCatalogChoice"]]]  # The choices of an `enum`: words, or `{ value, meaning }`.
    means: NotRequired[Dict[str, str]]  # As returned: what each choice stands for.
    many: NotRequired[bool]
    min: NotRequired[float]
    max: NotRequired[float]
    core: NotRequired[bool]  # One of the few to read first.
    terms: NotRequired[List[str]]  # The words documents use for it: searched.
    avoid: NotRequired[List[str]]  # What it is mistaken for: told to the model, never searched.
    headings: NotRequired[List[str]]  # The headings documents usually set it out under: told to whoever chooses among titles.
    guide: NotRequired[str]
    sameAs: NotRequired[str]  # The id of the field it repeats.


class KbCatalogChoice(TypedDict, total=False):
    """KbCatalogChoice"""
    value: str
    meaning: NotRequired[str]


class KbCatalogResponse(TypedDict, total=False):
    """KbCatalogResponse"""
    catalog: Union["KbCatalog", None]


class KbCatalogSummary(TypedDict, total=False):
    """The catalog a base keeps, counted."""
    id: NotRequired[str]
    version: NotRequired[str]
    title: str
    groups: int
    fields: int
    core: int


class KbPolicyResponse(TypedDict, total=False):
    """KbPolicyResponse"""
    policy: Union["KbPolicy", None]


class KbMark(TypedDict, total=False):
    """The documents it is for - `docs`, `urls`, `withTag` - and what is known of them. `null` clears a key."""
    docs: NotRequired[List[str]]
    urls: NotRequired[List[str]]  # Every version of what is published there.
    withTag: NotRequired[str]
    tags: NotRequired[Union[List[str], None]]
    addTags: NotRequired[List[str]]
    removeTags: NotRequired[List[str]]
    validFrom: NotRequired[Union[str, None]]
    validTo: NotRequired[Union[str, None]]
    basis: NotRequired[Union[str, None]]  # What the dates rest on.
    proposed: NotRequired[Union[bool, None]]  # Published, not adopted: it holds on no day.
    excluded: NotRequired[Union[bool, None]]  # Kept, and never read.
    official: NotRequired[Union[str, None]]  # Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused.
    why: NotRequired[Union[str, None]]  # Why it is excluded.
    guides: NotRequired[Union[List["KbGuideMark"], None]]  # Pages that say where the rest is, beyond those found; or one found that is none (`off`). Replaces what was said before.


class KbMarksRequest(TypedDict, total=False):
    """KbMarksRequest"""
    marks: List["KbMark"]


class KbMarksResponse(TypedDict, total=False):
    """KbMarksResponse"""
    changed: List[str]  # Document ids.
    missing: List[str]  # Ids and addresses that name no document here.
    kb: NotRequired["KbStatus"]


KbStanding = TypedDict("KbStanding", {
    "state": Literal["in_force", "replaced", "ended", "not_yet", "proposed", "excluded"],  # Only `in_force` is read by a search that asks for nothing else.
    "from": NotRequired[str],
    "to": NotRequired[str],  # The first day it no longer holds.
    "dated": bool,  # False: nobody stated its first day. It is read, and it is not proof.
    "basis": NotRequired[str],
    "by": NotRequired[str],  # The document that replaced it.
    "why": NotRequired[str],
}, total=False)
"""Whether a document holds today, since when, and what that rests on."""


class KbFilters(TypedDict, total=False):
    """Structure filters (gateway 0.147.0): only passages on pages [from, to], with a printed page label, in a section whose path contains a string, of one form, in documents of these types."""
    pages: NotRequired[List[int]]
    label: NotRequired[str]
    section: NotRequired[str]
    form: NotRequired[Literal["prose", "list", "table"]]
    types: NotRequired[List[str]]
    docs: NotRequired[List[str]]
    notDocs: NotRequired[List[str]]  # Never these (gateway 0.207.0+).
    tags: NotRequired[List[str]]  # Only documents with one of these tags (gateway 0.207.0+).
    notTags: NotRequired[List[str]]  # Never documents with one of these tags (gateway 0.207.0+).
    policy: NotRequired[Literal["on", "off"]]  # `off`: look past the base's saved policy (gateway 0.207.0+).
    asOf: NotRequired[str]  # Read each document's version that held on this day (gateway 0.203.0+); without it, the one that holds now.
    versions: NotRequired[Literal["current", "all"]]  # `all`: every version, the past ones marked `past` (gateway 0.203.0+).


class KbCard(TypedDict, total=False):
    """KbCard"""
    id: str
    name: str
    kind: Literal["local", "team", "remote"]  # `team`: copied from a bucket by revision; `remote`: held on another gateway.
    gateway: NotRequired[str]  # The gateway that holds a remote base.
    docs: NotRequired[int]
    pages: NotRequired[int]
    chunks: NotRequired[int]
    vectors: NotRequired[int]
    entities: NotRequired[int]
    notes: NotRequired[int]
    coverage: NotRequired[int]  # Percent of passages meaning search reaches.
    types: NotRequired[List[Dict[str, Any]]]
    records: NotRequired["KbRecordCounts"]
    strip: NotRequired[List[Dict[str, Any]]]
    health: NotRequired[List[Dict[str, Any]]]
    pill: NotRequired[Dict[str, Any]]
    updatedAt: NotRequired[int]
    syncedAt: NotRequired[int]
    team: NotRequired[Dict[str, Any]]
    reveal: NotRequired[bool]  # Whether this computer has a file to show.


class KbWholeGraph(TypedDict, total=False):
    """KbWholeGraph"""
    nodes: List[Dict[str, Any]]
    edges: List[Dict[str, Any]]
    communities: List[Dict[str, Any]]
    total: NotRequired[Dict[str, Any]]
    items: NotRequired[List[Dict[str, Any]]]  # The Library only: every thing it holds, each beside the names it says.


class KbPageStrip(TypedDict, total=False):
    """KbPageStrip"""
    doc: str
    title: NotRequired[str]
    pages: List[Dict[str, Any]]


class KbRevealRequest(TypedDict, total=False):
    """A document id, the index of a kept folder, or nothing (the base's folder)."""
    doc: NotRequired[str]
    source: NotRequired[int]


class KbRevealResponse(TypedDict, total=False):
    """KbRevealResponse"""
    ok: bool
    revealed: Literal["file", "folder", "index"]


class ContextRequest(TypedDict, total=False):
    """ContextRequest"""
    query: str
    sources: NotRequired[List[str]]
    filters: NotRequired["KbFilters"]
    max_tokens: NotRequired[int]
    limit: NotRequired[int]
    deadline_ms: NotRequired[int]
    rerank: NotRequired[bool]
    verify: NotRequired[Literal["off", "fast", "strict", "formal"]]  # When set to fast/strict/formal, attaches a cryptographic Evidence Manifest and provider completeness certificate.


class ContextChunk(TypedDict, total=False):
    """ContextChunk"""
    id: str
    source: Dict[str, Any]
    title: NotRequired[str]
    content: str
    rawScore: NotRequired[float]  # The provider's own score (not comparable across providers).
    score: float  # 0–1 within this answer, after fusion.
    tokens: int
    at: NotRequired[int]
    meta: NotRequired[Dict[str, Any]]  # For a passage: kb, kbName, doc, page, label, section, form, cite, lanes.


class ContextResponse(TypedDict, total=False):
    """ContextResponse"""
    query: NotRequired[str]
    chunks: List["ContextChunk"]
    tokens: int
    dropped: NotRequired[List[str]]  # Ranked passages that did not fit max_tokens.
    providers: Dict[str, Dict[str, Any]]
    reranked: NotRequired[bool]
    ms: NotRequired[float]
    certificate: NotRequired["VerificationCertificate"]


class CloudProfileList(TypedDict, total=False):
    """CloudProfileList"""
    profiles: List[Dict[str, Any]]


class ContextProviderList(TypedDict, total=False):
    """ContextProviderList"""
    providers: List[Dict[str, Any]]


class ContextProviderEdit(TypedDict, total=False):
    """One configured provider. bedrock: region, knowledgeBaseId, accessKeyId, secretAccessKey, sessionToken? · gateway: url (https), token, trusted? · bucket: provider (oci|r2|aws|minio|b2|custom), endpoint?, namespace? (OCI), accountId? (R2), region, bucket, prefix, addressing (path|virtual), role (replica|builder), kbId, pollMinutes, credentials { accessKeyId, secretAccessKey } or { profile, from: aws|oci } (a profile on the gateway's computer — GET /v1/context/profiles; an OCI config profile signs OCI's own API and finds the namespace itself). A Bedrock source may also name credentials { profile }."""
    id: str
    kind: NotRequired[Literal["bedrock", "gateway", "bucket"]]
    name: NotRequired[str]
    enabled: NotRequired[bool]
    remove: NotRequired[bool]


class Destination(TypedDict, total=False):
    """Where the gateway can send a turn — an API provider or a local CLI agent. The key is never returned."""
    id: str  # Its name ("Example AI", "claude").
    type: Literal["api", "agent"]
    models: List[str]
    baseUrl: NotRequired[str]  # api: the provider's base URL.
    protocol: NotRequired[Literal["openai", "anthropic"]]  # api: the API shape it speaks.
    hasKey: NotRequired[bool]  # api: a key is saved.
    agent: NotRequired[str]  # agent: the bridge agent that runs it.
    service: NotRequired[str]  # Set when an engine the Runtime started serves it.
    fromEndpoint: NotRequired[bool]  # Made from a panel endpoint; deleting that endpoint removes it.
    endpointId: NotRequired[str]


class DestinationInput(TypedDict, total=False):
    """DestinationInput"""
    id: str  # Letters, numbers, spaces and . _ : @ + ( ) - ; no slashes.
    type: NotRequired[Literal["api", "agent"]]
    models: NotRequired[Union[List[str], str]]
    baseUrl: NotRequired[str]  # api: required, http(s).
    protocol: NotRequired[Literal["openai", "anthropic"]]
    apiKey: NotRequired[str]  # api: write-only. Leave out to keep the saved one (same address only).
    agent: NotRequired[str]


class DestinationList(TypedDict, total=False):
    """DestinationList"""
    destinations: List["Destination"]


class DestinationSaved(TypedDict, total=False):
    """DestinationSaved"""
    destination: "Destination"
    keyDropped: bool  # The saved key was not kept because the address changed — ask for it again.


class KbCreateRequest(TypedDict, total=False):
    """KbCreateRequest"""
    id: NotRequired[str]  # Chosen by the caller; made up when absent.
    name: NotRequired[str]
    embed: NotRequired[Literal["auto", "off"]]  # `off`: words and graph only, no vectors.


class KbDocumentPictures(TypedDict, total=False):
    """The pages that carry a picture, known from a PDF's first reading, and what became of them (`knowledge.pictures`)."""
    found: int
    described: int
    nothing: int  # Looked at, and nothing to say: a logo, a border.
    failed: int
    waiting: int
    dropped: int  # Statements left out because a figure in them is not on the page.
    unread: NotRequired[str]  # The pages that ARE a picture and whose writing nobody has read: `3787-4007, 84`.


class KbDocument(TypedDict, total=False):
    """KbDocument"""
    id: str
    title: str
    pages: int
    unread: NotRequired[int]  # Pages past the reader's limit: in the file, not in the index (gateway 0.199.0+).
    only: NotRequired[str]  # The pages that were read, when only some were asked for.
    tables: NotRequired["KbDocumentTables"]
    guides: NotRequired[List["KbGuide"]]
    doubts: NotRequired[List[int]]  # Pages of a PDF with a table the reader is not sure of. A model on this machine that sees is shown them when one can answer, in the background, and the document is read again with both readings: a table is laid out as the model saw it only where every figure is printed on the page. Who that model is: knowledge.setSight.
    offPicture: NotRequired[List[int]]  # Pages whose words were read off a picture: a scan, or a page whose text layer is not words.
    seenPages: NotRequired[List[Dict[str, Any]]]  # Of them, those written out by the model the base names.
    pictures: NotRequired["KbDocumentPictures"]
    chunks: int  # Passages.
    type: NotRequired[str]
    source: NotRequired[Dict[str, Any]]
    addedAt: NotRequired[int]
    work: NotRequired[str]  # What it is a version of.
    checkedAt: NotRequired[int]  # When the same content was last added again.
    validFrom: NotRequired[str]
    validTo: NotRequired[str]  # The first day it no longer holds.
    tags: NotRequired[List[str]]  # The caller's own words for what it is — what `filters.tags`, a policy and `prefer` go by (gateway 0.207.0+).
    proposed: NotRequired[bool]  # Published, not adopted: it holds on no day (gateway 0.207.0+).
    basis: NotRequired[str]  # What its dates rest on (gateway 0.207.0+).
    official: NotRequired[str]  # Where it is published.
    excluded: NotRequired[bool]
    standing: NotRequired["KbStanding"]
    past: NotRequired[bool]  # Another version holds now, or it has ended: kept, and left out of a search that does not ask for it.


class KbStatus(TypedDict, total=False):
    """KbStatus"""
    id: str
    name: str
    v: NotRequired[int]
    createdAt: NotRequired[int]
    updatedAt: NotRequired[int]
    docs: int
    chunks: int
    notes: int
    proposed: NotRequired[int]  # Notes awaiting acceptance.
    readBefore: NotRequired[int]  # Documents an older reader read: a sync with `rebuild` reads them again.
    vectors: int
    model: NotRequired[str]  # The embedding model the vectors came from.
    dims: NotRequired[int]
    embed: NotRequired[Literal["auto", "off"]]
    entities: int
    edges: int
    reach: NotRequired[str]  # The tightest provenance of its documents (`internal`, `web`, or empty).
    access: NotRequired["KbAccess"]
    instructions: NotRequired["KbInstructions"]
    policy: NotRequired["KbPolicy"]
    catalog: NotRequired["KbCatalogSummary"]
    canInstruct: NotRequired[bool]  # May this caller set the base's instructions (GET /v1/kb/{id} only).
    documents: List["KbDocument"]
    records: NotRequired["KbRecordCounts"]
    bytes: NotRequired[int]  # On disk.
    dir: NotRequired[str]  # The folder on disk — to a caller with the token only.


class KbStatusResponse(TypedDict, total=False):
    """KbStatusResponse"""
    kb: "KbStatus"
    existed: NotRequired[bool]
    ok: NotRequired[bool]


class KbDocuments(TypedDict, total=False):
    """KbDocuments"""
    documents: List["KbDocument"]


class KbAddRequest(TypedDict, total=False):
    """One source: `name` + `data`, or `path`, or `files`, or `url`, or `text`."""
    name: NotRequired[str]  # The file name (with `data`); the title for `text` when none is given.
    type: NotRequired[str]  # A type hint (`pdf`, `docx`); the bytes decide.
    data: NotRequired[str]  # The whole file, base64, at most 64 MB decoded.
    path: NotRequired[str]  # A file or folder on this machine (token-gated).
    files: NotRequired[List["KbAddFile"]]  # Many files on this machine in one call (token-gated, gateway 0.200.0+): the base is indexed and written once for all of them. One that cannot be read, or that says the same as a document already there, is in `skipped` with why.
    embed: NotRequired[bool]  # With `files`: `false` answers once the words are indexed; vectors are made in the background (gateway 0.201.0+).
    recursive: NotRequired[bool]  # With a folder: walk subfolders.
    include: NotRequired[List[str]]  # With a folder: only these extensions (`*.pdf`, `.md`).
    url: NotRequired[str]  # A public http(s) page, read as Markdown; a link to a video, as its transcript.
    text: NotRequired[str]  # Plain text or Markdown, up to 4 M characters.
    sourceUrl: NotRequired[str]  # With `text`: the http(s) address it was read from (gateway 0.184.0+). The document opens there, and a transcript read from a video link is kept as that video, cited at its moments.
    waitMs: NotRequired[int]  # With a recording: how long the answer may be held before it is 202 (gateway 0.184.0+). Default 5000.
    title: NotRequired[str]
    reach: NotRequired[str]  # Provenance to record on the document (`internal` narrows a turn that uses it).


class KbAddFile(TypedDict, total=False):
    """KbAddFile"""
    path: str
    title: NotRequired[str]
    url: NotRequired[str]  # The http(s) address it came from, kept with the document. Added again from the same address, unchanged content adds nothing and changed content is the next version of it (gateway 0.203.0+).
    pages: NotRequired[str]  # Read only these pages of it — `1-386`, `2, 10-14`; they keep their numbers. For a file that reprints another document, or one no longer in force (gateway 0.205.0+).
    work: NotRequired[str]  # What it is a version of, when its address does not say: editions published at addresses of their own.
    validFrom: NotRequired[str]  # The day it took effect. Without one, the day it was first added stands in.
    validTo: NotRequired[str]  # The first day it no longer holds.
    tags: NotRequired[List[str]]  # The caller's own words for what it is — what `filters.tags`, a policy and `prefer` go by (gateway 0.207.0+).
    proposed: NotRequired[bool]  # Published, not adopted: it holds on no day (gateway 0.207.0+).
    basis: NotRequired[str]  # What its dates rest on (gateway 0.207.0+).


class KbAddRunning(TypedDict, total=False):
    """KbAddRunning"""
    running: bool
    message: str  # How far it is, as a sentence to pass on.
    progress: NotRequired["VideoProgress"]
    added: List["AnyObject"]  # Empty: nothing has been added yet.
    skipped: NotRequired[List["AnyObject"]]


class VideoProgress(TypedDict, total=False):
    """VideoProgress"""
    stage: NotRequired[Literal["waiting", "fetching", "loading", "transcribing"]]
    seconds: NotRequired[float]  # Seconds of the recording heard so far.
    of: NotRequired[float]  # Its length in seconds, once known.
    left: NotRequired[float]  # About how many seconds of work are left.


class VideoTranscriptRequest(TypedDict, total=False):
    """One of `url` or `path`."""
    url: NotRequired[str]  # An http(s) link: a YouTube video, a media file, or a page that plays one.
    path: NotRequired[str]  # The full path of a video or audio file on this machine (the owner's own client, on this machine).
    media: NotRequired[List[str]]  # With `url`: addresses the person's own tab saw the page's player load, tried before the page.
    title: NotRequired[str]  # With `url`: what the page calls it.
    waitMs: NotRequired[int]  # How long the answer may be held before it is 202.


class VideoTranscriptResponse(TypedDict, total=False):
    """VideoTranscriptResponse"""
    transcript: "VideoTranscript"


class VideoTranscript(TypedDict, total=False):
    """VideoTranscript"""
    title: str
    url: NotRequired[str]
    path: NotRequired[str]
    language: NotRequired[str]
    source: NotRequired[str]  # `captions`, or `speech`: a speech model's words, where a name may be misspelt.
    heard: NotRequired[bool]  # Transcribed from its sound.
    durationSec: NotRequired[int]
    text: str  # Markdown: what it is, then `## Transcript` with a `[m:ss]` moment on each paragraph.
    chars: NotRequired[int]


class VideoTranscriptRunning(TypedDict, total=False):
    """VideoTranscriptRunning"""
    running: bool
    message: str  # How far it is, as a sentence to pass on.
    progress: NotRequired["VideoProgress"]


class KbAddResponse(TypedDict, total=False):
    """KbAddResponse"""
    added: List[Dict[str, Any]]
    unchanged: NotRequired[List[Dict[str, Any]]]  # With `files`: those whose document is already here as it is (gateway 0.203.0+). `back`: an earlier version published again.
    skipped: List[Dict[str, Any]]
    embedded: NotRequired[int]  # Passages given a vector in this call.
    kb: "KbStatus"
    ms: NotRequired[float]


class KbRecordCounts(TypedDict, total=False):
    """The Library only, and only to a caller who may read `/v1/history`: how many of the person's records it answers from. A kind with none is absent."""
    meeting: NotRequired[int]
    note: NotRequired[int]
    chat: NotRequired[int]


class KbItems(TypedDict, total=False):
    """KbItems"""
    total: int  # How many match, over every page.
    items: List[Dict[str, Any]]


class KbTable(TypedDict, total=False):
    """A table as its cells, whatever it was read from: enough to draw it again. A merged cell is one cell with `rs` or `cs`. A raised mark is written in place, `80[^1]`, and its note is in `notes`."""
    id: NotRequired[str]  # `p2862.1`: its page, and its place there.
    page: NotRequired[int]
    caption: NotRequired[str]
    rows: int
    cols: int
    head: int  # How many of its first rows are headings.
    cells: List["KbTableCell"]
    notes: NotRequired[List["KbTableNote"]]
    how: str  # What its cells were known by: `ruled` drawn lines, `across` lines drawn only under its rows, `spaced` or `spacing` words lined up with white between them, `markup` the file's own, `seen` its layout from a model on this machine that was shown the page, every figure of it found in the page's own print. More may come.
    sure: bool  # The reading was checked and held.
    why: NotRequired[List[str]]  # What did not hold, when it is not sure.
    box: NotRequired[List[float]]  # Where it stands on the page: left, bottom, right, top, in the page's points (a PDF).
    of: NotRequired[List[float]]  # The size of that page.
    part: NotRequired[List[int]]  # `[2, 3]`: the second of three pages it goes over.
    first: NotRequired[str]  # The id of its first part.


KbTableCell = TypedDict("KbTableCell", {
    "r": int,
    "c": int,
    "rs": NotRequired[int],  # Rows it covers, when more than one.
    "cs": NotRequired[int],  # Columns it covers, when more than one.
    "text": str,
    "in": NotRequired[float],  # How far a label is set in: what is under what.
    "box": NotRequired[List[float]],
}, total=False)
"""KbTableCell"""


class KbTableNote(TypedDict, total=False):
    """KbTableNote"""
    mark: NotRequired[str]
    text: str
    on: NotRequired[str]  # In a citation: what the mark stands on - the `value`, its `row`, its `column` or the `caption`.
    states: NotRequired[bool]  # In a citation: the value is stated by this note, not by a cell.
    page: NotRequired[int]
    box: NotRequired[List[float]]


class KbCellCite(TypedDict, total=False):
    """How a value was read out of a table: its row, its column, its notes and its place - said by code from the table's cells, never by the model."""
    id: NotRequired[str]
    caption: str
    how: str  # As on the table (KbTable).
    sure: bool
    why: NotRequired[List[str]]
    page: NotRequired[int]
    box: NotRequired[List[float]]
    of: NotRequired[List[float]]
    part: NotRequired[List[int]]
    cell: NotRequired["KbTableCell"]
    row: List[str]  # The headings of its row, from the outermost in.
    column: List[str]
    notes: List["KbTableNote"]
    on: NotRequired[List[Dict[str, Any]]]  # When a note states the value: the cells that carry the note.


KbNeed = TypedDict("KbNeed", {
    "ref": str,  # As a person would say it: `Ordinance 127376`.
    "kind": str,
    "number": str,
    "key": str,
    "document": NotRequired[bool],  # A document of its own, not a section.
    "from": str,  # The passage that sends there.
    "why": str,  # Its words.
    "fields": NotRequired[List[str]],  # In `report.needs`: the fields that rest on it.
}, total=False)
"""What an answer rests on and the base does not hold. Fetch it, add it to the base, and ask for `fields` again."""


class KbGuide(TypedDict, total=False):
    """Pages of a document that say where the rest is."""
    kind: Literal["contents", "references"]
    title: str
    pages: str  # `161-181`.
    entries: int
    points: int  # How many of its entries are in the document.
    by: Literal["found", "person"]
    off: NotRequired[bool]  # Found, and left out by a person.
    sample: NotRequired[List[str]]


class KbGuideMark(TypedDict, total=False):
    """KbGuideMark"""
    pages: str  # `161-181`.
    kind: NotRequired[Literal["contents", "references"]]
    off: NotRequired[bool]


class KbDocumentTables(TypedDict, total=False):
    """KbDocumentTables"""
    read: int
    doubted: int
    how: Dict[str, int]  # How many were known by each means (`how` of a KbTable).
    see: NotRequired[List[Dict[str, Any]]]  # The first doubted ones: `{ page, caption, why }`.


class KbPassage(TypedDict, total=False):
    """KbPassage"""
    id: str  # `<doc>#<n>`, or `note:<id>`.
    doc: NotRequired[str]
    title: NotRequired[str]
    kind: NotRequired[Literal["text", "note"]]
    page: NotRequired[int]
    pageEnd: NotRequired[int]  # Past `page` when one sentence crosses a page break — the passage is the sentence whole.
    label: NotRequired[str]  # The page number printed on `page` (`'iv'`, `'17'`) — what a reader of the document calls it. Absent when none is printed.
    labelEnd: NotRequired[str]  # The printed number of `pageEnd`, when the passage crosses a page break.
    section: NotRequired[str]  # The heading path, ` › `-joined.
    form: NotRequired[Literal["prose", "list", "table"]]  # What the passage is: running prose, mostly list items, or a table (a passage of its own, Markdown rows, cut only between rows with the header row repeated). Absent on a note.
    text: str
    table: NotRequired["KbTable"]
    chars: NotRequired[int]
    score: NotRequired[float]  # The fused rank score (RRF) — only its order means anything.
    scores: NotRequired[Dict[str, float]]  # Each lane's own score (`text`, `vector`, `rerank`), comparable within one query.
    rerank: NotRequired[float]
    lanes: NotRequired[List[Literal["text", "vector", "graph", "notes", "rerank"]]]
    via: NotRequired[List[str]]  # For a graph hit: the node(s) it was reached through.
    cite: NotRequired[str]  # As the model is told to write it: `[report.pdf p.12]`.
    tags: NotRequired[List[str]]  # Its document's.
    struck: NotRequired[Literal["all", "start"]]  # Words a law removes, printed `((like this))`, followed across the passages they were cut into: `all` — nothing in this one is in force (a search puts it after what is, an extraction does not read it); `start` — it begins inside a removal that ends within it. Absent otherwise.
    type: NotRequired[str]  # What it is from: a document's type, or `meeting`, `note`, `chat` in the Library.
    origin: NotRequired[str]  # Of one of the person's records, as a model is told it: `meeting, 2026-11-03`.
    date: NotRequired[int]  # Of one of the person's records.
    status: NotRequired[Literal["proposed", "accepted"]]  # A note's.
    same: NotRequired[int]  # How many more passages of the same section say these very words (a caption on every sheet); only the first is returned.
    cites: NotRequired[List[str]]  # A note's passage ids.


class KbSearchRequest(TypedDict, total=False):
    """KbSearchRequest"""
    query: str
    limit: NotRequired[int]
    hops: NotRequired[int]  # Graph expansion of the best hits; 0 = off.
    docs: NotRequired[List[str]]  # Only these documents.
    queries: NotRequired[List[str]]  # The caller's own phrasings, searched too (a gateway before 0.259.0 reads the first 6).
    about: NotRequired[List[str]]  # Only passages that name one of these - a model, a plan, a part number - by itself, in a range (`C-4 through C-9`) or as its family.
    rerank: NotRequired[bool]  # `false`: skip the reranker.
    tables: NotRequired[bool]  # Give each table passage its `table`, cell by cell, to draw it. `GET …/passages/{pid}` always has it.
    count: NotRequired[List[str]]  # Words to count in every passage, not only the best. One with a capital or a figure is matched as written, any other in either case.
    budgetMs: NotRequired[float]
    filters: NotRequired["KbFilters"]
    prefer: NotRequired[List["KbPreferGroup"]]  # The order of authority, over the base's own: each step down costs a passage a few places.
    exclude: NotRequired[List[str]]  # Record ids never to answer with (`chat:…`) — the conversation that is asking.


class KbSearchResponse(TypedDict, total=False):
    """KbSearchResponse"""
    results: List["KbPassage"]
    instructions: NotRequired["KbInstructions"]
    lanes: Dict[str, Any]  # How many candidates each lane found.
    queries: List[str]  # The query shapes searched.
    ms: float
    unread: NotRequired[List["KbUnread"]]  # Pages this search could not see. Absent when there are none.
    count: NotRequired[List["KbWordCount"]]  # One for each word of the request's `count`, in its order.


class KbUnread(TypedDict, total=False):
    """A document's pages that are a picture — a scan, a map sheet with a caption — whose writing is in no passage."""
    doc: str
    title: str
    n: int  # How many pages.
    pages: str  # Which, the longest runs first: `3787-4007, 84`; ends in `…` when cut.


class KbWordCount(TypedDict, total=False):
    """KbWordCount"""
    word: str
    places: int  # How often it stands in the passages.
    pages: int  # On how many pages.
    on: List[int]  # The first of those pages.
    forms: List[Dict[str, Any]]  # The word with what is joined to it (`LR3`, `LR3-40 (M)`), the most frequent first.
    more: NotRequired[int]  # Forms not listed.


class KbExtractField(TypedDict, total=False):
    """KbExtractField"""
    id: str
    title: NotRequired[str]  # What the field is called; the id's words when absent.
    description: NotRequired[str]  # What it means — searched, and told to the model.
    section: NotRequired[str]
    type: NotRequired[Literal["string", "number", "integer", "boolean", "enum", "date"]]
    values: NotRequired[List[str]]  # The choices of an `enum`.
    many: NotRequired[bool]  # The field may hold several values; otherwise two for one case are a conflict.
    min: NotRequired[float]
    max: NotRequired[float]
    unit: NotRequired[str]
    terms: NotRequired[List[str]]  # Other words documents use for it: the first 15 are searched.
    avoid: NotRequired[List[str]]  # What it is mistaken for: told to the model, never searched.
    headings: NotRequired[List[str]]  # The headings documents usually set it out under: told to whoever chooses among titles.
    guide: NotRequired[str]  # How to read it, in plain words: told to the model.
    sameAs: NotRequired[str]  # The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+).


class KbKnownValue(TypedDict, total=False):
    """KbKnownValue"""
    value: Any  # As the documents state it.
    appliesTo: NotRequired[str]
    url: NotRequired[str]  # The address of the document that states it — outlives the index, as a passage id does not.
    doc: NotRequired[str]
    page: NotRequired[int]


class KbScoreRequest(TypedDict, total=False):
    """KbScoreRequest"""
    known: List[Dict[str, Any]]  # The answers a person has checked, one entry a field.
    fields: List["KbExtractResult"]  # What `knowledge.extract` returned.
    before: NotRequired["KbScore"]


class KbScore(TypedDict, total=False):
    """KbScore"""
    rows: List[Dict[str, Any]]
    report: NotRequired[Dict[str, Any]]  # `results` by kind, `found` (share of the known values), `right` (share of the fields), `lost` by stage.
    change: NotRequired[Dict[str, Any]]  # Against `before`: `fixed`, `broken`, `same`, and `ok` — nothing that was right is lost.


class KbExtractCase(TypedDict, total=False):
    """KbExtractCase"""
    id: str
    names: NotRequired[List[str]]  # Other ways the documents write it, besides the id.
    places: NotRequired[List[str]]  # The parts of the documents that set it out: a chapter's or a section's number (`23.45`), or the words of a heading. It is looked for there, with the other cases of the same place, and a figure for it printed elsewhere does not end the search.


class KbExtractRequest(TypedDict, total=False):
    """What to look for: `schema`, `fields` or `catalog`, one of them; with none, the catalog kept with the base (gateway 0.259.0+)."""
    schema: NotRequired[Dict[str, Any]]  # Any JSON Schema; its leaves are the fields, each `id` its path (`fees[].amount`). `x-unit`, `x-terms` (the words documents use), `x-avoid` (what it is mistaken for), `x-guide` (how to read it), `x-headings` (the headings it is usually set out under) and `x-same-as` (the path of the field it repeats) are read too.
    fields: NotRequired[List["KbExtractField"]]
    catalog: NotRequired["KbCatalog"]
    groups: NotRequired[List[str]]  # From a catalog: only the fields of these groups.
    roles: NotRequired[List[str]]  # From a catalog: only the fields these roles read.
    core: NotRequired[bool]  # From a catalog: only the ones marked `core`.
    only: NotRequired[List[str]]  # Only these: an id and everything under it, a pattern (`*.amount`), or a section's title (gateway 0.204.0+). A name that is no field is an error, never an empty run.
    cases: NotRequired[List[Union[str, "KbExtractCase"]]]  # What every field is wanted for — plans, regions, models: a name, or `{ id, names, places }` where the documents write one several ways or set it out in a part of its own. Each is answered by itself (gateway 0.204.0+).
    scope: NotRequired[str]  # What every field is about, in the documents' words — searched, and told to the model.
    model: NotRequired[str]  # A model (from `GET /v1/models`) that reads; token-gated. None: the map of evidence.
    steps: NotRequired[Union[bool, Literal["text"]]]  # Absent or `false`: no record. Record in each field's `trace.steps` what every stage was given and passed on: what the search found and by which lanes, which passages the model was shown, what it proposed and why a value was refused (gateway 0.206.0+). `text` also keeps each call's `prompt` and the model's `answer`, word for word (gateway 0.210.0+).
    stream: NotRequired[bool]  # Send each step and each field as it happens.
    checkModel: NotRequired[str]  # Another model for the second look — a very small one calls all its own values right.
    docs: NotRequired[List[str]]  # Only these documents.
    filters: NotRequired["KbFilters"]
    prefer: NotRequired[List["KbPreferGroup"]]  # The order of authority, over the base's own: a field is looked up in one group of documents at a time, in the next only while it has no value, and in an `always` group in any case.
    passages: NotRequired[int]  # Read at a time; the next as many when those state nothing, or while a field of many values still gains some.
    seek: NotRequired[int]  # When a field is still not answered: how many times the model may say where else to look — other words, a section a passage points to, the text around one — and have it searched and read (gateway 0.200.0+).
    follow: NotRequired[int]  # How many times to go where the words of a value send the reader - a section, a table - and read it for the same field. What the base does not hold is in `report.needs`.
    refWords: NotRequired[List[str]]  # More kinds of document these texts name by number, as they write them: `Technical Memo`.
    parallel: NotRequired[int]


class KbExtractCite(TypedDict, total=False):
    """KbExtractCite"""
    passage: str
    kb: NotRequired[str]
    doc: str
    title: NotRequired[str]
    page: int
    label: NotRequired[str]  # The number printed on the page.
    section: NotRequired[str]
    cite: NotRequired[str]
    url: NotRequired[str]
    k: NotRequired[str]
    past: NotRequired[bool]  # From a version that does not hold on the day asked about.
    form: NotRequired[str]  # `picture`: read from a picture by a model.
    table: NotRequired["KbCellCite"]
    cover: NotRequired[float]  # On a field's `passages`: the share of the field's own words it carries.


KbExtractValue = TypedDict("KbExtractValue", {
    "value": Any,  # Typed as the field is; as written, when rejected.
    "unit": NotRequired[str],
    "appliesTo": NotRequired[str],  # The case it is limited to, in the document's words.
    "cases": NotRequired[List[str]],  # With `cases` asked: which of them it is for, read by code from its words, its table's caption and heading, or its place. Empty: it names none.
    "casesBy": NotRequired[Literal["place", "column"]],  # How `cases` is known where its words name none: `place`, the part of the document it is printed in; `column`, the column or table of the case it was read from (gateway 0.260.0+).
    "times": NotRequired[float],  # The line's own label counts in multiples ("Thousands of Sq. Ft."): `value` is the figure as printed, times this.
    "printed": NotRequired[str],  # The amount as printed, where the words give it in another unit of the field's kind ("42 inches" for 3.5 feet): `value` is in the field's own.
    "when": NotRequired[str],  # The part of the documents it stands in holds for the case only on this condition (an overlay, a program): what must be true, in a few words.
    "quote": str,
    "group": NotRequired[str],  # With an order of authority: the step it came from (gateway 0.207.0+).
    "differs": NotRequired[bool],  # An earlier step states something else for the same case (gateway 0.207.0+).
    "columns": NotRequired[str],  # When the quote is a row of a table: the headings of its columns (gateway 0.203.2+).
    "cite": NotRequired["KbExtractCite"],
    "doubt": NotRequired[str],  # Why a person should look at it: the table it was read from did not check out, or it was given without the condition it stands under.
    "via": NotRequired[Dict[str, Any]],  # It was reached through another passage (`from`) that sends the reader to `ref`.
    "confirmed": NotRequired[bool],  # The second look was read and did not refuse it.
    "why": NotRequired[str],  # On a rejected value: the check it failed.
    "is": NotRequired[str],  # On one refused by the second look: what the quote is about.
}, total=False)
"""KbExtractValue"""


class KbExtractResult(TypedDict, total=False):
    """KbExtractResult"""
    id: str
    title: str
    state: Literal["found", "conflict", "rule", "not_stated", "no_evidence", "not_reached", "error", "evidence", "weak"]  # `rule`: no number is stated, and `rules` says how it is set (gateway 0.261.0+).
    values: List["KbExtractValue"]
    rules: NotRequired[List["KbExtractValue"]]  # For a number: what the documents state in words in its place, each quoted and cited; `value` is those words.
    rejected: List["KbExtractValue"]
    passages: List["KbExtractCite"]
    error: NotRequired[str]
    sameAs: NotRequired[str]  # Answered by this field's lookup.
    needs: NotRequired[List["KbNeed"]]
    cases: NotRequired[List[Dict[str, Any]]]  # With `cases` asked: each by its state. `general`: no value of its own, and one that is limited to no case.
    more: NotRequired[bool]  # Its passages or its time ran out while they were still giving values: there may be more than these.
    trace: Dict[str, Any]  # What was searched, read and spent; `lost` says where a field with no value was lost (search, read, gate).


class KbExtractResponse(TypedDict, total=False):
    """KbExtractResponse"""
    fields: List["KbExtractResult"]
    report: Dict[str, Any]  # Counts only, no content: fields by state, values refused by reason, calls and time. With `filters.asOf`, `undated` names the documents relied on whose first day nobody stated. With `cases`, `casesLeft` names those time ran out on, field by field. `alike` pairs fields defined in the same words that are not declared `sameAs`.
    reach: NotRequired["KbReach"]
    next: List[str]  # The fields not reached, for the next call's `only`.
    model: NotRequired[str]


class KbReach(TypedDict, total=False):
    """With `cases` and a `model`: which parts of the documents the cases are under, settled from their titles before anything is looked up."""
    others: List["KbReachPart"]  # Parts set out for other cases only: not searched, and no value is taken from them.
    sometimes: List["KbReachPart"]  # Parts that hold on a condition: a value from one carries it in `when`.


class KbReachPart(TypedDict, total=False):
    """KbReachPart"""
    doc: str
    path: str  # The headings it stands under, joined by ` › `.
    when: NotRequired[str]


class KbExtractFrame(TypedDict, total=False):
    """One frame of a streamed extraction."""
    type: Literal["step", "field", "done", "error"]
    at: NotRequired[Literal["start", "end"]]  # On a `step`: it begins, or it is over.
    title: NotRequired[str]  # On a `step`: the field's name.
    field: NotRequired[Union[str, "KbExtractResult"]]  # On a `step`, the field's id; on a `field`, the field as `fields` would hold it.
    step: NotRequired[Dict[str, Any]]  # `stage` (search, read, propose, confirm, seek) and what it was given and passed on; with `steps: text`, the `prompt` too.
    report: NotRequired[Dict[str, Any]]  # On `done`.
    reach: NotRequired["KbReach"]
    next: NotRequired[List[str]]  # On `done`: the fields not reached.
    model: NotRequired[str]
    error: NotRequired[Dict[str, Any]]  # On `error`: `message`.


class KbPicturesRequest(TypedDict, total=False):
    """KbPicturesRequest"""
    model: str  # A model that can look at a picture (from `GET /v1/models`).
    docs: NotRequired[List[str]]  # Only these documents.
    limit: NotRequired[int]  # At most this many pictures in this call.
    parallel: NotRequired[int]
    again: NotRequired[bool]  # Look at every picture afresh.
    cloud: NotRequired[bool]  # The pictures may leave this machine.


class KbPicturesResponse(TypedDict, total=False):
    """KbPicturesResponse"""
    described: NotRequired[int]
    calls: NotRequired[int]
    left: int  # Pictures not looked at yet.


class KbVersions(TypedDict, total=False):
    """KbVersions"""
    works: List[Dict[str, Any]]


class KbRun(TypedDict, total=False):
    """A run of `extract`: the schema it asked and the `fields` it returned."""
    schema: NotRequired[Dict[str, Any]]
    fields: NotRequired[List["KbExtractField"]]
    answers: NotRequired[List["KbExtractResult"]]


class KbChangesRequest(TypedDict, total=False):
    """KbChangesRequest"""
    since: NotRequired[Union[str, int]]  # A date, or a time in ms. Without it, everything.
    docs: NotRequired[List[str]]  # Only these documents, whenever they were added.
    limit: NotRequired[int]  # Statements listed per document and kind; `more` counts the rest.
    schema: NotRequired[Dict[str, Any]]  # The schema as it is now.
    fields: NotRequired[List["KbExtractField"]]
    before: NotRequired["KbRun"]
    answers: NotRequired[List["KbExtractResult"]]  # A new run, to compare with `before.answers`.


class KbStatement(TypedDict, total=False):
    """KbStatement"""
    text: NotRequired[str]
    before: NotRequired[str]
    after: NotRequired[str]
    page: NotRequired[int]
    pageBefore: NotRequired[int]
    section: NotRequired[str]
    chunk: NotRequired[str]
    numbers: NotRequired[Dict[str, Any]]  # A figure moved.


class KbChanges(TypedDict, total=False):
    """KbChanges"""
    documents: List[Dict[str, Any]]
    gone: List[str]  # Documents that do not hold now, or were taken out of the base.
    plan: NotRequired[Dict[str, Any]]
    schema: NotRequired[Dict[str, Any]]
    answers: NotRequired[Dict[str, Any]]


class KbResearchRequest(TypedDict, total=False):
    """KbResearchRequest"""
    question: str
    answer: NotRequired[str]  # The person's answer to a previous `ask` (a document title, or `all`).
    ask: NotRequired[bool]  # `false`: never pause; search every document.
    model: NotRequired[str]  # A model (from `GET /v1/models`) for the evidence check; token-gated.
    previous: NotRequired[Dict[str, Any]]  # The previous response's `frame`, for a follow-up.
    earlier: NotRequired[str]  # What the person asked before this: a message that only points back ("are you sure?", "why did we miss it?") is searched as that question. One with a subject of its own is not.
    docs: NotRequired[List[str]]  # Only these documents.
    verify: NotRequired[Literal["off", "fast", "strict", "formal"]]  # Formal verification tier for the researched passages and optional summary.
    summarize: NotRequired[bool]  # When true with `model`, produces and formally verifies a Proof-Carrying Summary.
    asOf: NotRequired[str]  # Effective date (YYYY-MM-DD) for standing checks.


class KbResearchResponse(TypedDict, total=False):
    """KbResearchResponse"""
    attachment: NotRequired[Dict[str, Any]]  # The block for the model (`kind: prefetch`, `prefetch: kb`), or null.
    read: List[Dict[str, Any]]  # What was read, grouped by document in page order (or the outline for a whole-document ask).
    hits: List[Dict[str, Any]]
    queries: List[str]
    verdict: NotRequired[Literal["yes", "partly", "no", None]]  # The check's answer when a model was given.
    rounds: int
    ask: NotRequired[Dict[str, Any]]  # The question for the person, when the hits split evenly across documents.
    how: NotRequired[str]  # How it was searched, in words.
    summary: NotRequired[str]  # Verified summary prose when `summarize: true` was requested.
    verification: NotRequired["VerifyResponse"]
    certificate: NotRequired["VerificationCertificate"]
    frame: NotRequired[Dict[str, Any]]
    setOut: NotRequired[Dict[str, Any]]  # Asked for ALL of something ("how many zones are there", "list all permit types"): the one place in the documents that establishes it (events kb-setout.js). `n` and `marks` are its list counted by code, given only when the rows are certain — a name and its short mark each, under a heading. To find every form the documents write of each mark, pass `marks` as `count` to the search. The list is what the documents set out: forms that exist only on a map or in a register outside them are not in it.
    family: NotRequired[Dict[str, Any]]  # The table family read for the question, as data (events kb-research.js readFamily): when the answer is a row of one kind of table repeated per schedule — the same title line, or with none the same columns — every such table in the document, in page order, each schedule with its name (its lead-in lines), page and citation, and only the rows the question names (`rowsOnly`). Identical rows are one group whose `also` names every other schedule they serve. Complete even when the block had room for only some of it. Null when the question asked of no such family.
    ms: float


class KbGraphRequest(TypedDict, total=False):
    """KbGraphRequest"""
    node: str  # A name, a defined term, a section or a topic — or a passage id as a search prints it (`d3f2a1b4c5d6#12`).
    to: NotRequired[str]  # A second node: the path from `node` to it.
    query: NotRequired[str]  # The question the walk is for (since 0.149.0): `passages` and `next` are ranked toward it.
    hops: NotRequired[int]
    kinds: NotRequired[List[Literal["doc", "section", "entity", "topic", "note", "chunk"]]]
    limit: NotRequired[int]


class KbGraphResponse(TypedDict, total=False):
    """KbGraphResponse"""
    node: Dict[str, Any]
    neighbours: List[Dict[str, Any]]
    to: NotRequired[str]
    path: NotRequired[List[Dict[str, Any]]]
    passages: NotRequired[List[Dict[str, Any]]]  # Since 0.149.0 — the passages one step reaches, each with why: `defines it`, `uses it`, `mentions it`, `the section on it`, `in this section`, `refers to it`, `it refers to <Table 3>`, `this passage`.
    next: NotRequired[List[Dict[str, Any]]]  # Since 0.149.0 — the names to step to next, toward the question when one was sent.
    message: NotRequired[str]


class KbPage(TypedDict, total=False):
    """KbPage"""
    doc: str
    title: NotRequired[str]
    page: int
    pages: int
    text: str


class KbOutline(TypedDict, total=False):
    """KbOutline"""
    outline: List[Dict[str, Any]]


class KbNote(TypedDict, total=False):
    """KbNote"""
    id: str
    text: str
    cites: NotRequired[List[str]]
    by: NotRequired[str]
    status: Literal["proposed", "accepted"]
    at: int


class KbNotes(TypedDict, total=False):
    """KbNotes"""
    notes: List["KbNote"]


class KbNoteRequest(TypedDict, total=False):
    """KbNoteRequest"""
    text: str
    cites: NotRequired[List[str]]
    status: NotRequired[Literal["proposed", "accepted"]]  # `accepted` is honoured from a caller with the token only.
    by: NotRequired[str]


class KbNoteResponse(TypedDict, total=False):
    """KbNoteResponse"""
    note: "KbNote"
    removed: NotRequired[bool]


class KbNoteStatusRequest(TypedDict, total=False):
    """KbNoteStatusRequest"""
    status: Literal["proposed", "accepted", "removed"]


class KbEmbedResponse(TypedDict, total=False):
    """KbEmbedResponse"""
    embedded: int
    left: NotRequired[int]  # Passages still without a vector: a call works for about two minutes, the rest goes on in the background; ask again to wait for more (gateway 0.204.1+).
    vectors: int
    model: NotRequired[str]
    dims: NotRequired[int]
    state: str  # `ready`, `idle`, `loading`, `downloading`, `down`, `off`.
    progress: NotRequired[Dict[str, Any]]


class ReadRequest(TypedDict, total=False):
    """ReadRequest"""
    url: str  # Absolute http(s) URL of a public page.
    format: NotRequired[Literal["markdown", "text"]]
    maxChars: NotRequired[int]  # Cut at a section boundary near this length; `truncated` says so.
    snippet: NotRequired[str]  # A search snippet to stand in for the content when the page cannot be read.
    provider: NotRequired[str]  # One of the providers `GET /v1/capabilities` lists for `read`; 404 otherwise.
    budgetMs: NotRequired[float]  # Refused before fetching if the provider's record predicts it cannot be met.
    listen: NotRequired[bool]  # The person asked about THIS link (gateway 0.184.0+): a recording with no captions is transcribed from its sound. Not finished in time is 503 `transcribing` with `progress`; ask again. Leave it off for reads made in bulk.


class ReadSection(TypedDict, total=False):
    """ReadSection"""
    id: str  # The page's own heading id when it has one, else a slug — cite as `url#id`.
    heading: str
    level: int
    offset: int  # Character offset of the heading line into the content.


class ReadRestriction(TypedDict, total=False):
    """ReadRestriction"""
    reason: Literal["login", "paywall", "rate_limited", "robots", "tdm"]  # `robots` and `tdm` come only from a hosted (crawler) provider; on the user's machine the reader is a user agent.
    detail: NotRequired[str]


class ReadResponse(TypedDict, total=False):
    """ReadResponse"""
    url: str  # Where to CITE the page: the same-origin canonical, else where the fetch landed. Fragments dropped.
    requested: NotRequired[str]  # The URL that was asked for.
    title: str
    author: NotRequired[str]
    published: NotRequired[str]  # As the page declared it (ISO date or datetime when it gave one).
    site: NotRequired[str]  # The hostname of `url`.
    lang: NotRequired[str]
    format: Literal["markdown", "text"]
    markdown: NotRequired[str]  # The content, when `format` is markdown.
    text: NotRequired[str]  # The content, when `format` is text.
    chars: int  # Length of the content field.
    truncated: bool
    sections: List["ReadSection"]
    fetched: NotRequired[str]  # When the page was fetched (the cached copy's time on a cache hit).
    cached: NotRequired[bool]
    provider: str
    ms: float
    restricted: NotRequired[Union["ReadRestriction", None]]  # Set when the page was not read as the article; the content is then the request's `snippet`.


class RedactionPreview(TypedDict, total=False):
    """RedactionPreview"""
    text: str  # What the model would receive.
    count: int
    sanitized: NotRequired[int]
    tier: NotRequired[Literal["basic", "full"]]
    entities: NotRequired[List["AnyObject"]]  # Placeholder tokens and their types — never the real values.
    detector: NotRequired["AnyObject"]


RecordType = Literal["chat", "note", "meeting", "brief"]

class SearchFilters(TypedDict, total=False):
    """SearchFilters"""
    type: NotRequired["RecordType"]
    since: NotRequired[int]  # ms since epoch
    before: NotRequired[int]  # ms since epoch
    limit: NotRequired[int]


SearchRequest = Dict[str, Any]

SmartSearchRequest = Dict[str, Any]

class FacetConstraints(TypedDict, total=False):
    """Who, what was done, about what — matched against the facets stored with each meeting, chat and note (who spoke which line; whether a line decides, takes something on, asks, is left unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern; the record's topics; what a line carries). They re-rank the keyword results (`boost`, the default) or keep only exact matches (`filter`); records the facets alone find join within the same filters. Never the only signal: a question with none is ranked as before."""
    people: NotRequired[List[str]]  # Names as spoken (first or full).
    self: NotRequired[bool]  # The person asking ("what did I promise").
    says: NotRequired[List[Literal["decision", "commitment", "action", "question", "unanswered", "disagreement", "agreement", "recommendation", "experience", "concern"]]]
    owes: NotRequired[bool]  # The people named owe something (an action item assigned to them).
    topics: NotRequired[List[str]]
    contains: NotRequired[List[Literal["link", "figure", "date", "code"]]]
    kind: NotRequired[Literal["meeting", "chat", "note"]]
    terms: NotRequired[List[str]]  # Words the matching line should carry.
    mode: NotRequired[Literal["boost", "filter"]]


class FacetsRead(TypedDict, total=False):
    """The constraints the ranking used — the question's and the caller's together."""
    people: NotRequired[List[str]]
    self: NotRequired[bool]
    says: NotRequired[List[str]]
    topics: NotRequired[List[str]]
    contains: NotRequired[List[str]]
    kind: NotRequired[str]
    mode: NotRequired[Literal["boost", "filter"]]


class ResearchPlan(TypedDict, total=False):
    """How the question was framed — the typed plan the store was queried with."""
    intent: NotRequired[Literal["find", "latest", "earliest", "count", "group", "people", "list", "detail"]]
    kind: NotRequired[str]  # meeting, note, chat — or empty for every kind.
    names: NotRequired[List[str]]
    terms: NotRequired[List[str]]
    sort: NotRequired[Literal["relevance", "newest", "oldest"]]
    limit: NotRequired[int]
    since: NotRequired[int]
    after: NotRequired[int]
    before: NotRequired[int]
    group: NotRequired[str]  # person, month, week, day — or empty.
    readFull: NotRequired[bool]
    followUp: NotRequired[bool]
    target: NotRequired[Union[str, None]]


class ResearchFollowUp(TypedDict, total=False):
    """What a follow-up continues — the `next` of the previous answer, passed back as `previous`."""
    plan: "ResearchPlan"
    top: NotRequired[Union[str, None]]  # The record the answer pointed at.
    answer: NotRequired[str]  # What the answer said (a date in it bounds "even later").


class ResearchRequest(TypedDict, total=False):
    """ResearchRequest"""
    question: str  # The person's question, in their words.
    previous: NotRequired["ResearchFollowUp"]
    model: NotRequired[str]  # A model id to read with (condense long records, check the evidence). Needs the gateway token; without one the parts are quoted as they are.
    excludeId: NotRequired[str]  # A record that is not evidence — the conversation asking.
    facets: NotRequired[Union["FacetConstraints", bool]]  # Constraints of your own for finding and listing (who, which act, which topic), or `false` to leave them out. Omitted: the question is read for them.


class ResearchResponse(TypedDict, total=False):
    """ResearchResponse"""
    ok: bool
    question: NotRequired[str]
    plan: "ResearchPlan"
    how: str  # How the store was searched, in words.
    framedBy: NotRequired[Literal["rules", "model"]]
    count: NotRequired[Union[int, None]]  # Every match in the store, not the rows returned.
    rows: List[Dict[str, Any]]
    groups: NotRequired[Union[List[Dict[str, Any]], None]]
    read: List[Dict[str, Any]]
    memory: NotRequired[List[str]]
    rounds: NotRequired[int]
    verdict: NotRequired[Union[str, None]]
    ms: NotRequired[int]
    next: "ResearchFollowUp"
    attachment: NotRequired[Union[Dict[str, Any], None]]  # The block to hand a model — null when nothing was found anywhere.
    size: NotRequired[int]
    newest: NotRequired[Union[int, None]]


class SearchHit(TypedDict, total=False):
    """SearchHit"""
    id: str
    score: NotRequired[float]
    title: NotRequired[str]
    type: NotRequired["RecordType"]
    date: NotRequired[int]
    snippet: NotRequired[str]
    joined: NotRequired[bool]  # Of `history.related`: true for a record about the same thing, false for one that only shares its words.
    facetMatch: NotRequired[List[str]]  # Which facets this record matched (person, act, said-there, topic, kind) — when facets ranked the results.


class SearchResponse(TypedDict, total=False):
    """SearchResponse"""
    ok: bool
    size: NotRequired[int]
    newest: NotRequired[int]
    results: List["SearchHit"]
    facets: NotRequired["FacetsRead"]


SmartSearchResponse = Dict[str, Any]

class RecordGuide(TypedDict, total=False):
    """A record's guide (events record-guide.js). Each item carries `units`, the line indices it rests on."""
    scope: NotRequired[Dict[str, Any]]
    facets: NotRequired[List[Dict[str, Any]]]
    decided: NotRequired[List[Dict[str, Any]]]
    owed: NotRequired[List[Dict[str, Any]]]
    disputed: NotRequired[List[Dict[str, Any]]]
    open: NotRequired[List[Dict[str, Any]]]
    drove: NotRequired[List[Dict[str, Any]]]
    exchanges: NotRequired[List[Dict[str, Any]]]
    drew: NotRequired[List[Dict[str, Any]]]
    note: NotRequired[str]


class HistoryStatus(TypedDict, total=False):
    """HistoryStatus"""
    ok: bool
    size: int
    newest: NotRequired[int]
    bytes: NotRequired[int]
    lossless: NotRequired[Union[Dict[str, Any], None]]


class HistoryItem(TypedDict, total=False):
    """HistoryItem"""
    id: str
    title: NotRequired[str]
    type: NotRequired["RecordType"]
    date: NotRequired[int]
    chars: NotRequired[int]


class HistoryPage(TypedDict, total=False):
    """HistoryPage"""
    ok: bool
    total: int
    items: List["HistoryItem"]


class HistoryRecord(TypedDict, total=False):
    """HistoryRecord"""
    id: str
    title: NotRequired[str]
    type: NotRequired["RecordType"]
    date: NotRequired[int]
    text: str


class RecordsPage(TypedDict, total=False):
    """RecordsPage"""
    ok: bool
    records: List["AnyObject"]  # Whole records; a tombstone carries `deletedAt`.
    next: NotRequired[str]  # The cursor for the next page — pass it as `cursor` (or, paging by revision, as `after_rev`); absent on the last page.
    size: NotRequired[int]
    newest: NotRequired[int]
    rev: NotRequired[int]  # The newest revision (gateway 0.63.0+). Each record carries its own `rev` too.


class CloudEvent(TypedDict, total=False):
    """One durable event in the CloudEvents 1.0 envelope. `seq`, `host`, `chatpanelv` are ChatPanel's extension attributes (the per-host order, the producer, the log schema version); `causes` is the comma-joined ids this event follows; `data` is the payload — refs and counts, never content."""
    specversion: Literal["1.0"]
    id: str
    source: str  # `urn:chatpanel:host:<host>`
    type: str  # `net.chatpanel.<family>.<kind>`
    time: str
    datacontenttype: NotRequired[str]
    seq: int
    host: str
    causes: NotRequired[str]
    chatpanelv: int
    data: NotRequired["AnyObject"]


EventsCursorMap = Dict[str, int]
"""`{ host: seq }` — the highest seq held per host."""

class PushEventsRequest(TypedDict, total=False):
    """PushEventsRequest"""
    events: List["CloudEvent"]


class PushEventsResponse(TypedDict, total=False):
    """PushEventsResponse"""
    ok: bool
    appended: int
    duplicates: int  # Events already held — a retry's share.
    rejected: List[Dict[str, Any]]
    cursor: "EventsCursorMap"


class EventsCursor(TypedDict, total=False):
    """EventsCursor"""
    ok: bool
    cursor: "EventsCursorMap"
    count: NotRequired[int]


class EventsDeleted(TypedDict, total=False):
    """EventsDeleted"""
    ok: bool
    deleted: int  # How many events went.
    host: NotRequired[str]
    all: NotRequired[bool]
    cursor: "EventsCursorMap"


class EventsDeleteDryRun(TypedDict, total=False):
    """EventsDeleteDryRun"""
    ok: Literal[False]
    wouldDelete: int  # What `force=1` would delete.
    host: NotRequired[str]
    all: NotRequired[bool]
    error: Dict[str, Any]


class EventsPage(TypedDict, total=False):
    """EventsPage"""
    ok: bool
    events: List["CloudEvent"]
    cursor: "EventsCursorMap"  # Pass back as `cursor` for the next page.
    more: bool


class EventsStats(TypedDict, total=False):
    """EventsStats"""
    ok: bool
    stats: Dict[str, Any]
    year: NotRequired[Union[Dict[str, Any], None]]  # `eventsPerYear`, `bytesPerYear`, `daysToCap` at the observed rate; null before there is a span.


class EventsStreamEvent(TypedDict, total=False):
    """EventsStreamEvent"""
    event: Literal["hello", "cloudevent"]  # The SSE event name.
    cursor: NotRequired["EventsCursorMap"]
    count: NotRequired[int]
    version: NotRequired[str]


class PutRecordsRequest(TypedDict, total=False):
    """PutRecordsRequest"""
    host: NotRequired[str]  # Who is pushing — recorded on every record.
    at: NotRequired[int]
    records: NotRequired[List["AnyObject"]]  # Whole records or tombstones. A record with `baseRev` (gateway 0.63.0+) is written only while the stored one is at that revision (0 = none stored); otherwise it comes back in `conflicts`. Without it the newer stamp wins.
    entries: NotRequired[List["AnyObject"]]  # Sealed backup entries, opened with the stored passphrase.
    merge: NotRequired[bool]  # Gateway 0.64.0+: a NOTE sent with a `baseRev` that is no longer current is merged against that version (title, tags and text three-way) instead of coming back in `conflicts`; the result is in `merged`.


class PutRecordsResponse(TypedDict, total=False):
    """PutRecordsResponse"""
    ok: bool
    written: int
    ids: NotRequired[List[str]]
    sealed: NotRequired[int]
    size: NotRequired[int]
    revs: NotRequired[Dict[str, int]]  # Each written record's new revision (gateway 0.63.0+).
    conflicts: NotRequired[List["AnyObject"]]  # The current record for each one sent with a `baseRev` that is no longer current — merge and send again.
    merged: NotRequired[List["AnyObject"]]  # Gateway 0.64.0+, with `merge: true`: each note merged from an outdated copy, as stored (with its new `rev`) — replace yours with it.
    rev: NotRequired[int]  # The newest revision after this write.
    keptAudio: NotRequired["KeptAudioRemoved"]


class IngestRequest(TypedDict, total=False):
    """IngestRequest"""
    upserts: NotRequired[List[Dict[str, Any]]]
    removes: NotRequired[List[str]]


class Memory(TypedDict, total=False):
    """Memory"""
    id: str
    text: str
    kind: NotRequired[str]
    scope: NotRequired[str]
    tags: NotRequired[List[str]]
    createdAt: NotRequired[int]
    updatedAt: NotRequired[int]
    source: NotRequired["MemorySource"]


class MemorySource(TypedDict, total=False):
    """Who proposed the memory. There is no confirm dialog on a CLI, so attribution is the accountability."""
    via: NotRequired[str]  # The client — e.g. `sdk`, `cli`, `mcp`.
    surface: NotRequired[str]
    agent: NotRequired[str]
    ref: NotRequired[str]


class MemoryList(TypedDict, total=False):
    """MemoryList"""
    ok: bool
    size: NotRequired[int]
    memories: List["Memory"]


class RecallRequest(TypedDict, total=False):
    """RecallRequest"""
    text: str
    scopes: NotRequired[List[str]]
    limit: NotRequired[int]
    maxChars: NotRequired[int]


class RecallResponse(TypedDict, total=False):
    """RecallResponse"""
    ok: bool
    size: NotRequired[int]
    memories: List["Memory"]
    block: NotRequired[str]  # A prompt block carrying the recalled memories.


class RememberRequest(TypedDict, total=False):
    """RememberRequest"""
    text: str  # One short sentence.
    kind: NotRequired[str]
    scope: NotRequired[str]
    tags: NotRequired[List[str]]
    source: NotRequired["MemorySource"]


class RememberResponse(TypedDict, total=False):
    """RememberResponse"""
    ok: bool
    action: str
    record: "Memory"
    replaced: NotRequired[Union["Memory", None]]
    size: NotRequired[int]


class MemorySyncResponse(TypedDict, total=False):
    """MemorySyncResponse"""
    ok: bool
    size: NotRequired[int]
    memories: List["Memory"]


class HistoryStreamEvent(TypedDict, total=False):
    """HistoryStreamEvent"""
    event: Literal["hello", "records"]  # The SSE event name.
    newest: NotRequired[int]
    size: NotRequired[int]
    version: NotRequired[str]
    ids: NotRequired[List[str]]
    at: NotRequired[int]


TaskStatus = Literal["queued", "running", "waiting", "paused", "done", "failed", "stopped"]

TaskSources = str
"""Whose material the whole task answers from, since gateway 0.247.0 (`takes` lists `sources`): `mine-only` closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; `mine-first` looks in the person's material first; `web-first` leads with the web. Absent or empty: the person's setting, as it stands while the task runs. A caller other than the person's own client can only narrow it to `mine-only`, and a value that is not one of the three reads as `mine-only`. When it is absent the `x-chatpanel-sources` header of the request is read instead."""

TaskCreate = TypedDict("TaskCreate", {
    "goal": str,  # The person's own words.
    "tier": NotRequired[Literal["turn", "job"]],  # `turn` starts as a fast durable turn and promotes in-place to `job` only when browser control, a coding agent, an ask, or sustained multi-step work is needed; `job` starts directly as a background job.
    "model": NotRequired[str],  # The model to run it with, or `auto` / `router:auto` to let the gateway route across available models; absent uses `tasks.model` if set, else auto-routes among available models.
    "effort": NotRequired[Literal["low", "medium", "high", "max"]],  # Optional reasoning and harness effort level (`low`, `medium`, `high`, `max`).
    "from": NotRequired[Literal["panel", "desktop", "cli", "channel", "phone", "schedule", "mcp"]],
    "approvals": NotRequired["TaskApprovals"],
    "browser": NotRequired["TaskBrowser"],
    "sources": NotRequired["TaskSources"],
    "instructions": NotRequired[str],  # Optional extra instructions scoped to this task.
    "runner": NotRequired[Literal["agent"]],  # Set `agent` to hand the job directly to the named coding agent in its own session (`takes` includes `agent`).
    "thread": NotRequired["AnyObject"],  # Chat thread metadata (`id`, `title`, `ids`, `answerId`, `workingDir`) used when `runner: agent` resumes the chat's coding-agent session.
    "pages": NotRequired[List["AnyObject"]],  # Open page snapshots attached beside the goal (`takes` includes `pages`).
    "earlier": NotRequired[List["AnyObject"]],  # Earlier conversation turns (`{ role, text }`) carried beside the goal (`takes` includes `earlier`).
    "bases": NotRequired[List["AnyObject"]],  # Knowledge bases (`{ id, name }`) attached to this task (`takes` includes `bases`).
    "attachments": NotRequired[List["AnyObject"]],  # Inline text attachments (`{ kind, title, text, url?, mime? }`) carried directly into the durable turn (`takes` includes `attachments`).
    "budget": NotRequired[Dict[str, Any]],
}, total=False)
"""TaskCreate"""


class Schedule(TypedDict, total=False):
    """When — wall clock, in the gateway's local time. `once` takes `at`; `interval` `everyMs`; `daily` `hour`, `minute` and `weekdaysOnly`; `weekly` also `weekday` (Sunday = 0); `cron` a five-field `expr`."""
    kind: Literal["once", "interval", "daily", "weekly", "cron"]
    at: NotRequired[int]
    everyMs: NotRequired[int]
    hour: NotRequired[int]
    minute: NotRequired[int]
    weekday: NotRequired[int]
    weekdaysOnly: NotRequired[bool]
    expr: NotRequired[str]


class RoutineCreate(TypedDict, total=False):
    """RoutineCreate"""
    goal: str  # The person's own words — each run's goal.
    schedule: "Schedule"
    approvals: NotRequired["TaskApprovals"]
    model: NotRequired[str]  # The model each run uses, or `auto` / `router:auto` to pick dynamically on each run; absent uses `tasks.model` if set, else auto-routes among available models.
    onMissed: NotRequired[Literal["skip", "runOnce", "runAll"]]
    budget: NotRequired[Dict[str, Any]]


class RoutinePatch(TypedDict, total=False):
    """RoutinePatch"""
    goal: NotRequired[str]
    schedule: NotRequired["Schedule"]
    approvals: NotRequired["TaskApprovals"]
    model: NotRequired[str]
    onMissed: NotRequired[Literal["skip", "runOnce", "runAll"]]
    enabled: NotRequired[bool]
    budget: NotRequired[Dict[str, Any]]


class Routine(TypedDict, total=False):
    """Routine"""
    id: str
    title: str
    goal: NotRequired[str]  # Only when one routine is read (routines.get).
    schedule: "Schedule"
    when: str  # The schedule in words
    enabled: bool
    nextAt: NotRequired[int]
    approvals: "TaskApprovals"
    model: NotRequired[str]
    budget: NotRequired[Dict[str, Any]]
    onMissed: NotRequired[Literal["skip", "runOnce", "runAll"]]
    runs: int
    lastAt: NotRequired[int]
    lastTaskId: NotRequired[str]
    note: NotRequired[str]  # Why the last occurrence did not run; empty when it did.
    createdAt: NotRequired[int]
    updatedAt: NotRequired[int]


TaskBrowser = Literal["own", "separate"]
"""Where the task browses when it must act on a site (it searches and reads without a browser first): `own` is the person's Chrome, signed in, through the ChatPanel side panel, in a minimised window — only for a task that panel started, and the task carries on in `separate` when the panel is closed; `separate` is the gateway's own Chrome profile (gateway 0.192.0+)."""

TaskApprovals = Literal["ask", "auto", "trust", "never"]
"""Who says yes when the task would commit its person (gateway 0.188.0; events task-approval.js). ask — every commit waits for the person (the default, and what older tasks read as). never — the task commits nothing; a commit is refused and it finishes with what is left to do. auto — the gateway's on-device decide model may say yes, seeing only the person's own words, and only for a form step on a site they named; paying, booking, deleting, signing in, creating an account and posting always ask. trust — approval given once (gateway 0.197.0): every commit, and the task's hand-off to the person's coding agent, goes ahead with no judge; paying, booking, deleting, signing in, creating an account and posting still ask. A task created with no mode takes the person's shared Approvals setting. A client that predates it reads `trust` as `ask`."""

class TaskChoice(TypedDict, total=False):
    """TaskChoice"""
    choice: Literal["done", "skip", "allow", "deny", "reply", "stop"]
    label: str  # The card's words: I'm done, Skip, Allow, Deny, Reply, Stop task.


class TaskNeed(TypedDict, total=False):
    """TaskNeed"""
    id: str  # Answer with this as needId.
    kind: Literal["takeover", "approve", "question"]
    prompt: str
    url: NotRequired[str]
    commit: NotRequired[Literal["submit", "send-details", "agree", "pay", "book", "delete", "signin", "account", "publish", None]]  # An approval's kind of commit (null on other asks, and on approvals from before 0.189.0).
    expiresAt: int
    choices: NotRequired[List["TaskChoice"]]


TaskSummary = TypedDict("TaskSummary", {
    "id": str,
    "title": str,
    "from": NotRequired[str],
    "status": "TaskStatus",
    "reason": NotRequired[str],
    "approvals": NotRequired["TaskApprovals"],
    "browser": NotRequired["TaskBrowser"],
    "need": NotRequired[Dict[str, Any]],
    "steps": int,
    "budget": NotRequired[Dict[str, Any]],
    "activeMs": NotRequired[int],
    "createdAt": NotRequired[int],
    "updatedAt": NotRequired[int],
}, total=False)
"""TaskSummary"""


class TaskLogLine(TypedDict, total=False):
    """TaskLogLine"""
    n: int
    at: int
    kind: Literal["step", "note", "steer", "ask", "answer", "error", "result"]
    text: str


class Task(TypedDict, total=False):
    """The whole record (events agent-task.js), with its list row as `summary`."""
    id: str
    goal: str
    title: NotRequired[str]
    status: "TaskStatus"
    result: NotRequired[str]
    reason: NotRequired[str]
    approvals: NotRequired["TaskApprovals"]
    browser: NotRequired["TaskBrowser"]
    sources: NotRequired["TaskSources"]
    log: List["TaskLogLine"]
    turns: NotRequired[List[Dict[str, Any]]]  # Gateway 0.228.0+: the exchanges before the one now, oldest first. `goal` stays the first request and `result` the latest answer.
    ask: NotRequired[Dict[str, Any]]  # Gateway 0.228.0+: the follow-up the task is on now; null when it is on its first request (`goal`).
    summary: NotRequired["TaskSummary"]


class AgentBrowserStatus(TypedDict, total=False):
    """AgentBrowserStatus"""
    available: NotRequired[bool]  # A Chromium-family browser is installed for tasks to use.
    running: NotRequired[bool]
    headless: NotRequired[bool]
    tabs: NotRequired[int]
    reason: NotRequired[str]
    signIn: NotRequired[bool]  # Gateway 0.229.0+: the window opened for the person to sign in is still held open.


class TasksStreamEvent(TypedDict, total=False):
    """TasksStreamEvent"""
    type: Literal["hello", "task", "text"]  # `text` (gateway 0.191.0+) is what a running task's model is writing now — live, never stored; skip it if you only need moves.
    at: NotRequired[int]  # On `hello`.
    id: NotRequired[str]  # The task that changed
    removed: NotRequired[bool]
    text: NotRequired[str]  # On `text`: the words so far in the model's current reply — its narration, or the answer it is writing. Each frame replaces the last.


class TaskEvent(TypedDict, total=False):
    """TaskEvent"""
    type: Literal["task"]
    task: "Task"
    summary: "TaskSummary"


class TeamsStreamEvent(TypedDict, total=False):
    """TeamsStreamEvent"""
    type: Literal["hello", "run"]
    at: NotRequired[int]  # On `hello`.
    id: NotRequired[str]  # The run that changed.
    removed: NotRequired[bool]  # True when the run left the store.


class PrefsEvent(TypedDict, total=False):
    """PrefsEvent"""
    type: Literal["hello", "changed"]
    revision: NotRequired[int]
    stamps: NotRequired[Dict[str, int]]
    applied: NotRequired[List[str]]  # The sections the other client wrote.
    by: NotRequired[str]


class PrefSection(TypedDict, total=False):
    """PrefSection"""
    value: Any
    updatedAt: NotRequired[int]
    by: NotRequired[str]


class Prefs(TypedDict, total=False):
    """Prefs"""
    ok: bool
    revision: int
    sections: NotRequired[Dict[str, "PrefSection"]]
    stamps: NotRequired[Dict[str, int]]


class PrefsWrite(TypedDict, total=False):
    """PrefsWrite"""
    sections: Dict[str, "PrefSection"]
    by: NotRequired[str]  # Which client is writing.


class PrefsWriteResult(TypedDict, total=False):
    """PrefsWriteResult"""
    ok: bool
    revision: int
    applied: NotRequired[List[str]]
    kept: NotRequired[List[str]]


class RestoreItem(TypedDict, total=False):
    """RestoreItem"""
    id: str
    label: str
    why: str


class GatewaySettings(TypedDict, total=False):
    """GatewaySettings"""
    type: Literal["chatpanel-gateway-settings"]
    v: NotRequired[int]
    version: NotRequired[str]  # The gateway that wrote it.
    config: "AnyObject"
    notCarried: NotRequired[List["RestoreItem"]]


class SettingsExport(TypedDict, total=False):
    """SettingsExport"""
    ok: bool
    settings: "AnyObject"
    gateway: "GatewaySettings"


class SettingsImport(TypedDict, total=False):
    """SettingsImport"""
    settings: NotRequired["AnyObject"]
    gateway: NotRequired["GatewaySettings"]


class SettingsImportResult(TypedDict, total=False):
    """SettingsImportResult"""
    ok: bool
    sections: NotRequired[List[str]]  # The shared sections restored.
    applied: NotRequired[List[str]]  # The gateway config sections restored.
    redo: NotRequired[List["RestoreItem"]]


class RunEvent(TypedDict, total=False):
    """RunEvent"""
    seq: NotRequired[int]
    type: str
    at: NotRequired[int]
    payload: NotRequired["AnyObject"]


class TeamRun(TypedDict, total=False):
    """TeamRun"""
    id: str
    client: NotRequired[str]
    team: NotRequired["AnyObject"]
    status: NotRequired[str]
    events: NotRequired[List["RunEvent"]]


class TeamRunCreate(TypedDict, total=False):
    """TeamRunCreate"""
    id: NotRequired[str]
    client: NotRequired[str]  # Which client is running it.
    team: NotRequired["AnyObject"]
    request: NotRequired["AnyObject"]


class Project(TypedDict, total=False):
    """Project"""
    id: str
    status: NotRequired[str]
    jobs: NotRequired[List["AnyObject"]]


class QuarantinedSkill(TypedDict, total=False):
    """QuarantinedSkill"""
    id: NotRequired[str]
    path: NotRequired[str]
    source: NotRequired[str]
    verdict: NotRequired[Literal["suspicious", "dangerous"]]


class AgentCard(TypedDict, total=False):
    """An A2A Agent Card (protocol 1.0). Unknown fields are preserved, so a card from a later spec round-trips."""
    name: str
    description: str
    version: str
    supportedInterfaces: NotRequired[List[Dict[str, Any]]]
    provider: NotRequired[Dict[str, Any]]
    capabilities: NotRequired[Dict[str, Any]]
    defaultInputModes: NotRequired[List[str]]
    defaultOutputModes: NotRequired[List[str]]
    skills: NotRequired[List[Dict[str, Any]]]
    iconUrl: NotRequired[str]
    documentationUrl: NotRequired[str]


class A2ASendRequest(TypedDict, total=False):
    """Either `url` or `card` identifies the agent; either `text` or `message` is what to say."""
    url: NotRequired[str]
    card: NotRequired["AgentCard"]
    text: NotRequired[str]  # Shorthand for a one-part text message.
    message: NotRequired[Dict[str, Any]]  # A full A2A Message.
    contextId: NotRequired[str]  # Groups related interactions.
    taskId: NotRequired[str]  # Continues an existing task — how an input or auth stop is answered.
    returnImmediately: NotRequired[bool]  # Do not wait for a terminal or interrupted state.
    auth: NotRequired[str]


class A2AResult(TypedDict, total=False):
    """The reply, plus the two facts every caller derives — done, and what a person must do."""
    ok: NotRequired[bool]
    kind: NotRequired[Literal["task", "message"]]  # A2A returns one or the other; an agent answering at once creates no task.
    task: NotRequired[Dict[str, Any]]
    message: NotRequired[Dict[str, Any]]
    text: NotRequired[str]  # The answer as text — artifacts first, then what the agent actually said.
    done: NotRequired[bool]
    needs: NotRequired[Literal["answer", "approval"]]  # `answer` for TASK_STATE_INPUT_REQUIRED, `approval` for TASK_STATE_AUTH_REQUIRED, null otherwise.


class AgentDef(TypedDict, total=False):
    """An agent definition, read from whichever tool's dialect wrote it."""
    id: str
    name: NotRequired[str]
    purpose: NotRequired[str]
    dialect: NotRequired[Literal["chatpanel", "claude", "codex", "a2a"]]
    source: NotRequired[str]  # The folder it was read from: chatpanel, claude, codex, agents-dir, external.
    label: NotRequired[str]
    path: NotRequired[str]  # Relative to the root it was found in.
    writable: NotRequired[bool]
    engine: NotRequired[Dict[str, Any]]
    grants: NotRequired[List[str]]
    skills: NotRequired[List[str]]
    promptChars: NotRequired[int]
    prompt: NotRequired[str]  # Only on `GET /agent-defs/{agentId}`.
    warnings: NotRequired[List[str]]  # What the dialect could not map — an unmapped tool is reported, never widened into a grant.
    scanned: NotRequired[Dict[str, Any]]


class AgentExportRequest(TypedDict, total=False):
    """AgentExportRequest"""
    agent: "AgentDef"
    to: Literal["claude", "codex", "chatpanel"]  # The dialect to write.
    overwrite: NotRequired[bool]  # Only ever after a plan reported `theirs` and a person agreed.


class AgentExportPlan(TypedDict, total=False):
    """AgentExportPlan"""
    to: NotRequired[str]
    label: NotRequired[str]
    path: NotRequired[str]  # The exact file that would be written.
    text: NotRequired[str]  # Its rendered contents.
    exists: NotRequired[bool]
    status: NotRequired[Literal["new", "ours", "theirs"]]  # `theirs` means ChatPanel did not write it, or it has been edited since.
    fidelity: NotRequired["AgentFidelity"]


class AgentFidelity(TypedDict, total=False):
    """What survives a trip into a dialect, derived from what that dialect declares it can express."""
    dialect: NotRequired[str]
    lossless: NotRequired[bool]
    carried: NotRequired[List[str]]
    dropped: NotRequired[List[Dict[str, Any]]]


class Skill(TypedDict, total=False):
    """Skill"""
    id: str
    name: NotRequired[str]
    description: NotRequired[str]
    promptChars: NotRequired[int]
    prompt: NotRequired[str]  # Only on `GET /skills/{skillId}`.


class Transcription(TypedDict, total=False):
    """Transcription"""
    text: str
    task: NotRequired[Literal["transcribe"]]  # verbose_json only
    language: NotRequired[str]  # verbose_json only
    duration: NotRequired[float]  # Seconds of audio; verbose_json only.
    provider: NotRequired[Literal["embedded", "remote", "container"]]  # Who transcribed; verbose_json only.
    took_ms: NotRequired[int]
    segments: NotRequired[List[Dict[str, Any]]]  # verbose_json only.


class FusionList(TypedDict, total=False):
    """FusionList"""
    kinds: Dict[str, Dict[str, Any]]
    fusions: List[Dict[str, Any]]


class BrowserInfo(TypedDict, total=False):
    """BrowserInfo"""
    kind: Literal["chrome", "edge", "firefox", "brave", "opera", "chromium", "other"]
    version: NotRequired[str]


class LinkPairRequest(TypedDict, total=False):
    """LinkPairRequest"""
    kind: NotRequired[Literal["phone", "partner"]]  # Absent is a phone.
    name: NotRequired[str]  # A phone pairing — what the phone calls this computer.
    partner: NotRequired[Dict[str, Any]]
    scopes: NotRequired[Union[List[Literal["models", "chat", "agents", "files"]], str]]  # What the partner may reach: `models` (GET /v1/models), `chat` (POST /v1/chat/completions and /v1/messages to API models), `agents` (also the coding agents, as the owner's own turn runs them — the Coding Agents settings, the sandbox and the org policy decide what they may do, in the partner's own folder, and the owner answers their approval prompts; needs chat; 0.90.0+), `files` (its data, skills, subagents and instructions in that folder — /v1/link/files; needs agents; 0.92.0+). An array or a comma list; absent is models and chat.
    route: NotRequired[Literal["link", "relay", "tailscale", "cloudflare"]]  # The partner's one path. Absent is the gateway's own route.
    relay: NotRequired[str]  # The https relay for `route relay`.
    folder: NotRequired[str]  # Where the partner's agents work (with `agents`, 0.90.0+): an absolute path or ~/…; absent is ~/.chatpanel/partners/<name>. Never the disk or the home folder.
    confirm: NotRequired[bool]  # The owner saw the preview and said yes. Without it nothing is issued.


class LinkPartnerPreview(TypedDict, total=False):
    """LinkPartnerPreview"""
    partner: str
    scopes: List[str]
    agents: bool
    route: str
    host: str  # The one host the partner's server will connect to.
    folder: NotRequired[str]  # Where its agents will work (with agents).
    lines: List[str]  # The confirmation as the owner reads it.


class LinkPairResult(TypedDict, total=False):
    """LinkPairResult"""
    uri: NotRequired[str]  # A phone's QR text.
    svg: NotRequired[str]  # The QR as SVG.
    expiresAt: NotRequired[int]  # Epoch ms when the code stops working.
    room: NotRequired[str]  # The device id it pairs.
    confirmed: NotRequired[bool]  # Partner pairings — false is a preview only.
    preview: NotRequired["LinkPartnerPreview"]
    code: NotRequired[str]  # A partner's one-time `cplink1.` code — give it to the partner through a channel you trust.
    kind: NotRequired[str]
    partner: NotRequired[Dict[str, Any]]
    scopes: NotRequired[List[str]]
    route: NotRequired[str]
    host: NotRequired[str]


class LinkRouteRequest(TypedDict, total=False):
    """LinkRouteRequest"""
    route: Literal["link", "relay", "tailscale", "cloudflare"]
    url: NotRequired[str]  # The relay (relay) or this computer's tunnel address (tailscale
    fallback: NotRequired[bool]  # A tunnel route keeps ChatPanel Link as the phones' fallback unless false.


class RuntimePlugins(TypedDict, total=False):
    """RuntimePlugins"""
    ok: NotRequired[bool]
    engines: NotRequired[List[Dict[str, Any]]]
    refused: NotRequired[List[Dict[str, Any]]]


class TailscaleState(TypedDict, total=False):
    """TailscaleState"""
    state: Literal["missing", "stopped", "no-https", "ready", "serving"]
    address: NotRequired[Union[str, None]]  # This computer's https://…ts.net origin.
    tailnet: NotRequired[str]  # The tailnet's DNS name (never its owner's email).
    serving: NotRequired[bool]
    servingOther: NotRequired[str]  # Another target already on the Link path — setting up replaces it.
    why: NotRequired[str]  # What the person does about a state that is not ready.
    row: NotRequired[Dict[str, Any]]  # The Settings row every client draws (events tailscaleRow) — the words, and the one action to offer.


class LinkApproval(TypedDict, total=False):
    """LinkApproval"""
    id: str
    partner: str  # The partner whose agent asks.
    device: NotRequired[str]
    conversation: NotRequired[str]  # The partner's conversation (`partner.<device>.<thread>`), or the turn's own.
    title: str  # Who asks and what kind of action — "Atlas’s agent asks — run a command?"
    body: str  # The command
    tool: NotRequired[str]
    createdAt: int
    expiresAt: int  # When it becomes a no.


class LinkPartnerFile(TypedDict, total=False):
    """LinkPartnerFile"""
    path: str  # Relative to the partner's folder.
    size: int
    modifiedAt: NotRequired[int]


class LinkDevice(TypedDict, total=False):
    """LinkDevice"""
    id: str
    kind: NotRequired[Literal["phone", "partner"]]
    name: str
    pairedAt: NotRequired[Union[int, None]]
    lastSeen: NotRequired[Union[int, None]]
    online: NotRequired[bool]
    via: NotRequired[Union[str, None]]  # tunnel or relay, while online.
    partner: NotRequired[Dict[str, Any]]
    scopes: NotRequired[List[str]]
    route: NotRequired[Union[str, None]]  # A partner's route
    host: NotRequired[str]
    routeClosed: NotRequired[bool]  # A tunnel partner whose door shut when the gateway's route moved — pair it again to move it.
    folder: NotRequired[str]  # Where a partner's agents work (0.90.0+, with agents).
    staleRelay: NotRequired[str]
    tunnelNeedsRelink: NotRequired[bool]


class LinkStatus(TypedDict, total=False):
    """LinkStatus"""
    enabled: bool
    route: NotRequired[str]
    relay: NotRequired[Union[str, None]]
    tunnel: NotRequired[Union[str, None]]
    problem: NotRequired[str]
    routes: NotRequired[List[Dict[str, Any]]]
    setup: NotRequired[Dict[str, Any]]
    devices: List["LinkDevice"]
    pairing: NotRequired[Union[Dict[str, Any], None]]  # A phone code waiting to be scanned.
    partnerPairing: NotRequired[Union[Dict[str, Any], None]]  # A partner code waiting to be used.
    agentSessions: NotRequired[bool]


class BrowserStatus(TypedDict, total=False):
    """BrowserStatus"""
    connected: bool
    pending: int  # Calls waiting on the browser.
    waiting: NotRequired[bool]  # A browser holds the stream but has not announced yet.
    browser: NotRequired["BrowserInfo"]
    extension: NotRequired[str]  # The extension's version.
    spec: NotRequired[Dict[str, Any]]  # The page tool: { name, description, parameters } — hand it to a model as it is.
    system: NotRequired[str]  # The guidance that goes with the tool.
    actions: NotRequired[List[Dict[str, Any]]]  # The full specs behind the dispatcher (gateway 0.59.1+) — a hub lists each action with its own arguments.
    jobs: NotRequired[bool]  # The browser runs agent tasks' browsing (gateway 0.192.0+).


class BrowserCall(TypedDict, total=False):
    """BrowserCall"""
    action: str  # A page action: open_tab, navigate, read_page, inspect_page, fill_form, click_by_text, screenshot, describe…
    args: NotRequired[Dict[str, Any]]
    task: NotRequired[str]  # What the person asked for — shown to them when the browser asks to be used.
    timeoutMs: NotRequired[int]


class BrowserCallResult(TypedDict, total=False):
    """BrowserCallResult"""
    ok: bool
    result: Union[str, Dict[str, Any]]  # The page action's result — its text, or text with a screenshot.


class BrowserStreamEvent(TypedDict, total=False):
    """BrowserStreamEvent"""
    event: Literal["hello", "call", "cancel", "replaced"]
    session: NotRequired[str]  # On `hello`.
    version: NotRequired[str]  # On `hello` — the gateway's.
    id: NotRequired[str]  # On `call` and `cancel`.
    action: NotRequired[str]
    args: NotRequired[Dict[str, Any]]
    task: NotRequired[str]


class BrowserAnnounce(TypedDict, total=False):
    """BrowserAnnounce"""
    session: str
    browser: NotRequired["BrowserInfo"]
    extension: NotRequired[str]
    spec: Dict[str, Any]
    system: NotRequired[str]
    actions: NotRequired[List[Dict[str, Any]]]  # Optional — the full specs behind the dispatcher.
    jobs: NotRequired[bool]  # The browser also runs an agent task's browsing in a window of its own (gateway 0.192.0+). Those calls come only from the task host — POST /v1/browser/call refuses job_* actions.


class BrowserResult(TypedDict, total=False):
    """BrowserResult"""
    session: str
    id: str
    result: Union[str, Dict[str, Any]]


class McpServerSummary(TypedDict, total=False):
    """McpServerSummary"""
    id: str
    name: str
    transport: Literal["http", "stdio"]
    enabled: bool
    url: NotRequired[str]  # Origin and pathname only (query and credentials stripped).
    policyBlocked: NotRequired[bool]
    backoffUntil: NotRequired[int]
    lastError: NotRequired[str]
    oauth: NotRequired[Dict[str, Any]]


class McpServersResponse(TypedDict, total=False):
    """McpServersResponse"""
    ok: bool
    servers: List["McpServerSummary"]


class McpToolSpec(TypedDict, total=False):
    """McpToolSpec"""
    name: str  # Globally unique prefixed name (`mcp_<server>_<tool>`).
    rawName: str  # Native tool name advertised by the MCP server.
    server: str
    serverId: str
    description: NotRequired[str]
    inputSchema: NotRequired[Dict[str, Any]]
    annotations: NotRequired[Dict[str, Any]]


class McpToolsResponse(TypedDict, total=False):
    """McpToolsResponse"""
    ok: bool
    servers: List["McpServerSummary"]
    tools: List["McpToolSpec"]


class McpCallRequest(TypedDict, total=False):
    """McpCallRequest"""
    server: NotRequired[str]  # Optional server id
    tool: str  # Prefixed (`mcp_<server>_<tool>`) or raw server tool name.
    arguments: NotRequired[Dict[str, Any]]  # JSON arguments for the tool.


class McpCallResponse(TypedDict, total=False):
    """McpCallResponse"""
    ok: bool
    server: str
    serverId: str
    tool: str
    prefixedTool: NotRequired[str]
    text: str
    isError: NotRequired[bool]
    signIn: NotRequired[Dict[str, Any]]


class TeamQuorum(TypedDict, total=False):
    """Consensus configuration for quorum-pattern teams."""
    mode: NotRequired[Literal["majority", "unanimous", "judge"]]
    threshold: NotRequired[int]


class TeamLoop(TypedDict, total=False):
    """Bounded maker-checker critique loop settings."""
    maxRounds: NotRequired[int]
    targetRole: NotRequired[str]
    reviewerRole: NotRequired[str]


class TeamWorkspace(TypedDict, total=False):
    """Shared Knowledge Bases, Binders, and automatic output publishing settings for a team."""
    kbIds: NotRequired[List[str]]
    binderIds: NotRequired[List[str]]
    autoSaveNote: NotRequired[bool]
    outputBinderId: NotRequired[str]
    outputBinderTitle: NotRequired[str]


class TeamRoleContext(TypedDict, total=False):
    """Scoped Knowledge Bases and Binders attached to a specific role node."""
    kbIds: NotRequired[List[str]]
    binderIds: NotRequired[List[str]]


class TeamRole(TypedDict, total=False):
    """TeamRole"""
    id: str
    name: NotRequired[str]
    mode: NotRequired[Literal["model", "subagent", "recipe", "team"]]
    prefer: NotRequired[Literal["cheap", "balanced", "strong"]]
    model: NotRequired[str]
    agent: NotRequired[str]
    recipe: NotRequired[str]
    subteam: NotRequired[str]
    prompt: NotRequired[str]
    output: NotRequired[str]  # Concise expected deliverable handed off by this role.
    grants: NotRequired[List[str]]
    dependsOn: NotRequired[List[str]]
    listen: NotRequired[List[Literal["mention", "finding", "draft", "question", "decision", "revision_requested"]]]  # Board events that wake this role asynchronously (event-driven blackboard).
    maxRuns: NotRequired[int]
    context: NotRequired["TeamRoleContext"]


class TeamDefinition(TypedDict, total=False):
    """TeamDefinition"""
    name: str
    description: NotRequired[str]
    pattern: NotRequired[Literal["dag", "quorum", "event", "loop", "router", "hierarchy"]]  # Orchestration topology pattern.
    plan: NotRequired[Literal["fixed", "planner"]]
    merge: NotRequired[Literal["judge", "converge", "concat", "first"]]
    judge: NotRequired[str]
    quorum: NotRequired["TeamQuorum"]
    loop: NotRequired["TeamLoop"]
    workspace: NotRequired["TeamWorkspace"]
    roles: List["TeamRole"]
    budget: "AnyObject"
    enabled: NotRequired[bool]
    builtin: NotRequired[bool]
    createdAt: NotRequired[float]


class VerifyRequest(TypedDict, total=False):
    """VerifyRequest"""
    action: NotRequired[Literal["verify", "check_certificate"]]
    mode: NotRequired[Literal["off", "fast", "strict", "formal"]]
    summary: NotRequired[str]
    question: NotRequired[str]
    claims: NotRequired[List[Dict[str, Any]]]
    passages: NotRequired[List[Dict[str, Any]]]
    docs: NotRequired[List[Dict[str, Any]]]
    rules: NotRequired[List[Dict[str, Any]]]
    facts: NotRequired[List[Dict[str, Any]]]
    datalogRules: NotRequired[List[Dict[str, Any]]]
    bindings: NotRequired[Dict[str, Any]]
    kb: NotRequired[str]
    contextId: NotRequired[str]
    model: NotRequired[str]
    asOf: NotRequired[str]
    conformalAlpha: NotRequired[Literal[0.01, 0.05, 0.1]]
    layers: NotRequired[Dict[str, bool]]
    closedOrDenied: NotRequired[List[Dict[str, Any]]]
    hiddenRefs: NotRequired[List[Dict[str, Any]]]
    complete: NotRequired[bool]
    sign: NotRequired[bool]
    playground: NotRequired[bool]
    certificate: NotRequired["VerificationCertificate"]
    evidence: NotRequired[List[Dict[str, Any]]]


class VerificationCertificate(TypedDict, total=False):
    """VerificationCertificate"""
    version: int
    mode: NotRequired[Literal["off", "fast", "strict", "formal"]]
    verdict: Literal["verified", "provisional", "issues_found", "unverified", "skipped"]
    completeness: Literal["complete", "bounded", "partial"]
    manifestHash: NotRequired[str]
    merkleRoot: NotRequired[str]
    queryHash: NotRequired[str]
    counts: NotRequired[Dict[str, int]]
    scope: NotRequired[Dict[str, Any]]
    standing: NotRequired[Dict[str, Any]]
    nonInterference: NotRequired[Dict[str, Any]]
    issuedAt: NotRequired[int]
    signature: NotRequired[Dict[str, Any]]


class VerifyResponse(TypedDict, total=False):
    """VerifyResponse"""
    ok: NotRequired[bool]
    mode: NotRequired[Literal["off", "fast", "strict", "formal"]]
    summary: NotRequired[str]
    claims: NotRequired[List[Dict[str, Any]]]
    conflicts: NotRequired[List[Dict[str, Any]]]
    evidence: NotRequired[List[Dict[str, Any]]]
    smtLib2: NotRequired[str]
    certificate: NotRequired["VerificationCertificate"]
    note: NotRequired[str]
    quotaExceeded: NotRequired[bool]
    quota: NotRequired[Dict[str, Any]]
    signature: NotRequired[Dict[str, Any]]
    drift: NotRequired[Dict[str, Any]]
    valid: NotRequired[bool]


class VerifyUsageResponse(TypedDict, total=False):
    """VerifyUsageResponse"""
    ok: bool
    plan: Literal["free", "pro", "team"]
    usage: Dict[str, Any]
    quota: Dict[str, Any]
    config: Dict[str, Any]


class VerifyPresetsResponse(TypedDict, total=False):
    """VerifyPresetsResponse"""
    ok: bool
    presets: List[Dict[str, Any]]


