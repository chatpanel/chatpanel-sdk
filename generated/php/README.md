# chatpanel-sdk

The ChatPanel gateway runs on the user's machine (loopback only, port 4320 by default). It
redacts personal data before a model sees it, routes model traffic, and holds the user's
searchable history, durable memory, shared preferences and the team/project run boards.

**It only answers on loopback.** A client on another host cannot reach it; an SDK refuses a
non-loopback base URL unless the integrator opts in and uses TLS.

**Two trust levels.** The `/v1` data plane is open to any local process — that is the
product. Writes that change what every client sees (remember, forget, ingest) and anything
admin-shaped require the per-install token the gateway writes to
`~/.chatpanel/gateway-token` (mode 0600), or a copy obtained by pairing (`POST /pair` with
a one-time code from `chatpanel-gateway pair`). `POST /whoami` says which trust you have.

**Errors** are `{ error: { message, type } }` (or `{ error: \"text\" }` on the oldest routes)
with the HTTP status. `type` is a stable machine word: `not_found`, `invalid_request`,
`unknown_endpoint`, `unavailable`, `bridge_unreachable`, `no_bridge`, `redact_error`,
`search_error`, `memory_error`, `team_error`, `ingest_error`, `prefs_error`,
`sources_mine_only`.

**Sources (gateway 0.245.0+).** The person chooses whose information an answer is grounded
in: `mine-only` (\"My material only\"), `mine-first` (the default) or `web-first`. Under
`mine-only` this gateway reaches nothing online for a request: the search, the reader, a
video named by its address and the Context API's web sources are closed, whichever route
the request came by, while the person's knowledge bases, history and memory still answer.
A closed route answers **403** `{ error: { type: 'sources_mine_only', code:
'sources-mine-only', message } }` — the same answer whatever was asked, naming neither the
query nor the address. The mode of one request is the person's setting, or what
`X-ChatPanel-Sources` asks for (see that header for who is believed).


For more information, please visit [https://chatpanel.net](https://chatpanel.net).

## Installation & Usage

### Requirements

PHP 8.1 and later.

### Composer

To install the bindings via [Composer](https://getcomposer.org/), add the following to `composer.json`:

```json
{
  "repositories": [
    {
      "type": "vcs",
      "url": "https://github.com/chatpanel/chatpanel-sdk.git"
    }
  ],
  "require": {
    "chatpanel/chatpanel-sdk": "*@dev"
  }
}
```

Then run `composer install`

### Manual Installation

Download the files and include `autoload.php`:

```php
<?php
require_once('/path/to/chatpanel-sdk/vendor/autoload.php');
```

## Getting Started

Please follow the [installation procedure](#installation--usage) and then run the following:

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');



// Configure API key authorization: tokenHeader
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKey('X-ChatPanel-Token', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-ChatPanel-Token', 'Bearer');

// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\A2aApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->a2aAgents();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling A2aApi->a2aAgents: ', $e->getMessage(), PHP_EOL;
}

```

## API Endpoints

All URIs are relative to *http://127.0.0.1:4320*

Class | Method | HTTP request | Description
------------ | ------------- | ------------- | -------------
*A2aApi* | [**a2aAgents**](docs/Api/A2aApi.md#a2aagents) | **GET** /a2a/agents | Every remote agent this gateway has spoken to.
*A2aApi* | [**a2aCard**](docs/Api/A2aApi.md#a2acard) | **POST** /a2a/card | Fetch a remote agent&#39;s card, revalidating the one already held.
*A2aApi* | [**a2aMessage**](docs/Api/A2aApi.md#a2amessage) | **POST** /a2a/message | Send a message to a remote agent and wait for the answer.
*A2aApi* | [**a2aStream**](docs/Api/A2aApi.md#a2astream) | **POST** /a2a/message/stream | Send a message and stream the answer as it is produced.
*A2aApi* | [**a2aTask**](docs/Api/A2aApi.md#a2atask) | **POST** /a2a/task | Poll or cancel a task on a remote agent.
*AgentsApi* | [**agentsExportDef**](docs/Api/AgentsApi.md#agentsexportdef) | **POST** /agent-defs/export | Write an agent definition into another tool&#39;s folder.
*AgentsApi* | [**agentsExportPlan**](docs/Api/AgentsApi.md#agentsexportplan) | **POST** /agent-defs/export-plan | What an export would write, and what the target cannot carry — without writing it.
*AgentsApi* | [**agentsGetDef**](docs/Api/AgentsApi.md#agentsgetdef) | **GET** /agent-defs/{agentId} | One agent definition, prompt included.
*AgentsApi* | [**agentsListDefs**](docs/Api/AgentsApi.md#agentslistdefs) | **GET** /agent-defs | The agent definitions on this machine, from every tool that writes one.
*AgentsApi* | [**agentsRate**](docs/Api/AgentsApi.md#agentsrate) | **POST** /v1/agents/{agentId}/scorecard | A person rates the agent&#39;s work on a run, task or job.
*AgentsApi* | [**agentsScorecard**](docs/Api/AgentsApi.md#agentsscorecard) | **GET** /v1/agents/{agentId}/scorecard | One agent&#39;s attested scorecard.
*AgentsApi* | [**agentsScorecards**](docs/Api/AgentsApi.md#agentsscorecards) | **GET** /v1/agents/scorecards | Every agent&#39;s scorecard.
*AudioApi* | [**audioSpeech**](docs/Api/AudioApi.md#audiospeech) | **POST** /v1/audio/speech | Text to speech (OpenAI-compatible) — a WAV back.
*AudioApi* | [**audioTranscribe**](docs/Api/AudioApi.md#audiotranscribe) | **POST** /v1/audio/transcriptions | Transcribe an audio file (OpenAI-compatible).
*AudioApi* | [**voiceEmbed**](docs/Api/AudioApi.md#voiceembed) | **POST** /v1/voice/embed | A voice clip&#39;s speaker fingerprint — for a client that enrols and matches its own voice print.
*BrowserApi* | [**browserAnnounce**](docs/Api/BrowserApi.md#browserannounce) | **POST** /v1/browser/announce | The browser says what it offers — its page tool spec and guidance.
*BrowserApi* | [**browserCall**](docs/Api/BrowserApi.md#browsercall) | **POST** /v1/browser/call | Run one page action in the person&#39;s browser and wait for its result.
*BrowserApi* | [**browserResult**](docs/Api/BrowserApi.md#browserresult) | **POST** /v1/browser/result | The browser answers a call it ran. Only the session the call went to may answer it.
*BrowserApi* | [**browserStatus**](docs/Api/BrowserApi.md#browserstatus) | **GET** /v1/browser | Is a browser connected, which one, and the page tool it offers.
*BrowserApi* | [**browserStream**](docs/Api/BrowserApi.md#browserstream) | **GET** /v1/browser/stream | The browser&#39;s end — &#x60;hello&#x60; with its session, then a &#x60;call&#x60; frame per action to run.
*CapabilitiesApi* | [**capabilitiesDecide**](docs/Api/CapabilitiesApi.md#capabilitiesdecide) | **POST** /v1/decide | Typed decisions over a text — a choice, a score or a yes/no, each with a probability.
*CapabilitiesApi* | [**capabilitiesDeleteKeptAudio**](docs/Api/CapabilitiesApi.md#capabilitiesdeletekeptaudio) | **DELETE** /v1/stt/kept | Delete all the kept audio.
*CapabilitiesApi* | [**capabilitiesDetect**](docs/Api/CapabilitiesApi.md#capabilitiesdetect) | **POST** /v1/detect | Find entities in text — the model&#39;s own labels, with offsets and scores.
*CapabilitiesApi* | [**capabilitiesDictationEdit**](docs/Api/CapabilitiesApi.md#capabilitiesdictationedit) | **POST** /v1/dictation/edit | What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.
*CapabilitiesApi* | [**capabilitiesDictationEditStatus**](docs/Api/CapabilitiesApi.md#capabilitiesdictationeditstatus) | **GET** /v1/dictation/edit | Whether spoken edits work right now — for a settings page to say plainly.
*CapabilitiesApi* | [**capabilitiesEmbed**](docs/Api/CapabilitiesApi.md#capabilitiesembed) | **POST** /v1/embeddings | One unit vector per input — OpenAI-shaped embeddings, in the gateway&#39;s own process by default.
*CapabilitiesApi* | [**capabilitiesForgetKeptAudio**](docs/Api/CapabilitiesApi.md#capabilitiesforgetkeptaudio) | **POST** /v1/stt/kept/forget | Delete the audio kept of these meetings.
*CapabilitiesApi* | [**capabilitiesKeptAudio**](docs/Api/CapabilitiesApi.md#capabilitieskeptaudio) | **GET** /v1/stt/kept | The audio the person chose to keep — how much, and where.
*CapabilitiesApi* | [**capabilitiesList**](docs/Api/CapabilitiesApi.md#capabilitieslist) | **GET** /v1/capabilities | What this provider can do — which capabilities, models, measured cost and runtime state.
*CapabilitiesApi* | [**capabilitiesRerank**](docs/Api/CapabilitiesApi.md#capabilitiesrerank) | **POST** /v1/rerank | Order documents by relevance to a query — a cross-encoder, no language model.
*ChatApi* | [**chatCompletions**](docs/Api/ChatApi.md#chatcompletions) | **POST** /v1/chat/completions | One chat turn through the gateway (OpenAI-compatible).
*ContextApi* | [**contextConfigureProviders**](docs/Api/ContextApi.md#contextconfigureproviders) | **POST** /v1/context/providers | Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.
*ContextApi* | [**contextProfiles**](docs/Api/ContextApi.md#contextprofiles) | **GET** /v1/context/profiles | The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key.
*ContextApi* | [**contextProviders**](docs/Api/ContextApi.md#contextproviders) | **GET** /v1/context/providers | The providers a context search can name — built in and configured — and how each is (never a key or a token).
*ContextApi* | [**contextSearch**](docs/Api/ContextApi.md#contextsearch) | **POST** /v1/context | One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.
*ContextApi* | [**contextSyncBucket**](docs/Api/ContextApi.md#contextsyncbucket) | **POST** /v1/context/providers/{id}/sync | Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.
*ContextApi* | [**contextTestProvider**](docs/Api/ContextApi.md#contexttestprovider) | **POST** /v1/context/providers/{id}/test | One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word.
*ContextApi* | [**contextUploadToBucket**](docs/Api/ContextApi.md#contextuploadtobucket) | **POST** /v1/context/providers/{id}/upload | Put a document into a team bucket under its prefix (then a builder indexes it).
*ContextsApi* | [**contextsCreate**](docs/Api/ContextsApi.md#contextscreate) | **POST** /v1/contexts | Make a context.
*ContextsApi* | [**contextsEdit**](docs/Api/ContextsApi.md#contextsedit) | **PATCH** /v1/contexts/{contextId} | Rename a context, or change its colour, what it is about or its keywords.
*ContextsApi* | [**contextsGet**](docs/Api/ContextsApi.md#contextsget) | **GET** /v1/contexts/{contextId} | A context and what it holds — each item by id, kind and title, never its body.
*ContextsApi* | [**contextsItems**](docs/Api/ContextsApi.md#contextsitems) | **POST** /v1/contexts/{contextId}/items | Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.
*ContextsApi* | [**contextsList**](docs/Api/ContextsApi.md#contextslist) | **GET** /v1/contexts | The person&#39;s contexts — what their chats, notes and meetings are about — with what each holds.
*ContextsApi* | [**contextsPeople**](docs/Api/ContextsApi.md#contextspeople) | **POST** /v1/contexts/{contextId}/people | Share a context with people or groups by role, or take them off (null). Needs the manage role.
*ContextsApi* | [**contextsRemove**](docs/Api/ContextsApi.md#contextsremove) | **DELETE** /v1/contexts/{contextId} | Delete a context. Its chats, notes and meetings stay.
*ContextsApi* | [**contextsResources**](docs/Api/ContextsApi.md#contextsresources) | **POST** /v1/contexts/{contextId}/resources | Add or take out members and refs in one typed list — the industry&#39;s &#x60;resources&#x60; (a Copilot Space&#39;s, an Anthropic session&#39;s).
*ContextsApi* | [**contextsScope**](docs/Api/ContextsApi.md#contextsscope) | **GET** /v1/contexts/{contextId}/scope | What a turn inside a context searches (its item ids) and the one line it is told.
*ContextsApi* | [**contextsSuggest**](docs/Api/ContextsApi.md#contextssuggest) | **POST** /v1/contexts/suggest | Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.
*ContextsApi* | [**contextsTurn**](docs/Api/ContextsApi.md#contextsturn) | **GET** /v1/contexts/turn | What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders&#39; instructions, the knowledge bases its refs bring, the tools it narrows to.
*DestinationsApi* | [**destinationsAdd**](docs/Api/DestinationsApi.md#destinationsadd) | **POST** /v1/destinations | Add one destination. A name already in use is refused (409), never overwritten.
*DestinationsApi* | [**destinationsDelete**](docs/Api/DestinationsApi.md#destinationsdelete) | **DELETE** /v1/destinations/{id} | Remove one destination.
*DestinationsApi* | [**destinationsGet**](docs/Api/DestinationsApi.md#destinationsget) | **GET** /v1/destinations/{id} | One destination. Never a key.
*DestinationsApi* | [**destinationsList**](docs/Api/DestinationsApi.md#destinationslist) | **GET** /v1/destinations | The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key.
*DestinationsApi* | [**destinationsUpdate**](docs/Api/DestinationsApi.md#destinationsupdate) | **PUT** /v1/destinations/{id} | Change one destination; an &#x60;id&#x60; in the body different from the path renames it.
*EnginesApi* | [**enginesAppendEntry**](docs/Api/EnginesApi.md#enginesappendentry) | **POST** /v1/engines/{engineKey}/entries | Append a ledger entry for an engine.
*EnginesApi* | [**enginesCard**](docs/Api/EnginesApi.md#enginescard) | **GET** /v1/engines/{engineKey}/card | One engine&#39;s card, optionally with entries.
*EnginesApi* | [**enginesList**](docs/Api/EnginesApi.md#engineslist) | **GET** /v1/engines | Every engine&#39;s card.
*EventsApi* | [**eventsCursor**](docs/Api/EventsApi.md#eventscursor) | **GET** /v1/events/cursor | The gateway&#39;s highest &#x60;seq&#x60; per host — what a client asks for before it pushes.
*EventsApi* | [**eventsDelete**](docs/Api/EventsApi.md#eventsdelete) | **DELETE** /v1/events | Delete one host&#39;s slice of the merged log, or the whole log — only with &#x60;force&#x3D;1&#x60;.
*EventsApi* | [**eventsPush**](docs/Api/EventsApi.md#eventspush) | **POST** /v1/events | Push a batch of this client&#39;s durable log as CloudEvents; each event is appended once, each refusal is named.
*EventsApi* | [**eventsSince**](docs/Api/EventsApi.md#eventssince) | **GET** /v1/events | The merged log above a cursor — host by host in &#x60;seq&#x60; order, as CloudEvents, paged.
*EventsApi* | [**eventsStats**](docs/Api/EventsApi.md#eventsstats) | **GET** /v1/events/stats | What the merged log measures — bytes and events per turn, per surface, per host and per day; the dedup hit-rate; tool calls; a year projected against the cap.
*EventsApi* | [**eventsStream**](docs/Api/EventsApi.md#eventsstream) | **GET** /v1/events/stream | Tail the merged log — &#x60;hello&#x60; once, then a &#x60;cloudevent&#x60; frame per appended event; with &#x60;cursor&#x60;, the backlog above it first.
*FusionsApi* | [**fusionsList**](docs/Api/FusionsApi.md#fusionslist) | **GET** /v1/fusions | Several models as one — the fusions this gateway has.
*GatewayApi* | [**gatewayAudit**](docs/Api/GatewayApi.md#gatewayaudit) | **GET** /audit | The egress audit — which hosts this gateway has contacted and which its config allows.
*GatewayApi* | [**gatewayHealth**](docs/Api/GatewayApi.md#gatewayhealth) | **GET** /health | Liveness, version and capabilities.
*GatewayApi* | [**gatewayPair**](docs/Api/GatewayApi.md#gatewaypair) | **POST** /pair | Exchange a pairing code for the gateway token.
*GatewayApi* | [**gatewayPairCode**](docs/Api/GatewayApi.md#gatewaypaircode) | **POST** /pair/code | Mint a one-time pairing code (5 minutes, one use, 5 attempts).
*GatewayApi* | [**gatewayWhoami**](docs/Api/GatewayApi.md#gatewaywhoami) | **POST** /whoami | What the gateway makes of this caller.
*HistoryApi* | [**historyFacets**](docs/Api/HistoryApi.md#historyfacets) | **GET** /v1/history/facets | One meeting, chat or note&#39;s facets and its guide.
*HistoryApi* | [**historyGet**](docs/Api/HistoryApi.md#historyget) | **GET** /v1/history/get | One full warm record, optionally paged by characters.
*HistoryApi* | [**historyIndexSweep**](docs/Api/HistoryApi.md#historyindexsweep) | **POST** /v1/index/sweep | Find (and with &#x60;apply&#x60;, remove) index entries whose source is gone.
*HistoryApi* | [**historyIngest**](docs/Api/HistoryApi.md#historyingest) | **POST** /v1/history/ingest | Push flattened (lossy) records into the warm index.
*HistoryApi* | [**historyLinks**](docs/Api/HistoryApi.md#historylinks) | **GET** /v1/history/links | Which records are about the same thing, and the named groups they make.
*HistoryApi* | [**historyList**](docs/Api/HistoryApi.md#historylist) | **GET** /v1/history/list | A page of the warm index — metadata only, no bodies.
*HistoryApi* | [**historyPutRecords**](docs/Api/HistoryApi.md#historyputrecords) | **PUT** /v1/history/records | Push whole records; the gateway derives the searchable text itself.
*HistoryApi* | [**historyRecords**](docs/Api/HistoryApi.md#historyrecords) | **GET** /v1/history/records | WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.
*HistoryApi* | [**historyRelated**](docs/Api/HistoryApi.md#historyrelated) | **GET** /v1/history/related | The records about the same thing as one record, then leads.
*HistoryApi* | [**historyResearch**](docs/Api/HistoryApi.md#historyresearch) | **POST** /v1/research | A question about the person&#39;s own data, researched over the whole store.
*HistoryApi* | [**historySearch**](docs/Api/HistoryApi.md#historysearch) | **POST** /v1/history/search | One keyword query over the warm index.
*HistoryApi* | [**historySmartSearch**](docs/Api/HistoryApi.md#historysmartsearch) | **POST** /v1/history/smart-search | Several phrasings at once, rank-fused; briefs lead.
*HistoryApi* | [**historyStatus**](docs/Api/HistoryApi.md#historystatus) | **GET** /v1/history/status | Size and freshness of the warm index (and the lossless tier from 0.10.0).
*HistoryApi* | [**historyStream**](docs/Api/HistoryApi.md#historystream) | **GET** /v1/history/stream | Live record changes — &#x60;hello&#x60; once, then a &#x60;records&#x60; event per change.
*KnowledgeApi* | [**knowledgeAccess**](docs/Api/KnowledgeApi.md#knowledgeaccess) | **GET** /v1/kb/{id}/access | Who may use a base — every agent, or the ones named.
*KnowledgeApi* | [**knowledgeAdd**](docs/Api/KnowledgeApi.md#knowledgeadd) | **POST** /v1/kb/{id}/documents | Add a document — bytes, a path on this machine, a URL, or text — and index it.
*KnowledgeApi* | [**knowledgeCatalog**](docs/Api/KnowledgeApi.md#knowledgecatalog) | **GET** /v1/kb/{id}/catalog | The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.
*KnowledgeApi* | [**knowledgeChanges**](docs/Api/KnowledgeApi.md#knowledgechanges) | **POST** /v1/kb/{id}/changes | What is new in a base since a day — the statements that changed — and which fields to ask again.
*KnowledgeApi* | [**knowledgeCreate**](docs/Api/KnowledgeApi.md#knowledgecreate) | **POST** /v1/kb | Create a knowledge base (or return the one with that id).
*KnowledgeApi* | [**knowledgeDelete**](docs/Api/KnowledgeApi.md#knowledgedelete) | **DELETE** /v1/kb/{id} | Delete a base and its folder.
*KnowledgeApi* | [**knowledgeDocuments**](docs/Api/KnowledgeApi.md#knowledgedocuments) | **GET** /v1/kb/{id}/documents | The documents in a base.
*KnowledgeApi* | [**knowledgeEmbed**](docs/Api/KnowledgeApi.md#knowledgeembed) | **POST** /v1/kb/{id}/embed | Embed every passage that has no vector yet, and say where the embedder stands.
*KnowledgeApi* | [**knowledgeExtract**](docs/Api/KnowledgeApi.md#knowledgeextract) | **POST** /v1/kb/{id}/extract | A JSON Schema filled from a base — every value with the words that state it and where they are.
*KnowledgeApi* | [**knowledgeGraph**](docs/Api/KnowledgeApi.md#knowledgegraph) | **POST** /v1/kb/{id}/graph | Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward &#x60;query&#x60;), its neighbours up to &#x60;hops&#x60; away — or the path between two.
*KnowledgeApi* | [**knowledgeInstructions**](docs/Api/KnowledgeApi.md#knowledgeinstructions) | **GET** /v1/kb/{id}/instructions | How a model should answer from a base — its administrator&#39;s instructions, or null.
*KnowledgeApi* | [**knowledgeItems**](docs/Api/KnowledgeApi.md#knowledgeitems) | **GET** /v1/kb/{id}/items | Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.
*KnowledgeApi* | [**knowledgeList**](docs/Api/KnowledgeApi.md#knowledgelist) | **GET** /v1/kb | The knowledge bases on this machine.
*KnowledgeApi* | [**knowledgeMark**](docs/Api/KnowledgeApi.md#knowledgemark) | **POST** /v1/kb/{id}/marks | Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.
*KnowledgeApi* | [**knowledgeNote**](docs/Api/KnowledgeApi.md#knowledgenote) | **POST** /v1/kb/{id}/notes | File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.
*KnowledgeApi* | [**knowledgeNoteStatus**](docs/Api/KnowledgeApi.md#knowledgenotestatus) | **POST** /v1/kb/{id}/notes/{note} | Accept a proposed note, withdraw it to proposed, or remove it.
*KnowledgeApi* | [**knowledgeNotes**](docs/Api/KnowledgeApi.md#knowledgenotes) | **GET** /v1/kb/{id}/notes | The notes filed into a base.
*KnowledgeApi* | [**knowledgeOutline**](docs/Api/KnowledgeApi.md#knowledgeoutline) | **GET** /v1/kb/{id}/outline | The table of contents a document&#39;s headings imply — every section once, with where it starts.
*KnowledgeApi* | [**knowledgePage**](docs/Api/KnowledgeApi.md#knowledgepage) | **GET** /v1/kb/{id}/documents/{doc} | One page of a document, from the index.
*KnowledgeApi* | [**knowledgePages**](docs/Api/KnowledgeApi.md#knowledgepages) | **GET** /v1/kb/{id}/pages | One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.
*KnowledgeApi* | [**knowledgePassage**](docs/Api/KnowledgeApi.md#knowledgepassage) | **GET** /v1/kb/{id}/passages/{passage} | One passage by id, with its citation.
*KnowledgeApi* | [**knowledgePictures**](docs/Api/KnowledgeApi.md#knowledgepictures) | **POST** /v1/kb/{id}/pictures | The pictures in a base&#39;s PDFs read by a model that sees, checked and added to what a search finds.
*KnowledgeApi* | [**knowledgePolicy**](docs/Api/KnowledgeApi.md#knowledgepolicy) | **GET** /v1/kb/{id}/policy | Which documents this base is read from, and the order of authority among them.
*KnowledgeApi* | [**knowledgeRemoveDocument**](docs/Api/KnowledgeApi.md#knowledgeremovedocument) | **DELETE** /v1/kb/{id}/documents/{doc} | Remove a document, its passages and vectors (notes keep their text and lose the cite).
*KnowledgeApi* | [**knowledgeRename**](docs/Api/KnowledgeApi.md#knowledgerename) | **POST** /v1/kb/{id}/name | Rename a base — the owner&#39;s act (this gateway&#39;s token).
*KnowledgeApi* | [**knowledgeReport**](docs/Api/KnowledgeApi.md#knowledgereport) | **GET** /v1/kb/{id}/report | The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.
*KnowledgeApi* | [**knowledgeResearch**](docs/Api/KnowledgeApi.md#knowledgeresearch) | **POST** /v1/kb/{id}/research | The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.
*KnowledgeApi* | [**knowledgeReveal**](docs/Api/KnowledgeApi.md#knowledgereveal) | **POST** /v1/kb/{id}/reveal | Show a document, a kept folder or the base&#39;s own folder in the file manager of the computer the gateway runs on.
*KnowledgeApi* | [**knowledgeScore**](docs/Api/KnowledgeApi.md#knowledgescore) | **POST** /v1/kb/{id}/score | Score an extraction against known answers, and name the stage that lost each one.
*KnowledgeApi* | [**knowledgeSearch**](docs/Api/KnowledgeApi.md#knowledgesearch) | **POST** /v1/kb/{id}/search | The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.
*KnowledgeApi* | [**knowledgeSetAccess**](docs/Api/KnowledgeApi.md#knowledgesetaccess) | **POST** /v1/kb/{id}/access | Grant a base to every agent or to the ones named — the owner&#39;s act.
*KnowledgeApi* | [**knowledgeSetCatalog**](docs/Api/KnowledgeApi.md#knowledgesetcatalog) | **POST** /v1/kb/{id}/catalog | Keep a field catalog with the base; an empty object clears it.
*KnowledgeApi* | [**knowledgeSetInstructions**](docs/Api/KnowledgeApi.md#knowledgesetinstructions) | **POST** /v1/kb/{id}/instructions | Set a base&#39;s instructions — the administrator&#39;s act (this gateway&#39;s token).
*KnowledgeApi* | [**knowledgeSetPolicy**](docs/Api/KnowledgeApi.md#knowledgesetpolicy) | **POST** /v1/kb/{id}/policy | Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.
*KnowledgeApi* | [**knowledgeSetSight**](docs/Api/KnowledgeApi.md#knowledgesetsight) | **POST** /v1/kb/{id}/sight | Name the model that looks at a base&#39;s pages.
*KnowledgeApi* | [**knowledgeSight**](docs/Api/KnowledgeApi.md#knowledgesight) | **GET** /v1/kb/{id}/sight | Which model looks at a base&#39;s pages, and how many still wait for it.
*KnowledgeApi* | [**knowledgeStatus**](docs/Api/KnowledgeApi.md#knowledgestatus) | **GET** /v1/kb/{id} | What a base holds — its documents, passages, notes, vectors, entities and connections.
*KnowledgeApi* | [**knowledgeSync**](docs/Api/KnowledgeApi.md#knowledgesync) | **POST** /v1/kb/{id}/sync | Keep a folder in a base — read only what is new or changed, drop what is gone.
*KnowledgeApi* | [**knowledgeVersions**](docs/Api/KnowledgeApi.md#knowledgeversions) | **GET** /v1/kb/{id}/versions | The documents that are published again and again, each with its versions and which one holds.
*KnowledgeApi* | [**knowledgeWholeGraph**](docs/Api/KnowledgeApi.md#knowledgewholegraph) | **GET** /v1/kb/{id}/graph | The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.
*LinkApi* | [**linkAnswerApproval**](docs/Api/LinkApi.md#linkanswerapproval) | **POST** /v1/link/approvals/{approvalId} | The owner&#39;s answer — once, this action for the rest of the conversation, everything in it, or no.
*LinkApi* | [**linkApprovals**](docs/Api/LinkApi.md#linkapprovals) | **GET** /v1/link/approvals | What partners&#39; agents are waiting on the owner for — each request a partner&#39;s coding agent made that the owner&#39;s settings do not already allow.
*LinkApi* | [**linkApprovalsStream**](docs/Api/LinkApi.md#linkapprovalsstream) | **GET** /v1/link/approvals/stream | The waiting requests as they change — one &#x60;approvals&#x60; event with the whole list on each change, and at connect.
*LinkApi* | [**linkDeleteFile**](docs/Api/LinkApi.md#linkdeletefile) | **DELETE** /v1/link/files/{path} | Remove a file from the partner&#39;s folder (never a folder).
*LinkApi* | [**linkListFiles**](docs/Api/LinkApi.md#linklistfiles) | **GET** /v1/link/files | A partner&#39;s own folder, from its side — every file it may hold there, with size and last change.
*LinkApi* | [**linkPair**](docs/Api/LinkApi.md#linkpair) | **POST** /v1/link/pair | Start a pairing — a phone&#39;s QR, or (with &#x60;kind partner&#x60;) a partner server&#39;s one-time code, shown and confirmed first.
*LinkApi* | [**linkReadFile**](docs/Api/LinkApi.md#linkreadfile) | **GET** /v1/link/files/{path} | Read back a file from the partner&#39;s folder — what its agents wrote there.
*LinkApi* | [**linkRemoveDevice**](docs/Api/LinkApi.md#linkremovedevice) | **DELETE** /v1/link/devices/{deviceId} | Remove a paired device now — its relay room, its key and its open connection.
*LinkApi* | [**linkRoute**](docs/Api/LinkApi.md#linkroute) | **POST** /v1/link/route | How devices reach this computer — ChatPanel Link, the person&#39;s own relay, Tailscale or Cloudflare Tunnel.
*LinkApi* | [**linkStatus**](docs/Api/LinkApi.md#linkstatus) | **GET** /v1/link | The Link route and every paired device — phones and partner servers — with what each may reach.
*LinkApi* | [**linkTailscale**](docs/Api/LinkApi.md#linktailscale) | **GET** /v1/link/tailscale | Where this computer stands on its tailnet — what Settings shows beside the Tailscale route.
*LinkApi* | [**linkTailscaleSetup**](docs/Api/LinkApi.md#linktailscalesetup) | **POST** /v1/link/tailscale | Set Tailscale up as the route in one call, or take it back.
*LinkApi* | [**linkWriteFile**](docs/Api/LinkApi.md#linkwritefile) | **PUT** /v1/link/files/{path} | Put a file in the partner&#39;s folder — its data, a skill, a subagent or instructions.
*MemoryApi* | [**memoryForget**](docs/Api/MemoryApi.md#memoryforget) | **POST** /v1/memory/forget | Forget memories matching an id or words.
*MemoryApi* | [**memoryList**](docs/Api/MemoryApi.md#memorylist) | **GET** /v1/memory/list | Every memory.
*MemoryApi* | [**memoryRecall**](docs/Api/MemoryApi.md#memoryrecall) | **POST** /v1/memory/recall | The memories relevant to a text, and a prompt block that carries them.
*MemoryApi* | [**memoryRemember**](docs/Api/MemoryApi.md#memoryremember) | **POST** /v1/memory/remember | Save a durable fact. Never anonymous — &#x60;source&#x60; is recorded.
*MemoryApi* | [**memorySync**](docs/Api/MemoryApi.md#memorysync) | **POST** /v1/memory/sync | Two-way merge in one round trip — push what you have, receive the full set.
*ModelsApi* | [**modelsList**](docs/Api/ModelsApi.md#modelslist) | **GET** /v1/models | Every model the gateway can route to.
*PrefsApi* | [**prefsDelete**](docs/Api/PrefsApi.md#prefsdelete) | **DELETE** /v1/prefs | Remove one section.
*PrefsApi* | [**prefsEvents**](docs/Api/PrefsApi.md#prefsevents) | **GET** /v1/prefs/events | Live — which sections another client wrote.
*PrefsApi* | [**prefsExportSettings**](docs/Api/PrefsApi.md#prefsexportsettings) | **GET** /v1/settings/export | Every setting and key, to move to a new machine.
*PrefsApi* | [**prefsGet**](docs/Api/PrefsApi.md#prefsget) | **GET** /v1/prefs | The shared sections, or only their stamps.
*PrefsApi* | [**prefsImportSettings**](docs/Api/PrefsApi.md#prefsimportsettings) | **POST** /v1/settings/import | Put an export from another machine back.
*PrefsApi* | [**prefsPut**](docs/Api/PrefsApi.md#prefsput) | **POST** /v1/prefs | Write sections; per-section last-writer-wins by stamp.
*ProjectsApi* | [**projectsAppendEvents**](docs/Api/ProjectsApi.md#projectsappendevents) | **POST** /v1/projects/{projectId}/events | The executive loop appends (status, run.linked, run.spent, decision, report).
*ProjectsApi* | [**projectsApplications**](docs/Api/ProjectsApi.md#projectsapplications) | **GET** /v1/projects/{projectId}/jobs/{jobId}/applications | The pool applies at once; &#x60;prompt&#x60; is the evaluator&#39;s, for a structured call.
*ProjectsApi* | [**projectsCreate**](docs/Api/ProjectsApi.md#projectscreate) | **POST** /v1/projects | Open a record (idempotent) or update the page.
*ProjectsApi* | [**projectsDelete**](docs/Api/ProjectsApi.md#projectsdelete) | **DELETE** /v1/projects/{projectId} | Remove a project record.
*ProjectsApi* | [**projectsEvents**](docs/Api/ProjectsApi.md#projectsevents) | **GET** /v1/projects/{projectId}/events | Tail a project — hello, replay, then live.
*ProjectsApi* | [**projectsGet**](docs/Api/ProjectsApi.md#projectsget) | **GET** /v1/projects/{projectId} | The record — jobs, runs, spend, decisions, report.
*ProjectsApi* | [**projectsJobBoard**](docs/Api/ProjectsApi.md#projectsjobboard) | **GET** /v1/projects/jobs | Every open posting across projects.
*ProjectsApi* | [**projectsList**](docs/Api/ProjectsApi.md#projectslist) | **GET** /v1/projects | Projects, newest activity first, jobs counted.
*ProjectsApi* | [**projectsPatchJob**](docs/Api/ProjectsApi.md#projectspatchjob) | **POST** /v1/projects/{projectId}/jobs/{jobId} | Move a job along its state machine.
*ProjectsApi* | [**projectsPostJob**](docs/Api/ProjectsApi.md#projectspostjob) | **POST** /v1/projects/{projectId}/jobs | Post a job.
*ProjectsApi* | [**projectsRecruit**](docs/Api/ProjectsApi.md#projectsrecruit) | **POST** /v1/projects/{projectId}/jobs/{jobId}/recruit | One pass — fit recomputed, the evaluation read through the schema, the pick landed as events.
*RedactionApi* | [**redactionPreview**](docs/Api/RedactionApi.md#redactionpreview) | **POST** /redact | What the model would receive if this text were sent now.
*RetrievalApi* | [**retrievalExtract**](docs/Api/RetrievalApi.md#retrievalextract) | **POST** /v1/extract | A document&#39;s pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.
*RetrievalApi* | [**retrievalExtractContext**](docs/Api/RetrievalApi.md#retrievalextractcontext) | **POST** /v1/extract/context | The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel&#39;s own clients do.
*RetrievalApi* | [**retrievalOcr**](docs/Api/RetrievalApi.md#retrievalocr) | **POST** /v1/ocr | A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.
*RetrievalApi* | [**retrievalOcrReaders**](docs/Api/RetrievalApi.md#retrievalocrreaders) | **GET** /v1/ocr | Who can read a page that is a picture here, and which one &#x60;auto&#x60; means.
*RetrievalApi* | [**retrievalRead**](docs/Api/RetrievalApi.md#retrievalread) | **POST** /v1/read | Read one public page as LLM-ready Markdown, cited where it landed, with its sections.
*RetrievalApi* | [**retrievalReadAlias**](docs/Api/RetrievalApi.md#retrievalreadalias) | **GET** /v1/read/{url} | The r.jina.ai-shaped alias — &#x60;GET /v1/read/https://…&#x60; — for clients that already speak it.
*RetrievalApi* | [**retrievalSearch**](docs/Api/RetrievalApi.md#retrievalsearch) | **POST** /v1/search | Search the web through the provider this gateway is configured with; optionally read the top results in the same request.
*RetrievalApi* | [**retrievalSearchAlias**](docs/Api/RetrievalApi.md#retrievalsearchalias) | **GET** /v1/search/{q} | The s.jina.ai-shaped alias — &#x60;GET /v1/search/&lt;query&gt;&#x60; — the top results WITH their content.
*RetrievalApi* | [**retrievalSearchSearxng**](docs/Api/RetrievalApi.md#retrievalsearchsearxng) | **GET** /search | The same search in SearXNG&#39;s JSON shape — point a tool that speaks SearXNG here unchanged.
*RetrievalApi* | [**retrievalSearchStatus**](docs/Api/RetrievalApi.md#retrievalsearchstatus) | **GET** /v1/search | The search router&#39;s state — every engine in the order it would ask them, each with its record and budget.
*RetrievalApi* | [**retrievalSearchTavily**](docs/Api/RetrievalApi.md#retrievalsearchtavily) | **POST** /tavily/search | The same search in Tavily&#39;s shape — point a Tavily client&#39;s base URL here.
*RetrievalApi* | [**retrievalVideoTranscript**](docs/Api/RetrievalApi.md#retrievalvideotranscript) | **POST** /v1/video/transcript | What a video or audio recording says — a link or a file on this machine.
*RoutinesApi* | [**routinesCreate**](docs/Api/RoutinesApi.md#routinescreate) | **POST** /v1/routines | Make a routine — a goal the task host starts as a fresh task on a schedule.
*RoutinesApi* | [**routinesDelete**](docs/Api/RoutinesApi.md#routinesdelete) | **DELETE** /v1/routines/{routineId} | Delete a routine. The tasks it started stay.
*RoutinesApi* | [**routinesGet**](docs/Api/RoutinesApi.md#routinesget) | **GET** /v1/routines/{routineId} | One routine, with its goal.
*RoutinesApi* | [**routinesList**](docs/Api/RoutinesApi.md#routineslist) | **GET** /v1/routines | Routines, oldest first, as list rows — no goal.
*RoutinesApi* | [**routinesRun**](docs/Api/RoutinesApi.md#routinesrun) | **POST** /v1/routines/{routineId}/run | Start a run now. The schedule stays where it was; a run still going is a 409.
*RoutinesApi* | [**routinesUpdate**](docs/Api/RoutinesApi.md#routinesupdate) | **POST** /v1/routines/{routineId} | Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.
*RuntimeApi* | [**runtimeAddPlugin**](docs/Api/RuntimeApi.md#runtimeaddplugin) | **POST** /v1/runtime/plugins | Bring an engine — a manifest validated, then saved to ~/.chatpanel/engines (0600). The machine&#39;s owner only.
*RuntimeApi* | [**runtimeEngine**](docs/Api/RuntimeApi.md#runtimeengine) | **POST** /v1/runtime/engines/{name} | Start the container engine (Podman — creates and starts its machine where one is needed).
*RuntimeApi* | [**runtimePlan**](docs/Api/RuntimeApi.md#runtimeplan) | **GET** /v1/runtime/plan | Will this local model run now? Weights + the KV cache for the context + 10% headroom, against what is free.
*RuntimeApi* | [**runtimePlugins**](docs/Api/RuntimeApi.md#runtimeplugins) | **GET** /v1/runtime/plugins | Every engine — a brought one&#39;s manifest, a built-in&#39;s summary — and the manifests refused, with their reasons.
*RuntimeApi* | [**runtimeRecipe**](docs/Api/RuntimeApi.md#runtimerecipe) | **GET** /v1/runtime/recipe | What a GGUF repo runs as on this machine, before anything is downloaded.
*RuntimeApi* | [**runtimeRemovePlugin**](docs/Api/RuntimeApi.md#runtimeremoveplugin) | **DELETE** /v1/runtime/plugins/{id} | Remove an engine brought as a manifest — stopped first. A shipped one cannot be removed, only replaced.
*RuntimeApi* | [**runtimeService**](docs/Api/RuntimeApi.md#runtimeservice) | **POST** /v1/runtime/services/{id} | Start or stop a catalogue service, or pick a capability container&#39;s model — each runs loopback-only and the gateway points at it.
*RuntimeApi* | [**runtimeStatus**](docs/Api/RuntimeApi.md#runtimestatus) | **GET** /v1/runtime | The runtime — the process sandbox, what is running now, the container engine, the services.
*SkillsApi* | [**skillsFile**](docs/Api/SkillsApi.md#skillsfile) | **GET** /skills/{skillId}/file/{path} | One reference file a packaged skill ships — what a model opens when the skill&#39;s prompt points at it.
*SkillsApi* | [**skillsGet**](docs/Api/SkillsApi.md#skillsget) | **GET** /skills/{skillId} | One skill, with its prompt.
*SkillsApi* | [**skillsList**](docs/Api/SkillsApi.md#skillslist) | **GET** /skills | The skills on this machine — with a prompt character count, not the prompt.
*SkillsApi* | [**skillsQuarantined**](docs/Api/SkillsApi.md#skillsquarantined) | **GET** /skills-quarantined | Packages the admission scanner refused — what is on disk and deliberately not listed.
*TasksApi* | [**tasksAnswer**](docs/Api/TasksApi.md#tasksanswer) | **POST** /v1/tasks/{taskId}/answer | Answer what a task waits on — one of the choices its need lists.
*TasksApi* | [**tasksCreate**](docs/Api/TasksApi.md#taskscreate) | **POST** /v1/tasks | Start a task — a goal the agent carries out on its own, in a browser of its own.
*TasksApi* | [**tasksDelete**](docs/Api/TasksApi.md#tasksdelete) | **DELETE** /v1/tasks/{taskId} | Remove a finished task; a live one is refused — stop it first.
*TasksApi* | [**tasksFollow**](docs/Api/TasksApi.md#tasksfollow) | **GET** /v1/tasks/{taskId}/events | Follow one task live — the whole record now, then again on every move.
*TasksApi* | [**tasksFollowUp**](docs/Api/TasksApi.md#tasksfollowup) | **POST** /v1/tasks/{taskId}/follow-up | Follow up an ended task in the same task — it runs again with these words.
*TasksApi* | [**tasksGet**](docs/Api/TasksApi.md#tasksget) | **GET** /v1/tasks/{taskId} | One task — the whole record — goal, step log, what it waits on, its result — and its list row.
*TasksApi* | [**tasksList**](docs/Api/TasksApi.md#taskslist) | **GET** /v1/tasks | Agent tasks, newest first, as list rows — no goal, no log.
*TasksApi* | [**tasksOpenBrowser**](docs/Api/TasksApi.md#tasksopenbrowser) | **POST** /v1/tasks/browser/open | Open the tasks&#39; own browser on this screen, to sign in to sites.
*TasksApi* | [**tasksResume**](docs/Api/TasksApi.md#tasksresume) | **POST** /v1/tasks/{taskId}/resume | Let a paused task go on, optionally with more budget.
*TasksApi* | [**tasksScreen**](docs/Api/TasksApi.md#tasksscreen) | **GET** /v1/tasks/{taskId}/screen | Watch — a picture of the task&#39;s browser tab now.
*TasksApi* | [**tasksSetApprovals**](docs/Api/TasksApi.md#taskssetapprovals) | **POST** /v1/tasks/{taskId}/approvals | Change who says yes to the task&#39;s commits — ask, auto or never — read at its next commit.
*TasksApi* | [**tasksShow**](docs/Api/TasksApi.md#tasksshow) | **POST** /v1/tasks/show | Show a task&#39;s browser window on this computer — never from another device.
*TasksApi* | [**tasksSteer**](docs/Api/TasksApi.md#taskssteer) | **POST** /v1/tasks/{taskId}/steer | Tell a task something while it runs; it reads it at its next step.
*TasksApi* | [**tasksStop**](docs/Api/TasksApi.md#tasksstop) | **POST** /v1/tasks/{taskId}/stop | Stop a task, in any state that is not already final.
*TasksApi* | [**tasksStream**](docs/Api/TasksApi.md#tasksstream) | **GET** /v1/tasks/stream | Task changes, pushed — &#x60;hello&#x60; once, then a &#x60;task&#x60; notice whenever one is created, moves or is removed, and &#x60;text&#x60; while a task&#39;s model writes.
*TeamsApi* | [**teamsAnswer**](docs/Api/TeamsApi.md#teamsanswer) | **POST** /v1/teams/runs/{runId}/answer | A person answers an ask on the board.
*TeamsApi* | [**teamsAppendRunEvents**](docs/Api/TeamsApi.md#teamsappendrunevents) | **POST** /v1/teams/runs/{runId}/events | The running client appends events.
*TeamsApi* | [**teamsCheckpoint**](docs/Api/TeamsApi.md#teamscheckpoint) | **GET** /v1/teams/runs/{runId}/checkpoint | What a client needs to resume a run whose client went away.
*TeamsApi* | [**teamsClaim**](docs/Api/TeamsApi.md#teamsclaim) | **POST** /v1/teams/runs/{runId}/claim | A client takes a stopped or stale run over.
*TeamsApi* | [**teamsCreateRun**](docs/Api/TeamsApi.md#teamscreaterun) | **POST** /v1/teams/runs | Open a run record.
*TeamsApi* | [**teamsDecide**](docs/Api/TeamsApi.md#teamsdecide) | **POST** /v1/teams/runs/{runId}/decide | Approve or reject a post.
*TeamsApi* | [**teamsDeleteRun**](docs/Api/TeamsApi.md#teamsdeleterun) | **DELETE** /v1/teams/runs/{runId} | Remove a run; a live one is stopped first.
*TeamsApi* | [**teamsGetRun**](docs/Api/TeamsApi.md#teamsgetrun) | **GET** /v1/teams/runs/{runId} | One run, optionally with its events.
*TeamsApi* | [**teamsHandoff**](docs/Api/TeamsApi.md#teamshandoff) | **POST** /v1/teams/runs/{runId}/handoff | Continue a task on another model.
*TeamsApi* | [**teamsListRuns**](docs/Api/TeamsApi.md#teamslistruns) | **GET** /v1/teams/runs | The board — recent runs, newest first.
*TeamsApi* | [**teamsPost**](docs/Api/TeamsApi.md#teamspost) | **POST** /v1/teams/runs/{runId}/post | Post a note to a thread.
*TeamsApi* | [**teamsRemoveThread**](docs/Api/TeamsApi.md#teamsremovethread) | **DELETE** /v1/teams/runs/{runId}/threads/{threadId} | A person removes a thread from the board.
*TeamsApi* | [**teamsRunEvents**](docs/Api/TeamsApi.md#teamsrunevents) | **GET** /v1/teams/runs/{runId}/events | Tail a run — the record first, replay from &#x60;after&#x60;, then live.
*TeamsApi* | [**teamsStopRun**](docs/Api/TeamsApi.md#teamsstoprun) | **POST** /v1/teams/runs/{runId}/stop | Ask the running client to stop.
*TeamsApi* | [**teamsStream**](docs/Api/TeamsApi.md#teamsstream) | **GET** /v1/teams/stream | Run changes, pushed — &#x60;hello&#x60; once, then a &#x60;run&#x60; notice whenever a run is created, moves or is removed.
*ThreadsApi* | [**threadsSend**](docs/Api/ThreadsApi.md#threadssend) | **POST** /v1/threads/send | Ask one of the person&#39;s chats and get its answer; the exchange is added to that chat.

## Models

- [A2AResult](docs/Model/A2AResult.md)
- [A2ASendRequest](docs/Model/A2ASendRequest.md)
- [A2aAgents200Response](docs/Model/A2aAgents200Response.md)
- [A2aCard200Response](docs/Model/A2aCard200Response.md)
- [A2aCardRequest](docs/Model/A2aCardRequest.md)
- [A2aTaskRequest](docs/Model/A2aTaskRequest.md)
- [AgentBrowserStatus](docs/Model/AgentBrowserStatus.md)
- [AgentCard](docs/Model/AgentCard.md)
- [AgentCardCapabilities](docs/Model/AgentCardCapabilities.md)
- [AgentCardProvider](docs/Model/AgentCardProvider.md)
- [AgentCardSupportedInterfacesInner](docs/Model/AgentCardSupportedInterfacesInner.md)
- [AgentDef](docs/Model/AgentDef.md)
- [AgentExportPlan](docs/Model/AgentExportPlan.md)
- [AgentExportRequest](docs/Model/AgentExportRequest.md)
- [AgentFidelity](docs/Model/AgentFidelity.md)
- [AgentFidelityDroppedInner](docs/Model/AgentFidelityDroppedInner.md)
- [AgentsExportDef200Response](docs/Model/AgentsExportDef200Response.md)
- [AgentsGetDef200Response](docs/Model/AgentsGetDef200Response.md)
- [AgentsListDefs200Response](docs/Model/AgentsListDefs200Response.md)
- [AgentsRateRequest](docs/Model/AgentsRateRequest.md)
- [AgentsScorecards200Response](docs/Model/AgentsScorecards200Response.md)
- [AudioSpeechRequest](docs/Model/AudioSpeechRequest.md)
- [Audit](docs/Model/Audit.md)
- [BrowserAnnounce](docs/Model/BrowserAnnounce.md)
- [BrowserCall](docs/Model/BrowserCall.md)
- [BrowserCallResult](docs/Model/BrowserCallResult.md)
- [BrowserCallResultResult](docs/Model/BrowserCallResultResult.md)
- [BrowserCallResultResultOneOf](docs/Model/BrowserCallResultResultOneOf.md)
- [BrowserInfo](docs/Model/BrowserInfo.md)
- [BrowserResult](docs/Model/BrowserResult.md)
- [BrowserResultResult](docs/Model/BrowserResultResult.md)
- [BrowserResultResultOneOf](docs/Model/BrowserResultResultOneOf.md)
- [BrowserStatus](docs/Model/BrowserStatus.md)
- [BrowserStreamEvent](docs/Model/BrowserStreamEvent.md)
- [CapabilitiesDeleteKeptAudio200Response](docs/Model/CapabilitiesDeleteKeptAudio200Response.md)
- [CapabilitiesDocument](docs/Model/CapabilitiesDocument.md)
- [CapabilitiesDocumentServer](docs/Model/CapabilitiesDocumentServer.md)
- [CapabilitiesForgetKeptAudioRequest](docs/Model/CapabilitiesForgetKeptAudioRequest.md)
- [Capability](docs/Model/Capability.md)
- [CapabilityStats](docs/Model/CapabilityStats.md)
- [ChatCompletion](docs/Model/ChatCompletion.md)
- [ChatCompletionChoicesInner](docs/Model/ChatCompletionChoicesInner.md)
- [ChatCompletionChunk](docs/Model/ChatCompletionChunk.md)
- [ChatCompletionChunkChoicesInner](docs/Model/ChatCompletionChunkChoicesInner.md)
- [ChatCompletionRequest](docs/Model/ChatCompletionRequest.md)
- [ChatContentPart](docs/Model/ChatContentPart.md)
- [ChatMessage](docs/Model/ChatMessage.md)
- [ChatMessageContent](docs/Model/ChatMessageContent.md)
- [CloudEvent](docs/Model/CloudEvent.md)
- [CloudProfileList](docs/Model/CloudProfileList.md)
- [CloudProfileListProfilesInner](docs/Model/CloudProfileListProfilesInner.md)
- [Context](docs/Model/Context.md)
- [ContextAccess](docs/Model/ContextAccess.md)
- [ContextChunk](docs/Model/ContextChunk.md)
- [ContextChunkSource](docs/Model/ContextChunkSource.md)
- [ContextCounts](docs/Model/ContextCounts.md)
- [ContextEdit](docs/Model/ContextEdit.md)
- [ContextProviderEdit](docs/Model/ContextProviderEdit.md)
- [ContextProviderList](docs/Model/ContextProviderList.md)
- [ContextProviderListProvidersInner](docs/Model/ContextProviderListProvidersInner.md)
- [ContextRef](docs/Model/ContextRef.md)
- [ContextRequest](docs/Model/ContextRequest.md)
- [ContextResponse](docs/Model/ContextResponse.md)
- [ContextResponseProvidersValue](docs/Model/ContextResponseProvidersValue.md)
- [ContextTestProvider200Response](docs/Model/ContextTestProvider200Response.md)
- [ContextTurn](docs/Model/ContextTurn.md)
- [ContextTurnBasesInner](docs/Model/ContextTurnBasesInner.md)
- [ContextTurnClosed](docs/Model/ContextTurnClosed.md)
- [ContextTurnClosedBasesInner](docs/Model/ContextTurnClosedBasesInner.md)
- [ContextTurnFoldersInner](docs/Model/ContextTurnFoldersInner.md)
- [ContextTurnTools](docs/Model/ContextTurnTools.md)
- [ContextUploadToBucket200Response](docs/Model/ContextUploadToBucket200Response.md)
- [ContextUploadToBucketRequest](docs/Model/ContextUploadToBucketRequest.md)
- [ContextsGet200Response](docs/Model/ContextsGet200Response.md)
- [ContextsGet200ResponseItemsInner](docs/Model/ContextsGet200ResponseItemsInner.md)
- [ContextsItemsRequest](docs/Model/ContextsItemsRequest.md)
- [ContextsList200Response](docs/Model/ContextsList200Response.md)
- [ContextsRemove200Response](docs/Model/ContextsRemove200Response.md)
- [ContextsResourcesRequest](docs/Model/ContextsResourcesRequest.md)
- [ContextsResourcesRequestAddInner](docs/Model/ContextsResourcesRequestAddInner.md)
- [ContextsScope200Response](docs/Model/ContextsScope200Response.md)
- [ContextsSuggest200Response](docs/Model/ContextsSuggest200Response.md)
- [ContextsSuggest200ResponseSuggestionsInner](docs/Model/ContextsSuggest200ResponseSuggestionsInner.md)
- [ContextsSuggestRequest](docs/Model/ContextsSuggestRequest.md)
- [ContextsTurn200Response](docs/Model/ContextsTurn200Response.md)
- [DecideAnswer](docs/Model/DecideAnswer.md)
- [DecideAnswerOption](docs/Model/DecideAnswerOption.md)
- [DecideOption](docs/Model/DecideOption.md)
- [DecideQuestion](docs/Model/DecideQuestion.md)
- [DecideQuestionOptionsInner](docs/Model/DecideQuestionOptionsInner.md)
- [DecideRequest](docs/Model/DecideRequest.md)
- [DecideResponse](docs/Model/DecideResponse.md)
- [Destination](docs/Model/Destination.md)
- [DestinationInput](docs/Model/DestinationInput.md)
- [DestinationInputModels](docs/Model/DestinationInputModels.md)
- [DestinationList](docs/Model/DestinationList.md)
- [DestinationSaved](docs/Model/DestinationSaved.md)
- [DestinationsDelete200Response](docs/Model/DestinationsDelete200Response.md)
- [DestinationsGet200Response](docs/Model/DestinationsGet200Response.md)
- [DetectRequest](docs/Model/DetectRequest.md)
- [DetectResponse](docs/Model/DetectResponse.md)
- [DetectedEntity](docs/Model/DetectedEntity.md)
- [DictationEditDecision](docs/Model/DictationEditDecision.md)
- [DictationEditRequest](docs/Model/DictationEditRequest.md)
- [DictationEditResponse](docs/Model/DictationEditResponse.md)
- [DictationEditStatus](docs/Model/DictationEditStatus.md)
- [EmbedRequest](docs/Model/EmbedRequest.md)
- [EmbedRequestInput](docs/Model/EmbedRequestInput.md)
- [EmbedResponse](docs/Model/EmbedResponse.md)
- [EmbedResponseDataInner](docs/Model/EmbedResponseDataInner.md)
- [EmbedResponseUsage](docs/Model/EmbedResponseUsage.md)
- [EnginesList200Response](docs/Model/EnginesList200Response.md)
- [ErrorResponse](docs/Model/ErrorResponse.md)
- [ErrorResponseError](docs/Model/ErrorResponseError.md)
- [ErrorResponseErrorOneOf](docs/Model/ErrorResponseErrorOneOf.md)
- [EventsCursor](docs/Model/EventsCursor.md)
- [EventsDeleteDryRun](docs/Model/EventsDeleteDryRun.md)
- [EventsDeleteDryRunError](docs/Model/EventsDeleteDryRunError.md)
- [EventsDeleted](docs/Model/EventsDeleted.md)
- [EventsPage](docs/Model/EventsPage.md)
- [EventsStats](docs/Model/EventsStats.md)
- [EventsStatsStats](docs/Model/EventsStatsStats.md)
- [EventsStreamEvent](docs/Model/EventsStreamEvent.md)
- [ExtractContextRequest](docs/Model/ExtractContextRequest.md)
- [ExtractContextRequestDocumentsInner](docs/Model/ExtractContextRequestDocumentsInner.md)
- [ExtractContextResponse](docs/Model/ExtractContextResponse.md)
- [ExtractContextResponseAttachment](docs/Model/ExtractContextResponseAttachment.md)
- [ExtractContextResponseAttachmentCitesInner](docs/Model/ExtractContextResponseAttachmentCitesInner.md)
- [ExtractContextResponseAttachmentDocsInner](docs/Model/ExtractContextResponseAttachmentDocsInner.md)
- [ExtractContextResponseReadInner](docs/Model/ExtractContextResponseReadInner.md)
- [ExtractContextResponseSkippedInner](docs/Model/ExtractContextResponseSkippedInner.md)
- [ExtractOutlineEntry](docs/Model/ExtractOutlineEntry.md)
- [ExtractRequest](docs/Model/ExtractRequest.md)
- [ExtractResponse](docs/Model/ExtractResponse.md)
- [FacetConstraints](docs/Model/FacetConstraints.md)
- [FacetsRead](docs/Model/FacetsRead.md)
- [FusionList](docs/Model/FusionList.md)
- [FusionListFusionsInner](docs/Model/FusionListFusionsInner.md)
- [FusionListFusionsInnerMembersInner](docs/Model/FusionListFusionsInnerMembersInner.md)
- [FusionListFusionsInnerMembersInnerOneOf](docs/Model/FusionListFusionsInnerMembersInnerOneOf.md)
- [FusionListKindsValue](docs/Model/FusionListKindsValue.md)
- [GatewayPairRequest](docs/Model/GatewayPairRequest.md)
- [GatewaySettings](docs/Model/GatewaySettings.md)
- [Health](docs/Model/Health.md)
- [HistoryFacets200Response](docs/Model/HistoryFacets200Response.md)
- [HistoryGet200Response](docs/Model/HistoryGet200Response.md)
- [HistoryIndexSweep200Response](docs/Model/HistoryIndexSweep200Response.md)
- [HistoryIndexSweepRequest](docs/Model/HistoryIndexSweepRequest.md)
- [HistoryIngest200Response](docs/Model/HistoryIngest200Response.md)
- [HistoryItem](docs/Model/HistoryItem.md)
- [HistoryLinks200Response](docs/Model/HistoryLinks200Response.md)
- [HistoryLinks200ResponseGroupsInner](docs/Model/HistoryLinks200ResponseGroupsInner.md)
- [HistoryPage](docs/Model/HistoryPage.md)
- [HistoryRecord](docs/Model/HistoryRecord.md)
- [HistoryRelated200Response](docs/Model/HistoryRelated200Response.md)
- [HistoryStatus](docs/Model/HistoryStatus.md)
- [HistoryStatusLossless](docs/Model/HistoryStatusLossless.md)
- [HistoryStreamEvent](docs/Model/HistoryStreamEvent.md)
- [IngestRequest](docs/Model/IngestRequest.md)
- [IngestRequestUpsertsInner](docs/Model/IngestRequestUpsertsInner.md)
- [InlineObject](docs/Model/InlineObject.md)
- [InlineObject1](docs/Model/InlineObject1.md)
- [InlineObject2](docs/Model/InlineObject2.md)
- [InlineObject3](docs/Model/InlineObject3.md)
- [InlineObject4](docs/Model/InlineObject4.md)
- [KbAccess](docs/Model/KbAccess.md)
- [KbAccessAgents](docs/Model/KbAccessAgents.md)
- [KbAccessRequest](docs/Model/KbAccessRequest.md)
- [KbAccessRequestAgents](docs/Model/KbAccessRequestAgents.md)
- [KbAccessResponse](docs/Model/KbAccessResponse.md)
- [KbAddFile](docs/Model/KbAddFile.md)
- [KbAddRequest](docs/Model/KbAddRequest.md)
- [KbAddResponse](docs/Model/KbAddResponse.md)
- [KbAddResponseAddedInner](docs/Model/KbAddResponseAddedInner.md)
- [KbAddResponseSkippedInner](docs/Model/KbAddResponseSkippedInner.md)
- [KbAddResponseUnchangedInner](docs/Model/KbAddResponseUnchangedInner.md)
- [KbAddRunning](docs/Model/KbAddRunning.md)
- [KbCard](docs/Model/KbCard.md)
- [KbCardHealthInner](docs/Model/KbCardHealthInner.md)
- [KbCardPill](docs/Model/KbCardPill.md)
- [KbCardStripInner](docs/Model/KbCardStripInner.md)
- [KbCardTeam](docs/Model/KbCardTeam.md)
- [KbCardTeamFreshness](docs/Model/KbCardTeamFreshness.md)
- [KbCardTypesInner](docs/Model/KbCardTypesInner.md)
- [KbCatalog](docs/Model/KbCatalog.md)
- [KbCatalogChoice](docs/Model/KbCatalogChoice.md)
- [KbCatalogField](docs/Model/KbCatalogField.md)
- [KbCatalogFieldValuesInner](docs/Model/KbCatalogFieldValuesInner.md)
- [KbCatalogGroup](docs/Model/KbCatalogGroup.md)
- [KbCatalogResponse](docs/Model/KbCatalogResponse.md)
- [KbCatalogSummary](docs/Model/KbCatalogSummary.md)
- [KbCellCite](docs/Model/KbCellCite.md)
- [KbChanges](docs/Model/KbChanges.md)
- [KbChangesAnswers](docs/Model/KbChangesAnswers.md)
- [KbChangesAnswersChangedInner](docs/Model/KbChangesAnswersChangedInner.md)
- [KbChangesDocumentsInner](docs/Model/KbChangesDocumentsInner.md)
- [KbChangesPlan](docs/Model/KbChangesPlan.md)
- [KbChangesPlanAskInner](docs/Model/KbChangesPlanAskInner.md)
- [KbChangesRequest](docs/Model/KbChangesRequest.md)
- [KbChangesRequestSince](docs/Model/KbChangesRequestSince.md)
- [KbChangesSchema](docs/Model/KbChangesSchema.md)
- [KbChangesSchemaChangedInner](docs/Model/KbChangesSchemaChangedInner.md)
- [KbCreateRequest](docs/Model/KbCreateRequest.md)
- [KbDocument](docs/Model/KbDocument.md)
- [KbDocumentPictures](docs/Model/KbDocumentPictures.md)
- [KbDocumentSeenPagesInner](docs/Model/KbDocumentSeenPagesInner.md)
- [KbDocumentSource](docs/Model/KbDocumentSource.md)
- [KbDocumentTables](docs/Model/KbDocumentTables.md)
- [KbDocuments](docs/Model/KbDocuments.md)
- [KbEmbedResponse](docs/Model/KbEmbedResponse.md)
- [KbExtractCase](docs/Model/KbExtractCase.md)
- [KbExtractCite](docs/Model/KbExtractCite.md)
- [KbExtractField](docs/Model/KbExtractField.md)
- [KbExtractFrame](docs/Model/KbExtractFrame.md)
- [KbExtractFrameField](docs/Model/KbExtractFrameField.md)
- [KbExtractRequest](docs/Model/KbExtractRequest.md)
- [KbExtractRequestCasesInner](docs/Model/KbExtractRequestCasesInner.md)
- [KbExtractRequestSteps](docs/Model/KbExtractRequestSteps.md)
- [KbExtractResponse](docs/Model/KbExtractResponse.md)
- [KbExtractResult](docs/Model/KbExtractResult.md)
- [KbExtractResultCasesInner](docs/Model/KbExtractResultCasesInner.md)
- [KbExtractResultTrace](docs/Model/KbExtractResultTrace.md)
- [KbExtractValue](docs/Model/KbExtractValue.md)
- [KbExtractValueVia](docs/Model/KbExtractValueVia.md)
- [KbFilters](docs/Model/KbFilters.md)
- [KbGraphRequest](docs/Model/KbGraphRequest.md)
- [KbGraphResponse](docs/Model/KbGraphResponse.md)
- [KbGraphResponseNeighboursInner](docs/Model/KbGraphResponseNeighboursInner.md)
- [KbGraphResponseNextInner](docs/Model/KbGraphResponseNextInner.md)
- [KbGraphResponseNode](docs/Model/KbGraphResponseNode.md)
- [KbGraphResponsePassagesInner](docs/Model/KbGraphResponsePassagesInner.md)
- [KbGraphResponsePathInner](docs/Model/KbGraphResponsePathInner.md)
- [KbGuide](docs/Model/KbGuide.md)
- [KbGuideMark](docs/Model/KbGuideMark.md)
- [KbInstructions](docs/Model/KbInstructions.md)
- [KbInstructionsRequest](docs/Model/KbInstructionsRequest.md)
- [KbInstructionsResponse](docs/Model/KbInstructionsResponse.md)
- [KbItems](docs/Model/KbItems.md)
- [KbItemsItemsInner](docs/Model/KbItemsItemsInner.md)
- [KbKnownValue](docs/Model/KbKnownValue.md)
- [KbList](docs/Model/KbList.md)
- [KbListKbsInner](docs/Model/KbListKbsInner.md)
- [KbListRemoteInner](docs/Model/KbListRemoteInner.md)
- [KbMark](docs/Model/KbMark.md)
- [KbMarksRequest](docs/Model/KbMarksRequest.md)
- [KbMarksResponse](docs/Model/KbMarksResponse.md)
- [KbNeed](docs/Model/KbNeed.md)
- [KbNote](docs/Model/KbNote.md)
- [KbNoteRequest](docs/Model/KbNoteRequest.md)
- [KbNoteResponse](docs/Model/KbNoteResponse.md)
- [KbNoteStatusRequest](docs/Model/KbNoteStatusRequest.md)
- [KbNotes](docs/Model/KbNotes.md)
- [KbOkResponse](docs/Model/KbOkResponse.md)
- [KbOutline](docs/Model/KbOutline.md)
- [KbOutlineOutlineInner](docs/Model/KbOutlineOutlineInner.md)
- [KbPage](docs/Model/KbPage.md)
- [KbPageStrip](docs/Model/KbPageStrip.md)
- [KbPageStripPagesInner](docs/Model/KbPageStripPagesInner.md)
- [KbPageStripPagesInnerForms](docs/Model/KbPageStripPagesInnerForms.md)
- [KbPassage](docs/Model/KbPassage.md)
- [KbPicturesRequest](docs/Model/KbPicturesRequest.md)
- [KbPicturesResponse](docs/Model/KbPicturesResponse.md)
- [KbPolicy](docs/Model/KbPolicy.md)
- [KbPolicyResponse](docs/Model/KbPolicyResponse.md)
- [KbPreferGroup](docs/Model/KbPreferGroup.md)
- [KbPreferGroupOneOf](docs/Model/KbPreferGroupOneOf.md)
- [KbReach](docs/Model/KbReach.md)
- [KbReachPart](docs/Model/KbReachPart.md)
- [KbRecordCounts](docs/Model/KbRecordCounts.md)
- [KbResearchRequest](docs/Model/KbResearchRequest.md)
- [KbResearchResponse](docs/Model/KbResearchResponse.md)
- [KbResearchResponseAsk](docs/Model/KbResearchResponseAsk.md)
- [KbResearchResponseAttachment](docs/Model/KbResearchResponseAttachment.md)
- [KbResearchResponseFamily](docs/Model/KbResearchResponseFamily.md)
- [KbResearchResponseFamilyGroupsInner](docs/Model/KbResearchResponseFamilyGroupsInner.md)
- [KbResearchResponseFamilyGroupsInnerAlsoInner](docs/Model/KbResearchResponseFamilyGroupsInnerAlsoInner.md)
- [KbResearchResponseFrame](docs/Model/KbResearchResponseFrame.md)
- [KbResearchResponseHitsInner](docs/Model/KbResearchResponseHitsInner.md)
- [KbResearchResponseSetOut](docs/Model/KbResearchResponseSetOut.md)
- [KbRevealRequest](docs/Model/KbRevealRequest.md)
- [KbRevealResponse](docs/Model/KbRevealResponse.md)
- [KbRun](docs/Model/KbRun.md)
- [KbScore](docs/Model/KbScore.md)
- [KbScoreRequest](docs/Model/KbScoreRequest.md)
- [KbScoreRequestKnownInner](docs/Model/KbScoreRequestKnownInner.md)
- [KbScoreRowsInner](docs/Model/KbScoreRowsInner.md)
- [KbSearchRequest](docs/Model/KbSearchRequest.md)
- [KbSearchResponse](docs/Model/KbSearchResponse.md)
- [KbSearchResponseLanes](docs/Model/KbSearchResponseLanes.md)
- [KbSight](docs/Model/KbSight.md)
- [KbSightResponse](docs/Model/KbSightResponse.md)
- [KbStanding](docs/Model/KbStanding.md)
- [KbStatement](docs/Model/KbStatement.md)
- [KbStatementNumbers](docs/Model/KbStatementNumbers.md)
- [KbStatus](docs/Model/KbStatus.md)
- [KbStatusResponse](docs/Model/KbStatusResponse.md)
- [KbTable](docs/Model/KbTable.md)
- [KbTableCell](docs/Model/KbTableCell.md)
- [KbTableNote](docs/Model/KbTableNote.md)
- [KbUnread](docs/Model/KbUnread.md)
- [KbVersions](docs/Model/KbVersions.md)
- [KbVersionsWorksInner](docs/Model/KbVersionsWorksInner.md)
- [KbVersionsWorksInnerVersionsInner](docs/Model/KbVersionsWorksInnerVersionsInner.md)
- [KbWholeGraph](docs/Model/KbWholeGraph.md)
- [KbWholeGraphCommunitiesInner](docs/Model/KbWholeGraphCommunitiesInner.md)
- [KbWholeGraphEdgesInner](docs/Model/KbWholeGraphEdgesInner.md)
- [KbWholeGraphItemsInner](docs/Model/KbWholeGraphItemsInner.md)
- [KbWholeGraphNodesInner](docs/Model/KbWholeGraphNodesInner.md)
- [KbWholeGraphTotal](docs/Model/KbWholeGraphTotal.md)
- [KbWordCount](docs/Model/KbWordCount.md)
- [KbWordCountFormsInner](docs/Model/KbWordCountFormsInner.md)
- [KeptAudio](docs/Model/KeptAudio.md)
- [KeptAudioRemoved](docs/Model/KeptAudioRemoved.md)
- [KeptAudioSessionsInner](docs/Model/KeptAudioSessionsInner.md)
- [KnowledgeRenameRequest](docs/Model/KnowledgeRenameRequest.md)
- [KnowledgeSync200Response](docs/Model/KnowledgeSync200Response.md)
- [KnowledgeSyncRequest](docs/Model/KnowledgeSyncRequest.md)
- [LinkAnswerApprovalRequest](docs/Model/LinkAnswerApprovalRequest.md)
- [LinkApproval](docs/Model/LinkApproval.md)
- [LinkApprovals200Response](docs/Model/LinkApprovals200Response.md)
- [LinkDevice](docs/Model/LinkDevice.md)
- [LinkListFiles200Response](docs/Model/LinkListFiles200Response.md)
- [LinkPairRequest](docs/Model/LinkPairRequest.md)
- [LinkPairRequestPartner](docs/Model/LinkPairRequestPartner.md)
- [LinkPairRequestScopes](docs/Model/LinkPairRequestScopes.md)
- [LinkPairResult](docs/Model/LinkPairResult.md)
- [LinkPairResultPartner](docs/Model/LinkPairResultPartner.md)
- [LinkPartnerFile](docs/Model/LinkPartnerFile.md)
- [LinkPartnerPreview](docs/Model/LinkPartnerPreview.md)
- [LinkRouteRequest](docs/Model/LinkRouteRequest.md)
- [LinkStatus](docs/Model/LinkStatus.md)
- [LinkTailscaleSetup200Response](docs/Model/LinkTailscaleSetup200Response.md)
- [LinkTailscaleSetupRequest](docs/Model/LinkTailscaleSetupRequest.md)
- [Memory](docs/Model/Memory.md)
- [MemoryForget200Response](docs/Model/MemoryForget200Response.md)
- [MemoryForgetRequest](docs/Model/MemoryForgetRequest.md)
- [MemoryList](docs/Model/MemoryList.md)
- [MemorySource](docs/Model/MemorySource.md)
- [MemorySyncRequest](docs/Model/MemorySyncRequest.md)
- [MemorySyncResponse](docs/Model/MemorySyncResponse.md)
- [Model](docs/Model/Model.md)
- [ModelList](docs/Model/ModelList.md)
- [OcrPage](docs/Model/OcrPage.md)
- [OcrReaders](docs/Model/OcrReaders.md)
- [OcrReadersReadersInner](docs/Model/OcrReadersReadersInner.md)
- [OcrRequest](docs/Model/OcrRequest.md)
- [OcrResponse](docs/Model/OcrResponse.md)
- [Paired](docs/Model/Paired.md)
- [PairingCode](docs/Model/PairingCode.md)
- [PrefSection](docs/Model/PrefSection.md)
- [Prefs](docs/Model/Prefs.md)
- [PrefsDelete200Response](docs/Model/PrefsDelete200Response.md)
- [PrefsEvent](docs/Model/PrefsEvent.md)
- [PrefsWrite](docs/Model/PrefsWrite.md)
- [PrefsWriteResult](docs/Model/PrefsWriteResult.md)
- [Project](docs/Model/Project.md)
- [ProjectsCreateRequest](docs/Model/ProjectsCreateRequest.md)
- [ProjectsJobBoard200Response](docs/Model/ProjectsJobBoard200Response.md)
- [ProjectsList200Response](docs/Model/ProjectsList200Response.md)
- [ProjectsPatchJobRequest](docs/Model/ProjectsPatchJobRequest.md)
- [ProjectsPostJobRequest](docs/Model/ProjectsPostJobRequest.md)
- [ProjectsRecruitRequest](docs/Model/ProjectsRecruitRequest.md)
- [PushEventsRequest](docs/Model/PushEventsRequest.md)
- [PushEventsResponse](docs/Model/PushEventsResponse.md)
- [PushEventsResponseRejectedInner](docs/Model/PushEventsResponseRejectedInner.md)
- [PutRecordsRequest](docs/Model/PutRecordsRequest.md)
- [PutRecordsResponse](docs/Model/PutRecordsResponse.md)
- [QuarantinedSkill](docs/Model/QuarantinedSkill.md)
- [ReadRequest](docs/Model/ReadRequest.md)
- [ReadResponse](docs/Model/ReadResponse.md)
- [ReadRestriction](docs/Model/ReadRestriction.md)
- [ReadSection](docs/Model/ReadSection.md)
- [RecallRequest](docs/Model/RecallRequest.md)
- [RecallResponse](docs/Model/RecallResponse.md)
- [RecordGuide](docs/Model/RecordGuide.md)
- [RecordGuideFacetsInner](docs/Model/RecordGuideFacetsInner.md)
- [RecordGuideFacetsInnerValuesInner](docs/Model/RecordGuideFacetsInnerValuesInner.md)
- [RecordGuideScope](docs/Model/RecordGuideScope.md)
- [RecordType](docs/Model/RecordType.md)
- [RecordsPage](docs/Model/RecordsPage.md)
- [RedactionPreview](docs/Model/RedactionPreview.md)
- [RedactionPreviewRequest](docs/Model/RedactionPreviewRequest.md)
- [RememberRequest](docs/Model/RememberRequest.md)
- [RememberResponse](docs/Model/RememberResponse.md)
- [RerankRequest](docs/Model/RerankRequest.md)
- [RerankResponse](docs/Model/RerankResponse.md)
- [RerankResult](docs/Model/RerankResult.md)
- [ResearchFollowUp](docs/Model/ResearchFollowUp.md)
- [ResearchPlan](docs/Model/ResearchPlan.md)
- [ResearchRequest](docs/Model/ResearchRequest.md)
- [ResearchRequestFacets](docs/Model/ResearchRequestFacets.md)
- [ResearchResponse](docs/Model/ResearchResponse.md)
- [ResearchResponseAttachment](docs/Model/ResearchResponseAttachment.md)
- [ResearchResponseGroupsInner](docs/Model/ResearchResponseGroupsInner.md)
- [ResearchResponseReadInner](docs/Model/ResearchResponseReadInner.md)
- [ResearchResponseReadInnerSpeakersInner](docs/Model/ResearchResponseReadInnerSpeakersInner.md)
- [ResearchResponseRowsInner](docs/Model/ResearchResponseRowsInner.md)
- [RestoreItem](docs/Model/RestoreItem.md)
- [RetrievalReadAlias200Response](docs/Model/RetrievalReadAlias200Response.md)
- [RetrievalSearchAlias200Response](docs/Model/RetrievalSearchAlias200Response.md)
- [RetrievalSearchAlias200ResponseDataInner](docs/Model/RetrievalSearchAlias200ResponseDataInner.md)
- [RetrievalSearchSearxng200Response](docs/Model/RetrievalSearchSearxng200Response.md)
- [RetrievalSearchSearxng200ResponseResultsInner](docs/Model/RetrievalSearchSearxng200ResponseResultsInner.md)
- [RetrievalSearchTavily200Response](docs/Model/RetrievalSearchTavily200Response.md)
- [RetrievalSearchTavily200ResponseResultsInner](docs/Model/RetrievalSearchTavily200ResponseResultsInner.md)
- [RetrievalSearchTavilyRequest](docs/Model/RetrievalSearchTavilyRequest.md)
- [RetrievalSearchTavilyRequestIncludeRawContent](docs/Model/RetrievalSearchTavilyRequestIncludeRawContent.md)
- [Routine](docs/Model/Routine.md)
- [RoutineBudget](docs/Model/RoutineBudget.md)
- [RoutineCreate](docs/Model/RoutineCreate.md)
- [RoutinePatch](docs/Model/RoutinePatch.md)
- [RoutinesList200Response](docs/Model/RoutinesList200Response.md)
- [RoutinesRun200Response](docs/Model/RoutinesRun200Response.md)
- [RunEvent](docs/Model/RunEvent.md)
- [RuntimeActionResult](docs/Model/RuntimeActionResult.md)
- [RuntimeAddPluginRequest](docs/Model/RuntimeAddPluginRequest.md)
- [RuntimeDocument](docs/Model/RuntimeDocument.md)
- [RuntimeDocumentBridge](docs/Model/RuntimeDocumentBridge.md)
- [RuntimeDocumentProcesses](docs/Model/RuntimeDocumentProcesses.md)
- [RuntimeEngineRequest](docs/Model/RuntimeEngineRequest.md)
- [RuntimePlan](docs/Model/RuntimePlan.md)
- [RuntimePlanLive](docs/Model/RuntimePlanLive.md)
- [RuntimePlugins](docs/Model/RuntimePlugins.md)
- [RuntimePluginsEnginesInner](docs/Model/RuntimePluginsEnginesInner.md)
- [RuntimePluginsRefusedInner](docs/Model/RuntimePluginsRefusedInner.md)
- [RuntimeRecipe](docs/Model/RuntimeRecipe.md)
- [RuntimeRecipeDraft](docs/Model/RuntimeRecipeDraft.md)
- [RuntimeRecipeProjector](docs/Model/RuntimeRecipeProjector.md)
- [RuntimeRecipeQuantsInner](docs/Model/RuntimeRecipeQuantsInner.md)
- [RuntimeServiceRequest](docs/Model/RuntimeServiceRequest.md)
- [Schedule](docs/Model/Schedule.md)
- [SearchFilters](docs/Model/SearchFilters.md)
- [SearchHit](docs/Model/SearchHit.md)
- [SearchRequest](docs/Model/SearchRequest.md)
- [SearchResponse](docs/Model/SearchResponse.md)
- [SearchStatus](docs/Model/SearchStatus.md)
- [SearchStatusBrowser](docs/Model/SearchStatusBrowser.md)
- [SearchStatusBrowserOwn](docs/Model/SearchStatusBrowserOwn.md)
- [SearchStatusBrowserSeparate](docs/Model/SearchStatusBrowserSeparate.md)
- [SearchStatusEnginesInner](docs/Model/SearchStatusEnginesInner.md)
- [SearchStatusEnginesInnerAllowance](docs/Model/SearchStatusEnginesInnerAllowance.md)
- [SearchStatusEnginesInnerWindowsValue](docs/Model/SearchStatusEnginesInnerWindowsValue.md)
- [SearchTrail](docs/Model/SearchTrail.md)
- [SearchTrailAsk](docs/Model/SearchTrailAsk.md)
- [SearchTrailResting](docs/Model/SearchTrailResting.md)
- [SettingsExport](docs/Model/SettingsExport.md)
- [SettingsImport](docs/Model/SettingsImport.md)
- [SettingsImportResult](docs/Model/SettingsImportResult.md)
- [Skill](docs/Model/Skill.md)
- [SkillsFile200Response](docs/Model/SkillsFile200Response.md)
- [SkillsGet200Response](docs/Model/SkillsGet200Response.md)
- [SkillsList200Response](docs/Model/SkillsList200Response.md)
- [SkillsQuarantined200Response](docs/Model/SkillsQuarantined200Response.md)
- [SmartSearchRequest](docs/Model/SmartSearchRequest.md)
- [SmartSearchRequestAllOfFacets](docs/Model/SmartSearchRequestAllOfFacets.md)
- [SmartSearchResponse](docs/Model/SmartSearchResponse.md)
- [TailscaleState](docs/Model/TailscaleState.md)
- [TailscaleStateRow](docs/Model/TailscaleStateRow.md)
- [Task](docs/Model/Task.md)
- [TaskApprovals](docs/Model/TaskApprovals.md)
- [TaskAsk](docs/Model/TaskAsk.md)
- [TaskBrowser](docs/Model/TaskBrowser.md)
- [TaskChoice](docs/Model/TaskChoice.md)
- [TaskCreate](docs/Model/TaskCreate.md)
- [TaskCreateBudget](docs/Model/TaskCreateBudget.md)
- [TaskEvent](docs/Model/TaskEvent.md)
- [TaskLogLine](docs/Model/TaskLogLine.md)
- [TaskNeed](docs/Model/TaskNeed.md)
- [TaskStatus](docs/Model/TaskStatus.md)
- [TaskSummary](docs/Model/TaskSummary.md)
- [TaskTurnsInner](docs/Model/TaskTurnsInner.md)
- [TasksAnswerRequest](docs/Model/TasksAnswerRequest.md)
- [TasksFollowUpRequest](docs/Model/TasksFollowUpRequest.md)
- [TasksFollowUpRequestBudget](docs/Model/TasksFollowUpRequestBudget.md)
- [TasksGet200Response](docs/Model/TasksGet200Response.md)
- [TasksList200Response](docs/Model/TasksList200Response.md)
- [TasksOpenBrowser200Response](docs/Model/TasksOpenBrowser200Response.md)
- [TasksOpenBrowserRequest](docs/Model/TasksOpenBrowserRequest.md)
- [TasksResumeRequest](docs/Model/TasksResumeRequest.md)
- [TasksSetApprovalsRequest](docs/Model/TasksSetApprovalsRequest.md)
- [TasksShowRequest](docs/Model/TasksShowRequest.md)
- [TasksSteerRequest](docs/Model/TasksSteerRequest.md)
- [TasksStreamEvent](docs/Model/TasksStreamEvent.md)
- [TeamRun](docs/Model/TeamRun.md)
- [TeamRunCreate](docs/Model/TeamRunCreate.md)
- [TeamsAnswerRequest](docs/Model/TeamsAnswerRequest.md)
- [TeamsAppendRunEventsRequest](docs/Model/TeamsAppendRunEventsRequest.md)
- [TeamsCheckpoint200Response](docs/Model/TeamsCheckpoint200Response.md)
- [TeamsClaimRequest](docs/Model/TeamsClaimRequest.md)
- [TeamsDecideRequest](docs/Model/TeamsDecideRequest.md)
- [TeamsHandoffRequest](docs/Model/TeamsHandoffRequest.md)
- [TeamsListRuns200Response](docs/Model/TeamsListRuns200Response.md)
- [TeamsPostRequest](docs/Model/TeamsPostRequest.md)
- [TeamsStreamEvent](docs/Model/TeamsStreamEvent.md)
- [ThreadsSend200Response](docs/Model/ThreadsSend200Response.md)
- [ThreadsSendRequest](docs/Model/ThreadsSendRequest.md)
- [ThreadsSendRequestFrom](docs/Model/ThreadsSendRequestFrom.md)
- [Transcription](docs/Model/Transcription.md)
- [TranscriptionSegmentsInner](docs/Model/TranscriptionSegmentsInner.md)
- [VideoProgress](docs/Model/VideoProgress.md)
- [VideoTranscript](docs/Model/VideoTranscript.md)
- [VideoTranscriptRequest](docs/Model/VideoTranscriptRequest.md)
- [VideoTranscriptResponse](docs/Model/VideoTranscriptResponse.md)
- [VideoTranscriptRunning](docs/Model/VideoTranscriptRunning.md)
- [VoiceEmbed200Response](docs/Model/VoiceEmbed200Response.md)
- [WebSearchInquiry](docs/Model/WebSearchInquiry.md)
- [WebSearchInquiryAgreeInner](docs/Model/WebSearchInquiryAgreeInner.md)
- [WebSearchInquiryDifferInner](docs/Model/WebSearchInquiryDifferInner.md)
- [WebSearchInquiryDifferInnerValuesInner](docs/Model/WebSearchInquiryDifferInnerValuesInner.md)
- [WebSearchInquiryFindingsInner](docs/Model/WebSearchInquiryFindingsInner.md)
- [WebSearchRequest](docs/Model/WebSearchRequest.md)
- [WebSearchResponse](docs/Model/WebSearchResponse.md)
- [WebSearchResponseFanout](docs/Model/WebSearchResponseFanout.md)
- [WebSearchResponsePage](docs/Model/WebSearchResponsePage.md)
- [WebSearchResult](docs/Model/WebSearchResult.md)
- [WhoAmI](docs/Model/WhoAmI.md)

## Authorization

Authentication schemes defined for the API:
### gatewayToken

- **Type**: Bearer authentication

### tokenHeader

- **Type**: API key
- **API key parameter name**: X-ChatPanel-Token
- **Location**: HTTP header


## Tests

To run the tests, use:

```bash
composer install
vendor/bin/phpunit
```

## Author



## About this package

This PHP package is automatically generated by the [OpenAPI Generator](https://openapi-generator.tech) project:

- API version: `0.95.0`
    - Generator version: `7.25.0`
- Build package: `org.openapitools.codegen.languages.PhpClientCodegen`
