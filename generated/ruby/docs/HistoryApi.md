# ChatPanel::HistoryApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**history_facets**](HistoryApi.md#history_facets) | **GET** /v1/history/facets | One meeting, chat or note&#39;s facets and its guide. |
| [**history_get**](HistoryApi.md#history_get) | **GET** /v1/history/get | One full warm record, optionally paged by characters. |
| [**history_index_sweep**](HistoryApi.md#history_index_sweep) | **POST** /v1/index/sweep | Find (and with &#x60;apply&#x60;, remove) index entries whose source is gone. |
| [**history_ingest**](HistoryApi.md#history_ingest) | **POST** /v1/history/ingest | Push flattened (lossy) records into the warm index. |
| [**history_links**](HistoryApi.md#history_links) | **GET** /v1/history/links | Which records are about the same thing, and the named groups they make. |
| [**history_list**](HistoryApi.md#history_list) | **GET** /v1/history/list | A page of the warm index — metadata only, no bodies. |
| [**history_put_records**](HistoryApi.md#history_put_records) | **PUT** /v1/history/records | Push whole records; the gateway derives the searchable text itself. |
| [**history_records**](HistoryApi.md#history_records) | **GET** /v1/history/records | WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included. |
| [**history_related**](HistoryApi.md#history_related) | **GET** /v1/history/related | The records about the same thing as one record, then leads. |
| [**history_research**](HistoryApi.md#history_research) | **POST** /v1/research | A question about the person&#39;s own data, researched over the whole store. |
| [**history_search**](HistoryApi.md#history_search) | **POST** /v1/history/search | One keyword query over the warm index. |
| [**history_smart_search**](HistoryApi.md#history_smart_search) | **POST** /v1/history/smart-search | Several phrasings at once, rank-fused; briefs lead. |
| [**history_status**](HistoryApi.md#history_status) | **GET** /v1/history/status | Size and freshness of the warm index (and the lossless tier from 0.10.0). |
| [**history_stream**](HistoryApi.md#history_stream) | **GET** /v1/history/stream | Live record changes — &#x60;hello&#x60; once, then a &#x60;records&#x60; event per change. |


## history_facets

> <HistoryFacets200Response> history_facets(id)

One meeting, chat or note's facets and its guide.

Read from the record itself, by rule (no model): who spoke and how much, what each line does (decides, takes on, asks, leaves unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern), what it carries, its topics — and the guide built from them: what was decided, what is owed by whom, what was disputed, the questions left open, who led each part, the longest back-and-forths, counted facets whose values select the record's lines. Every line names its unit indices. A personal read, gated as every history read is. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new
id = 'id_example' # String | 

begin
  # One meeting, chat or note's facets and its guide.
  result = api_instance.history_facets(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_facets: #{e}"
end
```

#### Using the history_facets_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<HistoryFacets200Response>, Integer, Hash)> history_facets_with_http_info(id)

```ruby
begin
  # One meeting, chat or note's facets and its guide.
  data, status_code, headers = api_instance.history_facets_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <HistoryFacets200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_facets_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**HistoryFacets200Response**](HistoryFacets200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## history_get

> <HistoryGet200Response> history_get(id, opts)

One full warm record, optionally paged by characters.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new
id = 'id_example' # String | 
opts = {
  max_chars: 56, # Integer | Page a long transcript instead of pulling it all.
  offset: 56 # Integer | 
}

begin
  # One full warm record, optionally paged by characters.
  result = api_instance.history_get(id, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_get: #{e}"
end
```

#### Using the history_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<HistoryGet200Response>, Integer, Hash)> history_get_with_http_info(id, opts)

```ruby
begin
  # One full warm record, optionally paged by characters.
  data, status_code, headers = api_instance.history_get_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <HistoryGet200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **max_chars** | **Integer** | Page a long transcript instead of pulling it all. | [optional] |
| **offset** | **Integer** |  | [optional][default to 0] |

### Return type

[**HistoryGet200Response**](HistoryGet200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## history_index_sweep

> <HistoryIndexSweep200Response> history_index_sweep(opts)

Find (and with `apply`, remove) index entries whose source is gone.

When a source is deleted (a chat, note, meeting or brief; a knowledge base or one of its documents), every index built from it goes with it. This sweep finds what an older build left behind, by the shared rule (events source-purge.js): a search entry, an earlier note version or a title kept for a record the library holds as a tombstone; a binder member that is a tombstone; a base's passages, vectors and proposed notes of a document it no longer holds; a base folder that is only the sync state of a bucket source no longer configured; the audio kept of a meeting that is a tombstone (0.238.0+, `kept-audio`). Entries whose source is merely not here (not synced yet, pushed to the flat index only) are counted under `ambiguous` and never removed. A dry run unless `apply` is true. Never removes a source and never reads a backup. Counts only — no id, title or text. The owner on this computer only. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure API key authorization: tokenHeader
  config.api_key['X-ChatPanel-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-ChatPanel-Token'] = 'Bearer'

  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new
opts = {
  history_index_sweep_request: ChatPanel::HistoryIndexSweepRequest.new # HistoryIndexSweepRequest | 
}

begin
  # Find (and with `apply`, remove) index entries whose source is gone.
  result = api_instance.history_index_sweep(opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_index_sweep: #{e}"
end
```

#### Using the history_index_sweep_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<HistoryIndexSweep200Response>, Integer, Hash)> history_index_sweep_with_http_info(opts)

```ruby
begin
  # Find (and with `apply`, remove) index entries whose source is gone.
  data, status_code, headers = api_instance.history_index_sweep_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <HistoryIndexSweep200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_index_sweep_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **history_index_sweep_request** | [**HistoryIndexSweepRequest**](HistoryIndexSweepRequest.md) |  | [optional] |

### Return type

[**HistoryIndexSweep200Response**](HistoryIndexSweep200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## history_ingest

> <HistoryIngest200Response> history_ingest(ingest_request)

Push flattened (lossy) records into the warm index.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure API key authorization: tokenHeader
  config.api_key['X-ChatPanel-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-ChatPanel-Token'] = 'Bearer'

  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new
ingest_request = ChatPanel::IngestRequest.new # IngestRequest | 

begin
  # Push flattened (lossy) records into the warm index.
  result = api_instance.history_ingest(ingest_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_ingest: #{e}"
end
```

#### Using the history_ingest_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<HistoryIngest200Response>, Integer, Hash)> history_ingest_with_http_info(ingest_request)

```ruby
begin
  # Push flattened (lossy) records into the warm index.
  data, status_code, headers = api_instance.history_ingest_with_http_info(ingest_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <HistoryIngest200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_ingest_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ingest_request** | [**IngestRequest**](IngestRequest.md) |  |  |

### Return type

[**HistoryIngest200Response**](HistoryIngest200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## history_links

> <HistoryLinks200Response> history_links(opts)

Which records are about the same thing, and the named groups they make.

The library's links, worked out here once for every client from the records themselves; nothing is sent anywhere. Each link once, with its strength; each group — three records or more, nearly all joined with each other — under a topic that fits every one of them (a group nothing names is left out: its records keep their links). Record ids and group names only, never a title or text. `ready: false` until the first run over the library has ended. A deleted record leaves no link and no place in a group. A personal read, gated as every history read is. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new
opts = {
  kind: 'chat' # String | Links and groups among records of one kind; all kinds when absent.
}

begin
  # Which records are about the same thing, and the named groups they make.
  result = api_instance.history_links(opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_links: #{e}"
end
```

#### Using the history_links_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<HistoryLinks200Response>, Integer, Hash)> history_links_with_http_info(opts)

```ruby
begin
  # Which records are about the same thing, and the named groups they make.
  data, status_code, headers = api_instance.history_links_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <HistoryLinks200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_links_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **kind** | **String** | Links and groups among records of one kind; all kinds when absent. | [optional] |

### Return type

[**HistoryLinks200Response**](HistoryLinks200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## history_list

> <HistoryPage> history_list(opts)

A page of the warm index — metadata only, no bodies.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new
opts = {
  limit: 56, # Integer | 
  offset: 56, # Integer | 
  type: ChatPanel::RecordType::CHAT # RecordType | 
}

begin
  # A page of the warm index — metadata only, no bodies.
  result = api_instance.history_list(opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_list: #{e}"
end
```

#### Using the history_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<HistoryPage>, Integer, Hash)> history_list_with_http_info(opts)

```ruby
begin
  # A page of the warm index — metadata only, no bodies.
  data, status_code, headers = api_instance.history_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <HistoryPage>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** |  | [optional][default to 50] |
| **offset** | **Integer** |  | [optional][default to 0] |
| **type** | [**RecordType**](.md) |  | [optional] |

### Return type

[**HistoryPage**](HistoryPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## history_put_records

> <PutRecordsResponse> history_put_records(put_records_request)

Push whole records; the gateway derives the searchable text itself.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure API key authorization: tokenHeader
  config.api_key['X-ChatPanel-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-ChatPanel-Token'] = 'Bearer'

  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new
put_records_request = ChatPanel::PutRecordsRequest.new # PutRecordsRequest | 

begin
  # Push whole records; the gateway derives the searchable text itself.
  result = api_instance.history_put_records(put_records_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_put_records: #{e}"
end
```

#### Using the history_put_records_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PutRecordsResponse>, Integer, Hash)> history_put_records_with_http_info(put_records_request)

```ruby
begin
  # Push whole records; the gateway derives the searchable text itself.
  data, status_code, headers = api_instance.history_put_records_with_http_info(put_records_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PutRecordsResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_put_records_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **put_records_request** | [**PutRecordsRequest**](PutRecordsRequest.md) |  |  |

### Return type

[**PutRecordsResponse**](PutRecordsResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## history_records

> <RecordsPage> history_records(opts)

WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.

The lossless tier. A gateway without the SQLite store answers 501.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new
opts = {
  since: 789, # Integer | A stamp (ms since epoch) from a previous page's `newest`.
  cursor: 'cursor_example', # String | Opaque; from the previous page.
  limit: 56, # Integer | 
  kind: 'kind_example', # String | 
  bytes: 56, # Integer | Caps the page by the records' stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 = no cap.
  after_rev: 789 # Integer | Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. `next` is then the last revision served, and `rev` the newest there is.
}

begin
  # WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.
  result = api_instance.history_records(opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_records: #{e}"
end
```

#### Using the history_records_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RecordsPage>, Integer, Hash)> history_records_with_http_info(opts)

```ruby
begin
  # WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.
  data, status_code, headers = api_instance.history_records_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RecordsPage>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_records_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **since** | **Integer** | A stamp (ms since epoch) from a previous page&#39;s &#x60;newest&#x60;. | [optional][default to 0] |
| **cursor** | **String** | Opaque; from the previous page. | [optional] |
| **limit** | **Integer** |  | [optional][default to 200] |
| **kind** | **String** |  | [optional] |
| **bytes** | **Integer** | Caps the page by the records&#39; stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 &#x3D; no cap. | [optional][default to 0] |
| **after_rev** | **Integer** | Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. &#x60;next&#x60; is then the last revision served, and &#x60;rev&#x60; the newest there is. | [optional] |

### Return type

[**RecordsPage**](RecordsPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## history_related

> <HistoryRelated200Response> history_related(id, opts)

The records about the same thing as one record, then leads.

First the records the library's links join it to (`joined: true`, gateway 0.246.0) — judged over their words, their nearness in time and, with the on-device embedding model, their meaning. Then, up to `limit`, records that only share its words and may be another matter (`joined: false`). A list a person reads shows the joined ones. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new
id = 'id_example' # String | 
opts = {
  limit: 56 # Integer | 
}

begin
  # The records about the same thing as one record, then leads.
  result = api_instance.history_related(id, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_related: #{e}"
end
```

#### Using the history_related_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<HistoryRelated200Response>, Integer, Hash)> history_related_with_http_info(id, opts)

```ruby
begin
  # The records about the same thing as one record, then leads.
  data, status_code, headers = api_instance.history_related_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <HistoryRelated200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_related_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **limit** | **Integer** |  | [optional][default to 5] |

### Return type

[**HistoryRelated200Response**](HistoryRelated200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## history_research

> <ResearchResponse> history_research(research_request)

A question about the person's own data, researched over the whole store.

The shared bounded loop over the warm store: the question is framed (kind of record, people named, dates, the latest or the first, a count, counts per person or per month/week/day), every matching record is queried — sorted by date when it asks for the last one, counted when it asks how many — the top records are read in full, and the result carries what was searched, found and read, plus `attachment`: one block to hand a model, with record ids to cite. Pass `next` back as `previous` to continue the question (\"no, even later\", \"what was it about\"). Open like the other history reads; naming a `model` (to condense long records and check the evidence) runs a model on the caller's behalf and needs the gateway token. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new
research_request = ChatPanel::ResearchRequest.new({question: 'question_example'}) # ResearchRequest | 

begin
  # A question about the person's own data, researched over the whole store.
  result = api_instance.history_research(research_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_research: #{e}"
end
```

#### Using the history_research_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ResearchResponse>, Integer, Hash)> history_research_with_http_info(research_request)

```ruby
begin
  # A question about the person's own data, researched over the whole store.
  data, status_code, headers = api_instance.history_research_with_http_info(research_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ResearchResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_research_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **research_request** | [**ResearchRequest**](ResearchRequest.md) |  |  |

### Return type

[**ResearchResponse**](ResearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## history_search

> <SearchResponse> history_search(search_request)

One keyword query over the warm index.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new
search_request = ChatPanel::SearchRequest.new({query: 'query_example'}) # SearchRequest | 

begin
  # One keyword query over the warm index.
  result = api_instance.history_search(search_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_search: #{e}"
end
```

#### Using the history_search_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SearchResponse>, Integer, Hash)> history_search_with_http_info(search_request)

```ruby
begin
  # One keyword query over the warm index.
  data, status_code, headers = api_instance.history_search_with_http_info(search_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SearchResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_search_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **search_request** | [**SearchRequest**](SearchRequest.md) |  |  |

### Return type

[**SearchResponse**](SearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## history_smart_search

> <SmartSearchResponse> history_smart_search(smart_search_request)

Several phrasings at once, rank-fused; briefs lead.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new
smart_search_request = ChatPanel::SmartSearchRequest.new({question: 'question_example'}) # SmartSearchRequest | 

begin
  # Several phrasings at once, rank-fused; briefs lead.
  result = api_instance.history_smart_search(smart_search_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_smart_search: #{e}"
end
```

#### Using the history_smart_search_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SmartSearchResponse>, Integer, Hash)> history_smart_search_with_http_info(smart_search_request)

```ruby
begin
  # Several phrasings at once, rank-fused; briefs lead.
  data, status_code, headers = api_instance.history_smart_search_with_http_info(smart_search_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SmartSearchResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_smart_search_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **smart_search_request** | [**SmartSearchRequest**](SmartSearchRequest.md) |  |  |

### Return type

[**SmartSearchResponse**](SmartSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## history_status

> <HistoryStatus> history_status

Size and freshness of the warm index (and the lossless tier from 0.10.0).

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new

begin
  # Size and freshness of the warm index (and the lossless tier from 0.10.0).
  result = api_instance.history_status
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_status: #{e}"
end
```

#### Using the history_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<HistoryStatus>, Integer, Hash)> history_status_with_http_info

```ruby
begin
  # Size and freshness of the warm index (and the lossless tier from 0.10.0).
  data, status_code, headers = api_instance.history_status_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <HistoryStatus>
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_status_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**HistoryStatus**](HistoryStatus.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## history_stream

> String history_stream

Live record changes — `hello` once, then a `records` event per change.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::HistoryApi.new

begin
  # Live record changes — `hello` once, then a `records` event per change.
  result = api_instance.history_stream
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_stream: #{e}"
end
```

#### Using the history_stream_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(String, Integer, Hash)> history_stream_with_http_info

```ruby
begin
  # Live record changes — `hello` once, then a `records` event per change.
  data, status_code, headers = api_instance.history_stream_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => String
rescue ChatPanel::ApiError => e
  puts "Error when calling HistoryApi->history_stream_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

**String**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/event-stream, application/json

