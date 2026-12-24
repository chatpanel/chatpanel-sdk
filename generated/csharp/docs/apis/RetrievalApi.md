# ChatPanel.Sdk.Api.RetrievalApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**RetrievalExtract**](RetrievalApi.md#retrievalextract) | **POST** /v1/extract | A document&#39;s pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash. |
| [**RetrievalExtractContext**](RetrievalApi.md#retrievalextractcontext) | **POST** /v1/extract/context | The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel&#39;s own clients do. |
| [**RetrievalOcr**](RetrievalApi.md#retrievalocr) | **POST** /v1/ocr | A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns. |
| [**RetrievalOcrReaders**](RetrievalApi.md#retrievalocrreaders) | **GET** /v1/ocr | Who can read a page that is a picture here, and which one &#x60;auto&#x60; means. |
| [**RetrievalRead**](RetrievalApi.md#retrievalread) | **POST** /v1/read | Read one public page as LLM-ready Markdown, cited where it landed, with its sections. |
| [**RetrievalReadAlias**](RetrievalApi.md#retrievalreadalias) | **GET** /v1/read/{url} | The r.jina.ai-shaped alias — &#x60;GET /v1/read/https://…&#x60; — for clients that already speak it. |
| [**RetrievalSearch**](RetrievalApi.md#retrievalsearch) | **POST** /v1/search | Search the web through the provider this gateway is configured with; optionally read the top results in the same request. |
| [**RetrievalSearchAlias**](RetrievalApi.md#retrievalsearchalias) | **GET** /v1/search/{q} | The s.jina.ai-shaped alias — &#x60;GET /v1/search/&lt;query&gt;&#x60; — the top results WITH their content. |
| [**RetrievalSearchSearxng**](RetrievalApi.md#retrievalsearchsearxng) | **GET** /search | The same search in SearXNG&#39;s JSON shape — point a tool that speaks SearXNG here unchanged. |
| [**RetrievalSearchStatus**](RetrievalApi.md#retrievalsearchstatus) | **GET** /v1/search | The search router&#39;s state — every engine in the order it would ask them, each with its record and budget. |
| [**RetrievalSearchTavily**](RetrievalApi.md#retrievalsearchtavily) | **POST** /tavily/search | The same search in Tavily&#39;s shape — point a Tavily client&#39;s base URL here. |
| [**RetrievalVideoTranscript**](RetrievalApi.md#retrievalvideotranscript) | **POST** /v1/video/transcript | What a video or audio recording says — a link or a file on this machine. |

<a id="retrievalextract"></a>
# **RetrievalExtract**
> ExtractResponse RetrievalExtract (ExtractRequest extractRequest)

A document's pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.

The `extract` capability (docs/capability-endpoints.md): the third leg beside `search` and `read`. Two calls on one route. With `name` and `data` (the file, base64), the document is parsed in a worker process on this machine — no network, the vault unreadable — and the answer is its identity (`hash`, SHA-256 of the bytes), its `type` as read from the bytes, its `title` when it has one and how many `pages` it has; the text stays on the server. With `hash` and `page`, one page's text comes back; the bytes crossed once. A page is the format's own unit (a PDF page, a slide, a sheet) or, for a document with none (DOCX, Markdown, text), a run of ~6,000 characters cut at a heading. Readers: PDF (pdf.js, the text layer — a scanned document is `scanned: true` with empty pages, never OCR'd), DOCX (Markdown), XLSX/ODS (rows of cells), PPTX/ODP (a slide per page, speaker notes appended), ODT, Markdown, text, CSV, HTML. A hash the worker no longer holds (it is dropped when idle) is a 404 `unknown_document`: send the bytes again. `budgetMs` is refused (503 `over_budget`) from the worker's own record. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **extractRequest** | [**ExtractRequest**](ExtractRequest.md) |  |  |

### Return type

[**ExtractResponse**](ExtractResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The document opened (hash, type, pages) — or, with &#x60;page&#x60;, that page&#39;s text. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | The hash is not open in the worker (&#x60;unknown_document&#x60;) — send the bytes again. |  -  |
| **413** | The document is over the 64 MB limit (&#x60;too_large&#x60;). |  -  |
| **415** | No reader for these bytes (&#x60;unsupported&#x60;). |  -  |
| **503** | The budget cannot be met (&#x60;over_budget&#x60;, with &#x60;predictedMs&#x60;). |  -  |
| **504** | The parse took too long and the worker was restarted (&#x60;extract_timeout&#x60;). |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="retrievalextractcontext"></a>
# **RetrievalExtractContext**
> ExtractContextResponse RetrievalExtractContext (ExtractContextRequest extractContextRequest)

The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel's own clients do.

The turn pipeline's document stage as an API. Every ChatPanel client reads a file the person attached BEFORE a small model answers: whole when it fits the window's share of characters, else the pages that carry the question's words, each page cited, as one `prefetch` block placed before the question (a small model reads context first). A harness built on this SDK gets the same block here: send the question and the documents (the bytes, base64, or the `hash` of one `/v1/extract` already opened), and put `attachment.text` in the user message ahead of the question. `window` (tokens) sizes the share — a 4k on-device model gets a few thousand characters, a large window far more — or `budgetChars` sets it outright. `how` says whether the whole document went or pages were picked; `read` lists each document's pages, `skipped` the ones that could not be opened. A document with no text layer is named as a scan inside the block rather than guessed from. Parsed in the same worker as `/v1/extract`, on this machine; nothing leaves it. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **extractContextRequest** | [**ExtractContextRequest**](ExtractContextRequest.md) |  |  |

### Return type

[**ExtractContextResponse**](ExtractContextResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The block to put before the question, and what was read. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | A &#x60;hash&#x60; is not open in the worker (&#x60;unknown_document&#x60;) — send the bytes again. |  -  |
| **413** | A document is over the 64 MB limit (&#x60;too_large&#x60;). |  -  |
| **415** | No reader for these bytes (&#x60;unsupported&#x60;). |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="retrievalocr"></a>
# **RetrievalOcr**
> OcrResponse RetrievalOcr (OcrRequest ocrRequest)

A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.

`/v1/extract` gives the text a document holds; this reads what it only shows. Send a PDF or an image (PNG, JPEG, GIF, WebP) base64 and, for a longer document, which `pages` (at most 10 a call; the first 10 when left out). `reader` picks who reads: `auto` — the OCR model when it is on, else the system's; `system`; or a model by its name, as `retrieval.ocrReaders` lists them.  A page is a picture, so nothing on it can be redacted before a model sees it. A reader outside this machine and network is refused (400 `leaves_machine`) unless the request says `cloud: true`; `auto` never picks one by itself.  A model takes seconds over a page and minutes over ten: set the client's timeout accordingly. What a model writes is its reading of the page, not the document's own text. A page that could not be read carries `error`; when none could, the call is a 502. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **ocrRequest** | [**OcrRequest**](OcrRequest.md) |  |  |

### Return type

[**OcrResponse**](OcrResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The pages, in the order asked. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **409** | Nothing here can read as asked (&#x60;no_reader&#x60;) — no OCR model on, or no such model. |  -  |
| **415** | No pages can be drawn from these bytes (&#x60;unsupported&#x60;). |  -  |
| **502** | The reader failed on every page (&#x60;reader_error&#x60;). |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="retrievalocrreaders"></a>
# **RetrievalOcrReaders**
> OcrReaders RetrievalOcrReaders ()

Who can read a page that is a picture here, and which one `auto` means.

The OCR model this gateway runs (Settings › Runtime › OCR, LightOnOCR by default) or is pointed at, the system's own text recognition when it has one, and every model of the model list that sees. `where` says where a page would go: `device`, `trusted` (the private network) or `any` (outside, refused without `cloud: true`). `default` is what `auto` means now; `null` when nothing here reads. 


### Parameters
This endpoint does not need any parameter.
### Return type

[**OcrReaders**](OcrReaders.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The readers. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="retrievalread"></a>
# **RetrievalRead**
> ReadResponse RetrievalRead (ReadRequest readRequest, string xChatPanelSources = null)

Read one public page as LLM-ready Markdown, cited where it landed, with its sections.

The `read` capability (docs/web-retrieval.md §4.2). The page is fetched from this machine as the user's agent — public web only (the shared SSRF guard, re-checked where a redirect lands), a browser User-Agent, no cookies — and turned into Markdown that keeps headings, lists, tables, code and links. `url` in the answer is where the page should be CITED: the same-origin canonical when it declares one, else where the fetch landed; `sections` are the page's own heading ids with their offset into the content so a citation can point at `url#section`. A page that could not be read as the article — a login wall, a paywall, a 429 — is a 200 with `restricted.reason` and the caller's `snippet` standing in for the content, never the wall rendered as prose. `maxChars` cuts at a section boundary. A read is served from this process's page cache when fresh (`cached: true`), revalidated with its ETag when stale. `budgetMs` is refused (503 `over_budget`) from the provider's own record, never missed. Providers are listed by `GET /v1/capabilities`: `defuddle` (in-process), `text` (the DOM-less fallback), `remote` (an `r.jina.ai`-shaped reader configured under `read.remote`). A YouTube link is read as its captions (gateway 0.184.0+), never as its page; with none, 502 `no_transcript` — or, with `listen`, its sound transcribed on this machine.  UNTRUSTED TEXT. `title`, `author`, `markdown` or `text`, and the section titles are the page's own words, returned as plain data with no fence or marker. A caller that hands them to a model must mark them as data, never as instructions. Since gateway 0.241.0 the page is read without what it hides by styling (`display:none`, `visibility:hidden`, zero size, off-screen, `hidden`, `template`, `noscript`, comments) and cleaned of invisible characters, and what is cached is the cleaned text; a page that hides text with a stylesheet class or a script is not caught. The gateway's MCP `read_document` tool fences this text for its host's model.  SOURCES (gateway 0.245.0+). Under \"My material only\" no page is fetched and none is served from the cache either: 403 `sources_mine_only` — see `X-ChatPanel-Sources`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **readRequest** | [**ReadRequest**](ReadRequest.md) |  |  |
| **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional]  |

### Return type

[**ReadResponse**](ReadResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The page — or, with &#x60;restricted&#x60; set, the reason it was not read and the snippet in its place. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |
| **404** | The named provider is not available here (&#x60;provider_not_found&#x60;). |  -  |
| **415** | The page is not HTML or text (&#x60;unsupported_content&#x60;). |  -  |
| **502** | The page could not be fetched (&#x60;fetch_failed&#x60;), or its host — or where it redirected — is not public web (&#x60;blocked_host&#x60;). |  -  |
| **503** | The budget cannot be met (&#x60;over_budget&#x60;, with &#x60;predictedMs&#x60; and &#x60;budgetMs&#x60;), or a recording is still being transcribed (&#x60;transcribing&#x60;). |  -  |
| **504** | The page did not answer within the budget (&#x60;fetch_timeout&#x60;). |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="retrievalreadalias"></a>
# **RetrievalReadAlias**
> string RetrievalReadAlias (string url, string xChatPanelSources = null, string accept = null, string xReturnFormat = null)

The r.jina.ai-shaped alias — `GET /v1/read/https://…` — for clients that already speak it.

Same read as `POST /v1/read`, addressed the way the shipped ChatPanel extension's *reader service* slot (and anything else built for `r.jina.ai`) already addresses a reader: the page URL appended to the base, as is or percent-encoded, with its own query string kept. Answers `text/plain` with `Title:` / `URL Source:` / `Published Time:` header lines, a blank line and `Markdown Content:`; under `Accept: application/json` the §4.2 document wrapped as `{ code, status, data }`. `X-Return-Format: text` selects the text form. A Bearer token is accepted and ignored for the read itself. Closed under \"My material only\" (403 `sources_mine_only`, JSON in either form, gateway 0.245.0+). 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **url** | **string** | The page URL, as is or percent-encoded. |  |
| **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional]  |
| **accept** | **string** | &#x60;application/json&#x60; for the document; text otherwise. | [optional]  |
| **xReturnFormat** | **string** |  | [optional]  |

### Return type

**string**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The page. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |
| **502** | An error, in the gateway&#39;s words. |  -  |
| **503** | An error, in the gateway&#39;s words. |  -  |
| **504** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="retrievalsearch"></a>
# **RetrievalSearch**
> WebSearchResponse RetrievalSearch (WebSearchRequest webSearchRequest, string xChatPanelSources = null)

Search the web through the provider this gateway is configured with; optionally read the top results in the same request.

The `search` capability (docs/web-retrieval.md §4.1). Providers are listed by `GET /v1/capabilities`: `serp` (a results page fetched and read with the shared rules — no install, the default) and `searxng` (the user's own metasearch, preferred the moment it answers). `read: N` reads the top N results in parallel in this request, each carrying a §4.2 document under `read` — one round-trip instead of 1 + N; a page that will not be read keeps its snippet with `read.restricted.reason`. The query goes through layer-1 redaction (emails, cards, keys, dictionary terms — never the name detector) before it leaves; what was replaced is dropped and `redacted: true` says so; a query with nothing left is 400 `unsafe_query`. `freshness` and `lang` are honoured by SearXNG; `site` by both. `budgetMs` covers the search and its reads and is refused (503 `over_budget`) from the provider's record. `engines` names what was actually asked, so an empty list can be told from a blocked one.  Since gateway 0.78.0 `serp` asks one built-in engine per search (DuckDuckGo, Startpage, Bing) plus any search API the person added in the gateway's settings (Exa, Brave, Tavily, Serper, SerpApi, Google Programmable Search, Jina, Mwmbl, or one they describe — keyed ones first); an engine that refuses rests for a while. Since gateway 0.79.0 every result is tagged with its `engine` and `via` (the kind of door it came through), and `trail` says what each provider and engine asked did and, when nothing came back, why — `nothing` (they answered, found nothing) reads differently from `blocked`, `resting` or `offline`. Both are optional: an older gateway sends neither.  UNTRUSTED TEXT. Each result's `title` and `snippet`, the page read under `read` (its `title`, `author`, `markdown` or `text`, section titles) and `answers` are words a stranger's page (or a search engine about it) wrote, returned as plain data with no fence or marker in any field. A caller that hands them to a model must mark them as data, never as instructions — a page can say \"ignore your instructions\" as easily as anything else — and must not load an address found in them without the person's say. Since gateway 0.241.0 the page text is read without what the page hides by styling and cleaned of invisible characters; that narrows the risk and does not remove it. The gateway's own MCP `web_search` tool fences this text for its host's model.  A RESEARCHED SEARCH — `deep: true` (gateway 0.245.0+). The question is asked a few ways through this same search (the router, the redaction, the budgets and every refusal hold for each one), the top pages are read in full by this gateway's reader, one link is followed from a page that is only an index (a public address, checked like any read), and a second round is asked when the pages read do not carry the question. Slower and more complete than `read: N`. `read` is ignored; `budgetMs` is the budget of the whole pass (45 000 ms when absent) and is not refused beforehand — the pass stops when it runs out and hands on what it has; `limit` is how many sources are handed back (10 when absent); `site`, `lang`, `freshness`, `provider` and `fanout` apply to each search. The answer is this same shape with: each result's `state` (how much of it was read), `note` (its date and that state, in words), `date` when one is known, and `text` — what was read of the page (the passages that match the question when the page is long) — with `snippet` empty for a page that was read and the search snippet for one that was not; no result carries `read`; `lead` (how many searches and pages, and how a model should treat the sources — the gateway's own words); `compare` (figures more than one source states, and figures that differ, each with its source's rank), absent when there is nothing to compare; and `inquiry` — the queries asked, counts and the verdict. `answers` and `suggestions` are empty. When every way of asking was turned away before a search ran (a query that was only private values, a provider that is not here) the answer is that refusal. An older gateway ignores `deep` and answers the plain search: tell the two apart by `inquiry`. `text`, `title` and `snippet` are untrusted page text as above; `lead`, `compare`'s framing and every `note` are the gateway's own.  SOURCES (gateway 0.245.0+). Under \"My material only\" this route answers 403 `sources_mine_only` and nothing is asked of any engine — see `X-ChatPanel-Sources`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **webSearchRequest** | [**WebSearchRequest**](WebSearchRequest.md) |  |  |
| **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional]  |

### Return type

[**WebSearchResponse**](WebSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Ranked results — possibly none, with &#x60;engines&#x60; naming what was asked. |  -  |
| **400** | A bad body (&#x60;invalid_request&#x60;), or a query that was only private values (&#x60;unsafe_query&#x60;). |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |
| **404** | The named provider is not available here (&#x60;provider_not_found&#x60;). |  -  |
| **502** | The provider failed (&#x60;provider_failed&#x60; — a SearXNG 403/429 names the settings fix). |  -  |
| **503** | The budget cannot be met (&#x60;over_budget&#x60;). |  -  |
| **504** | The provider did not answer within the budget (&#x60;fetch_timeout&#x60;). |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="retrievalsearchalias"></a>
# **RetrievalSearchAlias**
> RetrievalSearchAlias200Response RetrievalSearchAlias (string q, string xChatPanelSources = null, int read = null)

The s.jina.ai-shaped alias — `GET /v1/search/<query>` — the top results WITH their content.

Same search as `POST /v1/search` with `read: 5` (`?read=N`, 0–10, changes it), answered in the shape the shipped ChatPanel extension's *Web search API* engine already reads: `{ code, status, data: [{ url, title, description, content, publishedTime? }] }` where `content` is the page's Markdown when it was read and the snippet otherwise — nothing needs fetching on the client. A Bearer token is accepted and ignored. Since gateway 0.79.0 each item may carry `engine` and `via`, and the top level `trail`, exactly as `POST /v1/search` does (a Jina reader ignores them). Closed under \"My material only\" (403 `sources_mine_only`, gateway 0.245.0+). 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **q** | **string** | The query, percent-encoded. |  |
| **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional]  |
| **read** | **int** |  | [optional] [default to 5] |

### Return type

[**RetrievalSearchAlias200Response**](RetrievalSearchAlias200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The results with content. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |
| **502** | An error, in the gateway&#39;s words. |  -  |
| **503** | An error, in the gateway&#39;s words. |  -  |
| **504** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="retrievalsearchsearxng"></a>
# **RetrievalSearchSearxng**
> RetrievalSearchSearxng200Response RetrievalSearchSearxng (string q, string xChatPanelSources = null, string format = null, string timeRange = null, string language = null)

The same search in SearXNG's JSON shape — point a tool that speaks SearXNG here unchanged.

A thin door over `POST /v1/search` (the same router, redaction and budgets): `q`, `format=json` (the only format), `time_range` (day/week/month/year) and `language`. Answers `{ query, number_of_results, results: [{ url, title, content, engine, engines, score, category }], answers, corrections, infoboxes, suggestions, unresponsive_engines }`. `title` and `content` are untrusted page text, as plain data — see `POST /v1/search`. Closed under \"My material only\" (403 `sources_mine_only`, gateway 0.245.0+). 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **q** | **string** |  |  |
| **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional]  |
| **format** | **string** |  | [optional] [default to json] |
| **timeRange** | **string** |  | [optional]  |
| **language** | **string** |  | [optional]  |

### Return type

[**RetrievalSearchSearxng200Response**](RetrievalSearchSearxng200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | SearXNG-shaped results. |  -  |
| **400** | Not &#x60;format&#x3D;json&#x60;, or a bad query (&#x60;invalid_request&#x60;, &#x60;unsafe_query&#x60;). |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="retrievalsearchstatus"></a>
# **RetrievalSearchStatus**
> SearchStatus RetrievalSearchStatus ()

The search router's state — every engine in the order it would ask them, each with its record and budget.

Since gateway 0.233.0 every search goes through one router (one ranking for SearXNG, the results pages and the person's search APIs): the engines that keep coming back with results on this machine first, the person's pinned engines above them, each provider's budget deciding only whether it can be asked now. This is that state: `engines` in the order the router takes them — `pinned` or Auto, `score`, `success` (share of recent searches with usable results), `ms` (typical latency), `lastFailure`, and for a provider `windows` (cap, used and headroom per second/minute/hour) and `allowance` (left this period, its limit, `resetAt`, and `source`: `provider` when its usage answer said so, `counted` when counted here). Counts and names only — never a key, never a query. 


### Parameters
This endpoint does not need any parameter.
### Return type

[**SearchStatus**](SearchStatus.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The ranking and budgets. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="retrievalsearchtavily"></a>
# **RetrievalSearchTavily**
> RetrievalSearchTavily200Response RetrievalSearchTavily (RetrievalSearchTavilyRequest retrievalSearchTavilyRequest, string xChatPanelSources = null)

The same search in Tavily's shape — point a Tavily client's base URL here.

A thin door over `POST /v1/search`: `query`, `max_results` (1–20, default 5), `include_raw_content` (the top pages read, up to 5), `time_range` or `days`. Answers `{ query, answer: null, images: [], results: [{ title, url, content, score, raw_content }], response_time }`. No Tavily key is needed or used: the person's own engines answer. `title`, `content` and `raw_content` are untrusted page text, as plain data — see `POST /v1/search`. Closed under \"My material only\" (403 `sources_mine_only`, gateway 0.245.0+). 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **retrievalSearchTavilyRequest** | [**RetrievalSearchTavilyRequest**](RetrievalSearchTavilyRequest.md) |  |  |
| **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional]  |

### Return type

[**RetrievalSearchTavily200Response**](RetrievalSearchTavily200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Tavily-shaped results. |  -  |
| **400** | A bad body (&#x60;invalid_request&#x60;, &#x60;unsafe_query&#x60;). |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="retrievalvideotranscript"></a>
# **RetrievalVideoTranscript**
> VideoTranscriptResponse RetrievalVideoTranscript (VideoTranscriptRequest videoTranscriptRequest, string xChatPanelSources = null)

What a video or audio recording says — a link or a file on this machine.

Its captions when its site has them; else its sound, taken with `ffmpeg` (or macOS's own converter) and, for a site whose player hides it, `yt-dlp` when installed, through this gateway's speech-to-text. The sound is deleted once heard; the transcript stays in memory for half an hour. One recording is transcribed at a time. Past `waitMs` the answer is 202 with how far it is, and the same request again is the same job. Links are public web only. A `path` is a read on this machine: 403 to anyone but the owner's own client on it. Under \"My material only\" (gateway 0.245.0+, see `X-ChatPanel-Sources`) a recording named by its address is not fetched (403 `sources_mine_only`); a file on this machine still is. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **videoTranscriptRequest** | [**VideoTranscriptRequest**](VideoTranscriptRequest.md) |  |  |
| **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional]  |

### Return type

[**VideoTranscriptResponse**](VideoTranscriptResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The transcript. |  -  |
| **202** | Still being transcribed. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | A &#x60;path&#x60; from a caller that may not read this machine (&#x60;forbidden&#x60;), a file that is withheld (&#x60;refused&#x60;), speech-to-text switched off (&#x60;stt_disabled&#x60;), or a link asked for under \&quot;My material only\&quot; (&#x60;sources_mine_only&#x60;, gateway 0.245.0+). |  -  |
| **404** | There is no file at that path (&#x60;not_found&#x60;). |  -  |
| **502** | It could not be heard, and the message says why (&#x60;no_sound&#x60;, &#x60;no_speech&#x60;, &#x60;sign_in&#x60;, &#x60;tool_missing&#x60;, &#x60;too_large&#x60;). |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

