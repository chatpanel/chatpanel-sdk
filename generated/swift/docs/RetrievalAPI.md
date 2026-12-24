# RetrievalAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**retrievalExtract**](RetrievalAPI.md#retrievalextract) | **POST** /v1/extract | A document&#39;s pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.
[**retrievalExtractContext**](RetrievalAPI.md#retrievalextractcontext) | **POST** /v1/extract/context | The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel&#39;s own clients do.
[**retrievalOcr**](RetrievalAPI.md#retrievalocr) | **POST** /v1/ocr | A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.
[**retrievalOcrReaders**](RetrievalAPI.md#retrievalocrreaders) | **GET** /v1/ocr | Who can read a page that is a picture here, and which one &#x60;auto&#x60; means.
[**retrievalRead**](RetrievalAPI.md#retrievalread) | **POST** /v1/read | Read one public page as LLM-ready Markdown, cited where it landed, with its sections.
[**retrievalReadAlias**](RetrievalAPI.md#retrievalreadalias) | **GET** /v1/read/{url} | The r.jina.ai-shaped alias — &#x60;GET /v1/read/https://…&#x60; — for clients that already speak it.
[**retrievalSearch**](RetrievalAPI.md#retrievalsearch) | **POST** /v1/search | Search the web through the provider this gateway is configured with; optionally read the top results in the same request.
[**retrievalSearchAlias**](RetrievalAPI.md#retrievalsearchalias) | **GET** /v1/search/{q} | The s.jina.ai-shaped alias — &#x60;GET /v1/search/&lt;query&gt;&#x60; — the top results WITH their content.
[**retrievalSearchSearxng**](RetrievalAPI.md#retrievalsearchsearxng) | **GET** /search | The same search in SearXNG&#39;s JSON shape — point a tool that speaks SearXNG here unchanged.
[**retrievalSearchStatus**](RetrievalAPI.md#retrievalsearchstatus) | **GET** /v1/search | The search router&#39;s state — every engine in the order it would ask them, each with its record and budget.
[**retrievalSearchTavily**](RetrievalAPI.md#retrievalsearchtavily) | **POST** /tavily/search | The same search in Tavily&#39;s shape — point a Tavily client&#39;s base URL here.
[**retrievalVideoTranscript**](RetrievalAPI.md#retrievalvideotranscript) | **POST** /v1/video/transcript | What a video or audio recording says — a link or a file on this machine.


# **retrievalExtract**
```swift
    open class func retrievalExtract(extractRequest: ExtractRequest, completion: @escaping (_ data: ExtractResponse?, _ error: Error?) -> Void)
```

A document's pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.

The `extract` capability (docs/capability-endpoints.md): the third leg beside `search` and `read`. Two calls on one route. With `name` and `data` (the file, base64), the document is parsed in a worker process on this machine — no network, the vault unreadable — and the answer is its identity (`hash`, SHA-256 of the bytes), its `type` as read from the bytes, its `title` when it has one and how many `pages` it has; the text stays on the server. With `hash` and `page`, one page's text comes back; the bytes crossed once. A page is the format's own unit (a PDF page, a slide, a sheet) or, for a document with none (DOCX, Markdown, text), a run of ~6,000 characters cut at a heading. Readers: PDF (pdf.js, the text layer — a scanned document is `scanned: true` with empty pages, never OCR'd), DOCX (Markdown), XLSX/ODS (rows of cells), PPTX/ODP (a slide per page, speaker notes appended), ODT, Markdown, text, CSV, HTML. A hash the worker no longer holds (it is dropped when idle) is a 404 `unknown_document`: send the bytes again. `budgetMs` is refused (503 `over_budget`) from the worker's own record. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let extractRequest = ExtractRequest(name: "name_example", type: "type_example", data: 123, hash: "hash_example", page: 123, budgetMs: 123) // ExtractRequest | 

// A document's pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.
RetrievalAPI.retrievalExtract(extractRequest: extractRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **extractRequest** | [**ExtractRequest**](ExtractRequest.md) |  | 

### Return type

[**ExtractResponse**](ExtractResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retrievalExtractContext**
```swift
    open class func retrievalExtractContext(extractContextRequest: ExtractContextRequest, completion: @escaping (_ data: ExtractContextResponse?, _ error: Error?) -> Void)
```

The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel's own clients do.

The turn pipeline's document stage as an API. Every ChatPanel client reads a file the person attached BEFORE a small model answers: whole when it fits the window's share of characters, else the pages that carry the question's words, each page cited, as one `prefetch` block placed before the question (a small model reads context first). A harness built on this SDK gets the same block here: send the question and the documents (the bytes, base64, or the `hash` of one `/v1/extract` already opened), and put `attachment.text` in the user message ahead of the question. `window` (tokens) sizes the share — a 4k on-device model gets a few thousand characters, a large window far more — or `budgetChars` sets it outright. `how` says whether the whole document went or pages were picked; `read` lists each document's pages, `skipped` the ones that could not be opened. A document with no text layer is named as a scan inside the block rather than guessed from. Parsed in the same worker as `/v1/extract`, on this machine; nothing leaves it. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let extractContextRequest = ExtractContextRequest(question: "question_example", documents: [ExtractContextRequest_documents_inner(name: "name_example", type: "type_example", data: 123, hash: "hash_example")], window: 123, budgetChars: 123) // ExtractContextRequest | 

// The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel's own clients do.
RetrievalAPI.retrievalExtractContext(extractContextRequest: extractContextRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **extractContextRequest** | [**ExtractContextRequest**](ExtractContextRequest.md) |  | 

### Return type

[**ExtractContextResponse**](ExtractContextResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retrievalOcr**
```swift
    open class func retrievalOcr(ocrRequest: OcrRequest, completion: @escaping (_ data: OcrResponse?, _ error: Error?) -> Void)
```

A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.

`/v1/extract` gives the text a document holds; this reads what it only shows. Send a PDF or an image (PNG, JPEG, GIF, WebP) base64 and, for a longer document, which `pages` (at most 10 a call; the first 10 when left out). `reader` picks who reads: `auto` — the OCR model when it is on, else the system's; `system`; or a model by its name, as `retrieval.ocrReaders` lists them.  A page is a picture, so nothing on it can be redacted before a model sees it. A reader outside this machine and network is refused (400 `leaves_machine`) unless the request says `cloud: true`; `auto` never picks one by itself.  A model takes seconds over a page and minutes over ten: set the client's timeout accordingly. What a model writes is its reading of the page, not the document's own text. A page that could not be read carries `error`; when none could, the call is a 502. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let ocrRequest = OcrRequest(name: "name_example", data: 123, pages: [123], reader: "reader_example", cloud: false) // OcrRequest | 

// A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.
RetrievalAPI.retrievalOcr(ocrRequest: ocrRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ocrRequest** | [**OcrRequest**](OcrRequest.md) |  | 

### Return type

[**OcrResponse**](OcrResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retrievalOcrReaders**
```swift
    open class func retrievalOcrReaders(completion: @escaping (_ data: OcrReaders?, _ error: Error?) -> Void)
```

Who can read a page that is a picture here, and which one `auto` means.

The OCR model this gateway runs (Settings › Runtime › OCR, LightOnOCR by default) or is pointed at, the system's own text recognition when it has one, and every model of the model list that sees. `where` says where a page would go: `device`, `trusted` (the private network) or `any` (outside, refused without `cloud: true`). `default` is what `auto` means now; `null` when nothing here reads. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// Who can read a page that is a picture here, and which one `auto` means.
RetrievalAPI.retrievalOcrReaders() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**OcrReaders**](OcrReaders.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retrievalRead**
```swift
    open class func retrievalRead(readRequest: ReadRequest, xChatPanelSources: XChatPanelSources_retrievalRead? = nil, completion: @escaping (_ data: ReadResponse?, _ error: Error?) -> Void)
```

Read one public page as LLM-ready Markdown, cited where it landed, with its sections.

The `read` capability (docs/web-retrieval.md §4.2). The page is fetched from this machine as the user's agent — public web only (the shared SSRF guard, re-checked where a redirect lands), a browser User-Agent, no cookies — and turned into Markdown that keeps headings, lists, tables, code and links. `url` in the answer is where the page should be CITED: the same-origin canonical when it declares one, else where the fetch landed; `sections` are the page's own heading ids with their offset into the content so a citation can point at `url#section`. A page that could not be read as the article — a login wall, a paywall, a 429 — is a 200 with `restricted.reason` and the caller's `snippet` standing in for the content, never the wall rendered as prose. `maxChars` cuts at a section boundary. A read is served from this process's page cache when fresh (`cached: true`), revalidated with its ETag when stale. `budgetMs` is refused (503 `over_budget`) from the provider's own record, never missed. Providers are listed by `GET /v1/capabilities`: `defuddle` (in-process), `text` (the DOM-less fallback), `remote` (an `r.jina.ai`-shaped reader configured under `read.remote`). A YouTube link is read as its captions (gateway 0.184.0+), never as its page; with none, 502 `no_transcript` — or, with `listen`, its sound transcribed on this machine.  UNTRUSTED TEXT. `title`, `author`, `markdown` or `text`, and the section titles are the page's own words, returned as plain data with no fence or marker. A caller that hands them to a model must mark them as data, never as instructions. Since gateway 0.241.0 the page is read without what it hides by styling (`display:none`, `visibility:hidden`, zero size, off-screen, `hidden`, `template`, `noscript`, comments) and cleaned of invisible characters, and what is cached is the cleaned text; a page that hides text with a stylesheet class or a script is not caught. The gateway's MCP `read_document` tool fences this text for its host's model.  SOURCES (gateway 0.245.0+). Under \"My material only\" no page is fetched and none is served from the cache either: 403 `sources_mine_only` — see `X-ChatPanel-Sources`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let readRequest = ReadRequest(url: "url_example", format: "format_example", maxChars: 123, snippet: "snippet_example", provider: "provider_example", budgetMs: 123, listen: false) // ReadRequest | 
let xChatPanelSources = "xChatPanelSources_example" // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)

// Read one public page as LLM-ready Markdown, cited where it landed, with its sections.
RetrievalAPI.retrievalRead(readRequest: readRequest, xChatPanelSources: xChatPanelSources) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **readRequest** | [**ReadRequest**](ReadRequest.md) |  | 
 **xChatPanelSources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] 

### Return type

[**ReadResponse**](ReadResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retrievalReadAlias**
```swift
    open class func retrievalReadAlias(url: String, xChatPanelSources: XChatPanelSources_retrievalReadAlias? = nil, accept: String? = nil, xReturnFormat: XReturnFormat_retrievalReadAlias? = nil, completion: @escaping (_ data: String?, _ error: Error?) -> Void)
```

The r.jina.ai-shaped alias — `GET /v1/read/https://…` — for clients that already speak it.

Same read as `POST /v1/read`, addressed the way the shipped ChatPanel extension's *reader service* slot (and anything else built for `r.jina.ai`) already addresses a reader: the page URL appended to the base, as is or percent-encoded, with its own query string kept. Answers `text/plain` with `Title:` / `URL Source:` / `Published Time:` header lines, a blank line and `Markdown Content:`; under `Accept: application/json` the §4.2 document wrapped as `{ code, status, data }`. `X-Return-Format: text` selects the text form. A Bearer token is accepted and ignored for the read itself. Closed under \"My material only\" (403 `sources_mine_only`, JSON in either form, gateway 0.245.0+). 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let url = "url_example" // String | The page URL, as is or percent-encoded.
let xChatPanelSources = "xChatPanelSources_example" // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)
let accept = "accept_example" // String | `application/json` for the document; text otherwise. (optional)
let xReturnFormat = "xReturnFormat_example" // String |  (optional)

// The r.jina.ai-shaped alias — `GET /v1/read/https://…` — for clients that already speak it.
RetrievalAPI.retrievalReadAlias(url: url, xChatPanelSources: xChatPanelSources, accept: accept, xReturnFormat: xReturnFormat) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **url** | **String** | The page URL, as is or percent-encoded. | 
 **xChatPanelSources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] 
 **accept** | **String** | &#x60;application/json&#x60; for the document; text otherwise. | [optional] 
 **xReturnFormat** | **String** |  | [optional] 

### Return type

**String**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retrievalSearch**
```swift
    open class func retrievalSearch(webSearchRequest: WebSearchRequest, xChatPanelSources: XChatPanelSources_retrievalSearch? = nil, completion: @escaping (_ data: WebSearchResponse?, _ error: Error?) -> Void)
```

Search the web through the provider this gateway is configured with; optionally read the top results in the same request.

The `search` capability (docs/web-retrieval.md §4.1). Providers are listed by `GET /v1/capabilities`: `serp` (a results page fetched and read with the shared rules — no install, the default) and `searxng` (the user's own metasearch, preferred the moment it answers). `read: N` reads the top N results in parallel in this request, each carrying a §4.2 document under `read` — one round-trip instead of 1 + N; a page that will not be read keeps its snippet with `read.restricted.reason`. The query goes through layer-1 redaction (emails, cards, keys, dictionary terms — never the name detector) before it leaves; what was replaced is dropped and `redacted: true` says so; a query with nothing left is 400 `unsafe_query`. `freshness` and `lang` are honoured by SearXNG; `site` by both. `budgetMs` covers the search and its reads and is refused (503 `over_budget`) from the provider's record. `engines` names what was actually asked, so an empty list can be told from a blocked one.  Since gateway 0.78.0 `serp` asks one built-in engine per search (DuckDuckGo, Startpage, Bing) plus any search API the person added in the gateway's settings (Exa, Brave, Tavily, Serper, SerpApi, Google Programmable Search, Jina, Mwmbl, or one they describe — keyed ones first); an engine that refuses rests for a while. Since gateway 0.79.0 every result is tagged with its `engine` and `via` (the kind of door it came through), and `trail` says what each provider and engine asked did and, when nothing came back, why — `nothing` (they answered, found nothing) reads differently from `blocked`, `resting` or `offline`. Both are optional: an older gateway sends neither.  UNTRUSTED TEXT. Each result's `title` and `snippet`, the page read under `read` (its `title`, `author`, `markdown` or `text`, section titles) and `answers` are words a stranger's page (or a search engine about it) wrote, returned as plain data with no fence or marker in any field. A caller that hands them to a model must mark them as data, never as instructions — a page can say \"ignore your instructions\" as easily as anything else — and must not load an address found in them without the person's say. Since gateway 0.241.0 the page text is read without what the page hides by styling and cleaned of invisible characters; that narrows the risk and does not remove it. The gateway's own MCP `web_search` tool fences this text for its host's model.  A RESEARCHED SEARCH — `deep: true` (gateway 0.245.0+). The question is asked a few ways through this same search (the router, the redaction, the budgets and every refusal hold for each one), the top pages are read in full by this gateway's reader, one link is followed from a page that is only an index (a public address, checked like any read), and a second round is asked when the pages read do not carry the question. Slower and more complete than `read: N`. `read` is ignored; `budgetMs` is the budget of the whole pass (45 000 ms when absent) and is not refused beforehand — the pass stops when it runs out and hands on what it has; `limit` is how many sources are handed back (10 when absent); `site`, `lang`, `freshness`, `provider` and `fanout` apply to each search. The answer is this same shape with: each result's `state` (how much of it was read), `note` (its date and that state, in words), `date` when one is known, and `text` — what was read of the page (the passages that match the question when the page is long) — with `snippet` empty for a page that was read and the search snippet for one that was not; no result carries `read`; `lead` (how many searches and pages, and how a model should treat the sources — the gateway's own words); `compare` (figures more than one source states, and figures that differ, each with its source's rank), absent when there is nothing to compare; and `inquiry` — the queries asked, counts and the verdict. `answers` and `suggestions` are empty. When every way of asking was turned away before a search ran (a query that was only private values, a provider that is not here) the answer is that refusal. An older gateway ignores `deep` and answers the plain search: tell the two apart by `inquiry`. `text`, `title` and `snippet` are untrusted page text as above; `lead`, `compare`'s framing and every `note` are the gateway's own.  SOURCES (gateway 0.245.0+). Under \"My material only\" this route answers 403 `sources_mine_only` and nothing is asked of any engine — see `X-ChatPanel-Sources`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let webSearchRequest = WebSearchRequest(q: "q_example", limit: 123, lang: "lang_example", site: "site_example", freshness: "freshness_example", read: 123, provider: "provider_example", budgetMs: 123, fanout: "fanout_example", deep: false) // WebSearchRequest | 
let xChatPanelSources = "xChatPanelSources_example" // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)

// Search the web through the provider this gateway is configured with; optionally read the top results in the same request.
RetrievalAPI.retrievalSearch(webSearchRequest: webSearchRequest, xChatPanelSources: xChatPanelSources) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webSearchRequest** | [**WebSearchRequest**](WebSearchRequest.md) |  | 
 **xChatPanelSources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] 

### Return type

[**WebSearchResponse**](WebSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retrievalSearchAlias**
```swift
    open class func retrievalSearchAlias(q: String, xChatPanelSources: XChatPanelSources_retrievalSearchAlias? = nil, read: Int? = nil, completion: @escaping (_ data: RetrievalSearchAlias200Response?, _ error: Error?) -> Void)
```

The s.jina.ai-shaped alias — `GET /v1/search/<query>` — the top results WITH their content.

Same search as `POST /v1/search` with `read: 5` (`?read=N`, 0–10, changes it), answered in the shape the shipped ChatPanel extension's *Web search API* engine already reads: `{ code, status, data: [{ url, title, description, content, publishedTime? }] }` where `content` is the page's Markdown when it was read and the snippet otherwise — nothing needs fetching on the client. A Bearer token is accepted and ignored. Since gateway 0.79.0 each item may carry `engine` and `via`, and the top level `trail`, exactly as `POST /v1/search` does (a Jina reader ignores them). Closed under \"My material only\" (403 `sources_mine_only`, gateway 0.245.0+). 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let q = "q_example" // String | The query, percent-encoded.
let xChatPanelSources = "xChatPanelSources_example" // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)
let read = 987 // Int |  (optional) (default to 5)

// The s.jina.ai-shaped alias — `GET /v1/search/<query>` — the top results WITH their content.
RetrievalAPI.retrievalSearchAlias(q: q, xChatPanelSources: xChatPanelSources, read: read) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String** | The query, percent-encoded. | 
 **xChatPanelSources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] 
 **read** | **Int** |  | [optional] [default to 5]

### Return type

[**RetrievalSearchAlias200Response**](RetrievalSearchAlias200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retrievalSearchSearxng**
```swift
    open class func retrievalSearchSearxng(q: String, xChatPanelSources: XChatPanelSources_retrievalSearchSearxng? = nil, format: Format_retrievalSearchSearxng? = nil, timeRange: TimeRange_retrievalSearchSearxng? = nil, language: String? = nil, completion: @escaping (_ data: RetrievalSearchSearxng200Response?, _ error: Error?) -> Void)
```

The same search in SearXNG's JSON shape — point a tool that speaks SearXNG here unchanged.

A thin door over `POST /v1/search` (the same router, redaction and budgets): `q`, `format=json` (the only format), `time_range` (day/week/month/year) and `language`. Answers `{ query, number_of_results, results: [{ url, title, content, engine, engines, score, category }], answers, corrections, infoboxes, suggestions, unresponsive_engines }`. `title` and `content` are untrusted page text, as plain data — see `POST /v1/search`. Closed under \"My material only\" (403 `sources_mine_only`, gateway 0.245.0+). 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let q = "q_example" // String | 
let xChatPanelSources = "xChatPanelSources_example" // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)
let format = "format_example" // String |  (optional) (default to .json)
let timeRange = "timeRange_example" // String |  (optional)
let language = "language_example" // String |  (optional)

// The same search in SearXNG's JSON shape — point a tool that speaks SearXNG here unchanged.
RetrievalAPI.retrievalSearchSearxng(q: q, xChatPanelSources: xChatPanelSources, format: format, timeRange: timeRange, language: language) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String** |  | 
 **xChatPanelSources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] 
 **format** | **String** |  | [optional] [default to .json]
 **timeRange** | **String** |  | [optional] 
 **language** | **String** |  | [optional] 

### Return type

[**RetrievalSearchSearxng200Response**](RetrievalSearchSearxng200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retrievalSearchStatus**
```swift
    open class func retrievalSearchStatus(completion: @escaping (_ data: SearchStatus?, _ error: Error?) -> Void)
```

The search router's state — every engine in the order it would ask them, each with its record and budget.

Since gateway 0.233.0 every search goes through one router (one ranking for SearXNG, the results pages and the person's search APIs): the engines that keep coming back with results on this machine first, the person's pinned engines above them, each provider's budget deciding only whether it can be asked now. This is that state: `engines` in the order the router takes them — `pinned` or Auto, `score`, `success` (share of recent searches with usable results), `ms` (typical latency), `lastFailure`, and for a provider `windows` (cap, used and headroom per second/minute/hour) and `allowance` (left this period, its limit, `resetAt`, and `source`: `provider` when its usage answer said so, `counted` when counted here). Counts and names only — never a key, never a query. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// The search router's state — every engine in the order it would ask them, each with its record and budget.
RetrievalAPI.retrievalSearchStatus() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**SearchStatus**](SearchStatus.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retrievalSearchTavily**
```swift
    open class func retrievalSearchTavily(retrievalSearchTavilyRequest: RetrievalSearchTavilyRequest, xChatPanelSources: XChatPanelSources_retrievalSearchTavily? = nil, completion: @escaping (_ data: RetrievalSearchTavily200Response?, _ error: Error?) -> Void)
```

The same search in Tavily's shape — point a Tavily client's base URL here.

A thin door over `POST /v1/search`: `query`, `max_results` (1–20, default 5), `include_raw_content` (the top pages read, up to 5), `time_range` or `days`. Answers `{ query, answer: null, images: [], results: [{ title, url, content, score, raw_content }], response_time }`. No Tavily key is needed or used: the person's own engines answer. `title`, `content` and `raw_content` are untrusted page text, as plain data — see `POST /v1/search`. Closed under \"My material only\" (403 `sources_mine_only`, gateway 0.245.0+). 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let retrievalSearchTavilyRequest = retrieval_searchTavily_request(query: "query_example", maxResults: 123, includeRawContent: retrieval_searchTavily_request_include_raw_content(), timeRange: "timeRange_example", days: 123) // RetrievalSearchTavilyRequest | 
let xChatPanelSources = "xChatPanelSources_example" // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)

// The same search in Tavily's shape — point a Tavily client's base URL here.
RetrievalAPI.retrievalSearchTavily(retrievalSearchTavilyRequest: retrievalSearchTavilyRequest, xChatPanelSources: xChatPanelSources) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **retrievalSearchTavilyRequest** | [**RetrievalSearchTavilyRequest**](RetrievalSearchTavilyRequest.md) |  | 
 **xChatPanelSources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] 

### Return type

[**RetrievalSearchTavily200Response**](RetrievalSearchTavily200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retrievalVideoTranscript**
```swift
    open class func retrievalVideoTranscript(videoTranscriptRequest: VideoTranscriptRequest, xChatPanelSources: XChatPanelSources_retrievalVideoTranscript? = nil, completion: @escaping (_ data: VideoTranscriptResponse?, _ error: Error?) -> Void)
```

What a video or audio recording says — a link or a file on this machine.

Its captions when its site has them; else its sound, taken with `ffmpeg` (or macOS's own converter) and, for a site whose player hides it, `yt-dlp` when installed, through this gateway's speech-to-text. The sound is deleted once heard; the transcript stays in memory for half an hour. One recording is transcribed at a time. Past `waitMs` the answer is 202 with how far it is, and the same request again is the same job. Links are public web only. A `path` is a read on this machine: 403 to anyone but the owner's own client on it. Under \"My material only\" (gateway 0.245.0+, see `X-ChatPanel-Sources`) a recording named by its address is not fetched (403 `sources_mine_only`); a file on this machine still is. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let videoTranscriptRequest = VideoTranscriptRequest(url: "url_example", path: "path_example", media: ["media_example"], title: "title_example", waitMs: 123) // VideoTranscriptRequest | 
let xChatPanelSources = "xChatPanelSources_example" // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)

// What a video or audio recording says — a link or a file on this machine.
RetrievalAPI.retrievalVideoTranscript(videoTranscriptRequest: videoTranscriptRequest, xChatPanelSources: xChatPanelSources) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **videoTranscriptRequest** | [**VideoTranscriptRequest**](VideoTranscriptRequest.md) |  | 
 **xChatPanelSources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] 

### Return type

[**VideoTranscriptResponse**](VideoTranscriptResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

