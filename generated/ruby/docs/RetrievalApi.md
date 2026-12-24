# ChatPanel::RetrievalApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**retrieval_extract**](RetrievalApi.md#retrieval_extract) | **POST** /v1/extract | A document&#39;s pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash. |
| [**retrieval_extract_context**](RetrievalApi.md#retrieval_extract_context) | **POST** /v1/extract/context | The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel&#39;s own clients do. |
| [**retrieval_ocr**](RetrievalApi.md#retrieval_ocr) | **POST** /v1/ocr | A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns. |
| [**retrieval_ocr_readers**](RetrievalApi.md#retrieval_ocr_readers) | **GET** /v1/ocr | Who can read a page that is a picture here, and which one &#x60;auto&#x60; means. |
| [**retrieval_read**](RetrievalApi.md#retrieval_read) | **POST** /v1/read | Read one public page as LLM-ready Markdown, cited where it landed, with its sections. |
| [**retrieval_read_alias**](RetrievalApi.md#retrieval_read_alias) | **GET** /v1/read/{url} | The r.jina.ai-shaped alias — &#x60;GET /v1/read/https://…&#x60; — for clients that already speak it. |
| [**retrieval_search**](RetrievalApi.md#retrieval_search) | **POST** /v1/search | Search the web through the provider this gateway is configured with; optionally read the top results in the same request. |
| [**retrieval_search_alias**](RetrievalApi.md#retrieval_search_alias) | **GET** /v1/search/{q} | The s.jina.ai-shaped alias — &#x60;GET /v1/search/&lt;query&gt;&#x60; — the top results WITH their content. |
| [**retrieval_search_searxng**](RetrievalApi.md#retrieval_search_searxng) | **GET** /search | The same search in SearXNG&#39;s JSON shape — point a tool that speaks SearXNG here unchanged. |
| [**retrieval_search_status**](RetrievalApi.md#retrieval_search_status) | **GET** /v1/search | The search router&#39;s state — every engine in the order it would ask them, each with its record and budget. |
| [**retrieval_search_tavily**](RetrievalApi.md#retrieval_search_tavily) | **POST** /tavily/search | The same search in Tavily&#39;s shape — point a Tavily client&#39;s base URL here. |
| [**retrieval_video_transcript**](RetrievalApi.md#retrieval_video_transcript) | **POST** /v1/video/transcript | What a video or audio recording says — a link or a file on this machine. |


## retrieval_extract

> <ExtractResponse> retrieval_extract(extract_request)

A document's pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.

The `extract` capability (docs/capability-endpoints.md): the third leg beside `search` and `read`. Two calls on one route. With `name` and `data` (the file, base64), the document is parsed in a worker process on this machine — no network, the vault unreadable — and the answer is its identity (`hash`, SHA-256 of the bytes), its `type` as read from the bytes, its `title` when it has one and how many `pages` it has; the text stays on the server. With `hash` and `page`, one page's text comes back; the bytes crossed once. A page is the format's own unit (a PDF page, a slide, a sheet) or, for a document with none (DOCX, Markdown, text), a run of ~6,000 characters cut at a heading. Readers: PDF (pdf.js, the text layer — a scanned document is `scanned: true` with empty pages, never OCR'd), DOCX (Markdown), XLSX/ODS (rows of cells), PPTX/ODP (a slide per page, speaker notes appended), ODT, Markdown, text, CSV, HTML. A hash the worker no longer holds (it is dropped when idle) is a 404 `unknown_document`: send the bytes again. `budgetMs` is refused (503 `over_budget`) from the worker's own record. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RetrievalApi.new
extract_request = ChatPanel::ExtractRequest.new # ExtractRequest | 

begin
  # A document's pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.
  result = api_instance.retrieval_extract(extract_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_extract: #{e}"
end
```

#### Using the retrieval_extract_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ExtractResponse>, Integer, Hash)> retrieval_extract_with_http_info(extract_request)

```ruby
begin
  # A document's pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.
  data, status_code, headers = api_instance.retrieval_extract_with_http_info(extract_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ExtractResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_extract_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **extract_request** | [**ExtractRequest**](ExtractRequest.md) |  |  |

### Return type

[**ExtractResponse**](ExtractResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## retrieval_extract_context

> <ExtractContextResponse> retrieval_extract_context(extract_context_request)

The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel's own clients do.

The turn pipeline's document stage as an API. Every ChatPanel client reads a file the person attached BEFORE a small model answers: whole when it fits the window's share of characters, else the pages that carry the question's words, each page cited, as one `prefetch` block placed before the question (a small model reads context first). A harness built on this SDK gets the same block here: send the question and the documents (the bytes, base64, or the `hash` of one `/v1/extract` already opened), and put `attachment.text` in the user message ahead of the question. `window` (tokens) sizes the share — a 4k on-device model gets a few thousand characters, a large window far more — or `budgetChars` sets it outright. `how` says whether the whole document went or pages were picked; `read` lists each document's pages, `skipped` the ones that could not be opened. A document with no text layer is named as a scan inside the block rather than guessed from. Parsed in the same worker as `/v1/extract`, on this machine; nothing leaves it. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RetrievalApi.new
extract_context_request = ChatPanel::ExtractContextRequest.new({question: 'question_example', documents: [ChatPanel::ExtractContextRequestDocumentsInner.new]}) # ExtractContextRequest | 

begin
  # The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel's own clients do.
  result = api_instance.retrieval_extract_context(extract_context_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_extract_context: #{e}"
end
```

#### Using the retrieval_extract_context_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ExtractContextResponse>, Integer, Hash)> retrieval_extract_context_with_http_info(extract_context_request)

```ruby
begin
  # The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel's own clients do.
  data, status_code, headers = api_instance.retrieval_extract_context_with_http_info(extract_context_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ExtractContextResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_extract_context_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **extract_context_request** | [**ExtractContextRequest**](ExtractContextRequest.md) |  |  |

### Return type

[**ExtractContextResponse**](ExtractContextResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## retrieval_ocr

> <OcrResponse> retrieval_ocr(ocr_request)

A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.

`/v1/extract` gives the text a document holds; this reads what it only shows. Send a PDF or an image (PNG, JPEG, GIF, WebP) base64 and, for a longer document, which `pages` (at most 10 a call; the first 10 when left out). `reader` picks who reads: `auto` — the OCR model when it is on, else the system's; `system`; or a model by its name, as `retrieval.ocrReaders` lists them.  A page is a picture, so nothing on it can be redacted before a model sees it. A reader outside this machine and network is refused (400 `leaves_machine`) unless the request says `cloud: true`; `auto` never picks one by itself.  A model takes seconds over a page and minutes over ten: set the client's timeout accordingly. What a model writes is its reading of the page, not the document's own text. A page that could not be read carries `error`; when none could, the call is a 502. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RetrievalApi.new
ocr_request = ChatPanel::OcrRequest.new({data: 'data_example'}) # OcrRequest | 

begin
  # A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.
  result = api_instance.retrieval_ocr(ocr_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_ocr: #{e}"
end
```

#### Using the retrieval_ocr_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<OcrResponse>, Integer, Hash)> retrieval_ocr_with_http_info(ocr_request)

```ruby
begin
  # A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.
  data, status_code, headers = api_instance.retrieval_ocr_with_http_info(ocr_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <OcrResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_ocr_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ocr_request** | [**OcrRequest**](OcrRequest.md) |  |  |

### Return type

[**OcrResponse**](OcrResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## retrieval_ocr_readers

> <OcrReaders> retrieval_ocr_readers

Who can read a page that is a picture here, and which one `auto` means.

The OCR model this gateway runs (Settings › Runtime › OCR, LightOnOCR by default) or is pointed at, the system's own text recognition when it has one, and every model of the model list that sees. `where` says where a page would go: `device`, `trusted` (the private network) or `any` (outside, refused without `cloud: true`). `default` is what `auto` means now; `null` when nothing here reads. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RetrievalApi.new

begin
  # Who can read a page that is a picture here, and which one `auto` means.
  result = api_instance.retrieval_ocr_readers
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_ocr_readers: #{e}"
end
```

#### Using the retrieval_ocr_readers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<OcrReaders>, Integer, Hash)> retrieval_ocr_readers_with_http_info

```ruby
begin
  # Who can read a page that is a picture here, and which one `auto` means.
  data, status_code, headers = api_instance.retrieval_ocr_readers_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <OcrReaders>
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_ocr_readers_with_http_info: #{e}"
end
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


## retrieval_read

> <ReadResponse> retrieval_read(read_request, opts)

Read one public page as LLM-ready Markdown, cited where it landed, with its sections.

The `read` capability (docs/web-retrieval.md §4.2). The page is fetched from this machine as the user's agent — public web only (the shared SSRF guard, re-checked where a redirect lands), a browser User-Agent, no cookies — and turned into Markdown that keeps headings, lists, tables, code and links. `url` in the answer is where the page should be CITED: the same-origin canonical when it declares one, else where the fetch landed; `sections` are the page's own heading ids with their offset into the content so a citation can point at `url#section`. A page that could not be read as the article — a login wall, a paywall, a 429 — is a 200 with `restricted.reason` and the caller's `snippet` standing in for the content, never the wall rendered as prose. `maxChars` cuts at a section boundary. A read is served from this process's page cache when fresh (`cached: true`), revalidated with its ETag when stale. `budgetMs` is refused (503 `over_budget`) from the provider's own record, never missed. Providers are listed by `GET /v1/capabilities`: `defuddle` (in-process), `text` (the DOM-less fallback), `remote` (an `r.jina.ai`-shaped reader configured under `read.remote`). A YouTube link is read as its captions (gateway 0.184.0+), never as its page; with none, 502 `no_transcript` — or, with `listen`, its sound transcribed on this machine.  UNTRUSTED TEXT. `title`, `author`, `markdown` or `text`, and the section titles are the page's own words, returned as plain data with no fence or marker. A caller that hands them to a model must mark them as data, never as instructions. Since gateway 0.241.0 the page is read without what it hides by styling (`display:none`, `visibility:hidden`, zero size, off-screen, `hidden`, `template`, `noscript`, comments) and cleaned of invisible characters, and what is cached is the cleaned text; a page that hides text with a stylesheet class or a script is not caught. The gateway's MCP `read_document` tool fences this text for its host's model.  SOURCES (gateway 0.245.0+). Under \"My material only\" no page is fetched and none is served from the cache either: 403 `sources_mine_only` — see `X-ChatPanel-Sources`. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RetrievalApi.new
read_request = ChatPanel::ReadRequest.new({url: 'url_example'}) # ReadRequest | 
opts = {
  x_chat_panel_sources: 'mine-only' # String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
}

begin
  # Read one public page as LLM-ready Markdown, cited where it landed, with its sections.
  result = api_instance.retrieval_read(read_request, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_read: #{e}"
end
```

#### Using the retrieval_read_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ReadResponse>, Integer, Hash)> retrieval_read_with_http_info(read_request, opts)

```ruby
begin
  # Read one public page as LLM-ready Markdown, cited where it landed, with its sections.
  data, status_code, headers = api_instance.retrieval_read_with_http_info(read_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ReadResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_read_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **read_request** | [**ReadRequest**](ReadRequest.md) |  |  |
| **x_chat_panel_sources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] |

### Return type

[**ReadResponse**](ReadResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## retrieval_read_alias

> String retrieval_read_alias(url, opts)

The r.jina.ai-shaped alias — `GET /v1/read/https://…` — for clients that already speak it.

Same read as `POST /v1/read`, addressed the way the shipped ChatPanel extension's *reader service* slot (and anything else built for `r.jina.ai`) already addresses a reader: the page URL appended to the base, as is or percent-encoded, with its own query string kept. Answers `text/plain` with `Title:` / `URL Source:` / `Published Time:` header lines, a blank line and `Markdown Content:`; under `Accept: application/json` the §4.2 document wrapped as `{ code, status, data }`. `X-Return-Format: text` selects the text form. A Bearer token is accepted and ignored for the read itself. Closed under \"My material only\" (403 `sources_mine_only`, JSON in either form, gateway 0.245.0+). 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RetrievalApi.new
url = 'url_example' # String | The page URL, as is or percent-encoded.
opts = {
  x_chat_panel_sources: 'mine-only', # String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
  accept: 'accept_example', # String | `application/json` for the document; text otherwise.
  x_return_format: 'markdown' # String | 
}

begin
  # The r.jina.ai-shaped alias — `GET /v1/read/https://…` — for clients that already speak it.
  result = api_instance.retrieval_read_alias(url, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_read_alias: #{e}"
end
```

#### Using the retrieval_read_alias_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(String, Integer, Hash)> retrieval_read_alias_with_http_info(url, opts)

```ruby
begin
  # The r.jina.ai-shaped alias — `GET /v1/read/https://…` — for clients that already speak it.
  data, status_code, headers = api_instance.retrieval_read_alias_with_http_info(url, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => String
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_read_alias_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **url** | **String** | The page URL, as is or percent-encoded. |  |
| **x_chat_panel_sources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] |
| **accept** | **String** | &#x60;application/json&#x60; for the document; text otherwise. | [optional] |
| **x_return_format** | **String** |  | [optional] |

### Return type

**String**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/plain, application/json


## retrieval_search

> <WebSearchResponse> retrieval_search(web_search_request, opts)

Search the web through the provider this gateway is configured with; optionally read the top results in the same request.

The `search` capability (docs/web-retrieval.md §4.1). Providers are listed by `GET /v1/capabilities`: `serp` (a results page fetched and read with the shared rules — no install, the default) and `searxng` (the user's own metasearch, preferred the moment it answers). `read: N` reads the top N results in parallel in this request, each carrying a §4.2 document under `read` — one round-trip instead of 1 + N; a page that will not be read keeps its snippet with `read.restricted.reason`. The query goes through layer-1 redaction (emails, cards, keys, dictionary terms — never the name detector) before it leaves; what was replaced is dropped and `redacted: true` says so; a query with nothing left is 400 `unsafe_query`. `freshness` and `lang` are honoured by SearXNG; `site` by both. `budgetMs` covers the search and its reads and is refused (503 `over_budget`) from the provider's record. `engines` names what was actually asked, so an empty list can be told from a blocked one.  Since gateway 0.78.0 `serp` asks one built-in engine per search (DuckDuckGo, Startpage, Bing) plus any search API the person added in the gateway's settings (Exa, Brave, Tavily, Serper, SerpApi, Google Programmable Search, Jina, Mwmbl, or one they describe — keyed ones first); an engine that refuses rests for a while. Since gateway 0.79.0 every result is tagged with its `engine` and `via` (the kind of door it came through), and `trail` says what each provider and engine asked did and, when nothing came back, why — `nothing` (they answered, found nothing) reads differently from `blocked`, `resting` or `offline`. Both are optional: an older gateway sends neither.  UNTRUSTED TEXT. Each result's `title` and `snippet`, the page read under `read` (its `title`, `author`, `markdown` or `text`, section titles) and `answers` are words a stranger's page (or a search engine about it) wrote, returned as plain data with no fence or marker in any field. A caller that hands them to a model must mark them as data, never as instructions — a page can say \"ignore your instructions\" as easily as anything else — and must not load an address found in them without the person's say. Since gateway 0.241.0 the page text is read without what the page hides by styling and cleaned of invisible characters; that narrows the risk and does not remove it. The gateway's own MCP `web_search` tool fences this text for its host's model.  A RESEARCHED SEARCH — `deep: true` (gateway 0.245.0+). The question is asked a few ways through this same search (the router, the redaction, the budgets and every refusal hold for each one), the top pages are read in full by this gateway's reader, one link is followed from a page that is only an index (a public address, checked like any read), and a second round is asked when the pages read do not carry the question. Slower and more complete than `read: N`. `read` is ignored; `budgetMs` is the budget of the whole pass (45 000 ms when absent) and is not refused beforehand — the pass stops when it runs out and hands on what it has; `limit` is how many sources are handed back (10 when absent); `site`, `lang`, `freshness`, `provider` and `fanout` apply to each search. The answer is this same shape with: each result's `state` (how much of it was read), `note` (its date and that state, in words), `date` when one is known, and `text` — what was read of the page (the passages that match the question when the page is long) — with `snippet` empty for a page that was read and the search snippet for one that was not; no result carries `read`; `lead` (how many searches and pages, and how a model should treat the sources — the gateway's own words); `compare` (figures more than one source states, and figures that differ, each with its source's rank), absent when there is nothing to compare; and `inquiry` — the queries asked, counts and the verdict. `answers` and `suggestions` are empty. When every way of asking was turned away before a search ran (a query that was only private values, a provider that is not here) the answer is that refusal. An older gateway ignores `deep` and answers the plain search: tell the two apart by `inquiry`. `text`, `title` and `snippet` are untrusted page text as above; `lead`, `compare`'s framing and every `note` are the gateway's own.  SOURCES (gateway 0.245.0+). Under \"My material only\" this route answers 403 `sources_mine_only` and nothing is asked of any engine — see `X-ChatPanel-Sources`. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RetrievalApi.new
web_search_request = ChatPanel::WebSearchRequest.new({q: 'q_example'}) # WebSearchRequest | 
opts = {
  x_chat_panel_sources: 'mine-only' # String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
}

begin
  # Search the web through the provider this gateway is configured with; optionally read the top results in the same request.
  result = api_instance.retrieval_search(web_search_request, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_search: #{e}"
end
```

#### Using the retrieval_search_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<WebSearchResponse>, Integer, Hash)> retrieval_search_with_http_info(web_search_request, opts)

```ruby
begin
  # Search the web through the provider this gateway is configured with; optionally read the top results in the same request.
  data, status_code, headers = api_instance.retrieval_search_with_http_info(web_search_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <WebSearchResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_search_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **web_search_request** | [**WebSearchRequest**](WebSearchRequest.md) |  |  |
| **x_chat_panel_sources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] |

### Return type

[**WebSearchResponse**](WebSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## retrieval_search_alias

> <RetrievalSearchAlias200Response> retrieval_search_alias(q, opts)

The s.jina.ai-shaped alias — `GET /v1/search/<query>` — the top results WITH their content.

Same search as `POST /v1/search` with `read: 5` (`?read=N`, 0–10, changes it), answered in the shape the shipped ChatPanel extension's *Web search API* engine already reads: `{ code, status, data: [{ url, title, description, content, publishedTime? }] }` where `content` is the page's Markdown when it was read and the snippet otherwise — nothing needs fetching on the client. A Bearer token is accepted and ignored. Since gateway 0.79.0 each item may carry `engine` and `via`, and the top level `trail`, exactly as `POST /v1/search` does (a Jina reader ignores them). Closed under \"My material only\" (403 `sources_mine_only`, gateway 0.245.0+). 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RetrievalApi.new
q = 'q_example' # String | The query, percent-encoded.
opts = {
  x_chat_panel_sources: 'mine-only', # String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
  read: 56 # Integer | 
}

begin
  # The s.jina.ai-shaped alias — `GET /v1/search/<query>` — the top results WITH their content.
  result = api_instance.retrieval_search_alias(q, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_search_alias: #{e}"
end
```

#### Using the retrieval_search_alias_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrievalSearchAlias200Response>, Integer, Hash)> retrieval_search_alias_with_http_info(q, opts)

```ruby
begin
  # The s.jina.ai-shaped alias — `GET /v1/search/<query>` — the top results WITH their content.
  data, status_code, headers = api_instance.retrieval_search_alias_with_http_info(q, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrievalSearchAlias200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_search_alias_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **q** | **String** | The query, percent-encoded. |  |
| **x_chat_panel_sources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] |
| **read** | **Integer** |  | [optional][default to 5] |

### Return type

[**RetrievalSearchAlias200Response**](RetrievalSearchAlias200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieval_search_searxng

> <RetrievalSearchSearxng200Response> retrieval_search_searxng(q, opts)

The same search in SearXNG's JSON shape — point a tool that speaks SearXNG here unchanged.

A thin door over `POST /v1/search` (the same router, redaction and budgets): `q`, `format=json` (the only format), `time_range` (day/week/month/year) and `language`. Answers `{ query, number_of_results, results: [{ url, title, content, engine, engines, score, category }], answers, corrections, infoboxes, suggestions, unresponsive_engines }`. `title` and `content` are untrusted page text, as plain data — see `POST /v1/search`. Closed under \"My material only\" (403 `sources_mine_only`, gateway 0.245.0+). 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RetrievalApi.new
q = 'q_example' # String | 
opts = {
  x_chat_panel_sources: 'mine-only', # String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
  format: 'json', # String | 
  time_range: 'day', # String | 
  language: 'language_example' # String | 
}

begin
  # The same search in SearXNG's JSON shape — point a tool that speaks SearXNG here unchanged.
  result = api_instance.retrieval_search_searxng(q, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_search_searxng: #{e}"
end
```

#### Using the retrieval_search_searxng_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrievalSearchSearxng200Response>, Integer, Hash)> retrieval_search_searxng_with_http_info(q, opts)

```ruby
begin
  # The same search in SearXNG's JSON shape — point a tool that speaks SearXNG here unchanged.
  data, status_code, headers = api_instance.retrieval_search_searxng_with_http_info(q, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrievalSearchSearxng200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_search_searxng_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **q** | **String** |  |  |
| **x_chat_panel_sources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] |
| **format** | **String** |  | [optional][default to &#39;json&#39;] |
| **time_range** | **String** |  | [optional] |
| **language** | **String** |  | [optional] |

### Return type

[**RetrievalSearchSearxng200Response**](RetrievalSearchSearxng200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## retrieval_search_status

> <SearchStatus> retrieval_search_status

The search router's state — every engine in the order it would ask them, each with its record and budget.

Since gateway 0.233.0 every search goes through one router (one ranking for SearXNG, the results pages and the person's search APIs): the engines that keep coming back with results on this machine first, the person's pinned engines above them, each provider's budget deciding only whether it can be asked now. This is that state: `engines` in the order the router takes them — `pinned` or Auto, `score`, `success` (share of recent searches with usable results), `ms` (typical latency), `lastFailure`, and for a provider `windows` (cap, used and headroom per second/minute/hour) and `allowance` (left this period, its limit, `resetAt`, and `source`: `provider` when its usage answer said so, `counted` when counted here). Counts and names only — never a key, never a query. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RetrievalApi.new

begin
  # The search router's state — every engine in the order it would ask them, each with its record and budget.
  result = api_instance.retrieval_search_status
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_search_status: #{e}"
end
```

#### Using the retrieval_search_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchStatus>, Integer, Hash)> retrieval_search_status_with_http_info

```ruby
begin
  # The search router's state — every engine in the order it would ask them, each with its record and budget.
  data, status_code, headers = api_instance.retrieval_search_status_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchStatus>
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_search_status_with_http_info: #{e}"
end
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


## retrieval_search_tavily

> <RetrievalSearchTavily200Response> retrieval_search_tavily(retrieval_search_tavily_request, opts)

The same search in Tavily's shape — point a Tavily client's base URL here.

A thin door over `POST /v1/search`: `query`, `max_results` (1–20, default 5), `include_raw_content` (the top pages read, up to 5), `time_range` or `days`. Answers `{ query, answer: null, images: [], results: [{ title, url, content, score, raw_content }], response_time }`. No Tavily key is needed or used: the person's own engines answer. `title`, `content` and `raw_content` are untrusted page text, as plain data — see `POST /v1/search`. Closed under \"My material only\" (403 `sources_mine_only`, gateway 0.245.0+). 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RetrievalApi.new
retrieval_search_tavily_request = ChatPanel::RetrievalSearchTavilyRequest.new({query: 'query_example'}) # RetrievalSearchTavilyRequest | 
opts = {
  x_chat_panel_sources: 'mine-only' # String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
}

begin
  # The same search in Tavily's shape — point a Tavily client's base URL here.
  result = api_instance.retrieval_search_tavily(retrieval_search_tavily_request, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_search_tavily: #{e}"
end
```

#### Using the retrieval_search_tavily_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RetrievalSearchTavily200Response>, Integer, Hash)> retrieval_search_tavily_with_http_info(retrieval_search_tavily_request, opts)

```ruby
begin
  # The same search in Tavily's shape — point a Tavily client's base URL here.
  data, status_code, headers = api_instance.retrieval_search_tavily_with_http_info(retrieval_search_tavily_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RetrievalSearchTavily200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_search_tavily_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **retrieval_search_tavily_request** | [**RetrievalSearchTavilyRequest**](RetrievalSearchTavilyRequest.md) |  |  |
| **x_chat_panel_sources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] |

### Return type

[**RetrievalSearchTavily200Response**](RetrievalSearchTavily200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## retrieval_video_transcript

> <VideoTranscriptResponse> retrieval_video_transcript(video_transcript_request, opts)

What a video or audio recording says — a link or a file on this machine.

Its captions when its site has them; else its sound, taken with `ffmpeg` (or macOS's own converter) and, for a site whose player hides it, `yt-dlp` when installed, through this gateway's speech-to-text. The sound is deleted once heard; the transcript stays in memory for half an hour. One recording is transcribed at a time. Past `waitMs` the answer is 202 with how far it is, and the same request again is the same job. Links are public web only. A `path` is a read on this machine: 403 to anyone but the owner's own client on it. Under \"My material only\" (gateway 0.245.0+, see `X-ChatPanel-Sources`) a recording named by its address is not fetched (403 `sources_mine_only`); a file on this machine still is. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RetrievalApi.new
video_transcript_request = ChatPanel::VideoTranscriptRequest.new # VideoTranscriptRequest | 
opts = {
  x_chat_panel_sources: 'mine-only' # String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
}

begin
  # What a video or audio recording says — a link or a file on this machine.
  result = api_instance.retrieval_video_transcript(video_transcript_request, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_video_transcript: #{e}"
end
```

#### Using the retrieval_video_transcript_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<VideoTranscriptResponse>, Integer, Hash)> retrieval_video_transcript_with_http_info(video_transcript_request, opts)

```ruby
begin
  # What a video or audio recording says — a link or a file on this machine.
  data, status_code, headers = api_instance.retrieval_video_transcript_with_http_info(video_transcript_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <VideoTranscriptResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling RetrievalApi->retrieval_video_transcript_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **video_transcript_request** | [**VideoTranscriptRequest**](VideoTranscriptRequest.md) |  |  |
| **x_chat_panel_sources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] |

### Return type

[**VideoTranscriptResponse**](VideoTranscriptResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

