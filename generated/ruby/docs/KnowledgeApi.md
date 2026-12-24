# ChatPanel::KnowledgeApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**knowledge_access**](KnowledgeApi.md#knowledge_access) | **GET** /v1/kb/{id}/access | Who may use a base — every agent, or the ones named. |
| [**knowledge_add**](KnowledgeApi.md#knowledge_add) | **POST** /v1/kb/{id}/documents | Add a document — bytes, a path on this machine, a URL, or text — and index it. |
| [**knowledge_catalog**](KnowledgeApi.md#knowledge_catalog) | **GET** /v1/kb/{id}/catalog | The facts this base is read for - its fields, the words documents use for each, what each is mistaken for. |
| [**knowledge_changes**](KnowledgeApi.md#knowledge_changes) | **POST** /v1/kb/{id}/changes | What is new in a base since a day — the statements that changed — and which fields to ask again. |
| [**knowledge_create**](KnowledgeApi.md#knowledge_create) | **POST** /v1/kb | Create a knowledge base (or return the one with that id). |
| [**knowledge_delete**](KnowledgeApi.md#knowledge_delete) | **DELETE** /v1/kb/{id} | Delete a base and its folder. |
| [**knowledge_documents**](KnowledgeApi.md#knowledge_documents) | **GET** /v1/kb/{id}/documents | The documents in a base. |
| [**knowledge_embed**](KnowledgeApi.md#knowledge_embed) | **POST** /v1/kb/{id}/embed | Embed every passage that has no vector yet, and say where the embedder stands. |
| [**knowledge_extract**](KnowledgeApi.md#knowledge_extract) | **POST** /v1/kb/{id}/extract | A JSON Schema filled from a base — every value with the words that state it and where they are. |
| [**knowledge_graph**](KnowledgeApi.md#knowledge_graph) | **POST** /v1/kb/{id}/graph | Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward &#x60;query&#x60;), its neighbours up to &#x60;hops&#x60; away — or the path between two. |
| [**knowledge_instructions**](KnowledgeApi.md#knowledge_instructions) | **GET** /v1/kb/{id}/instructions | How a model should answer from a base — its administrator&#39;s instructions, or null. |
| [**knowledge_items**](KnowledgeApi.md#knowledge_items) | **GET** /v1/kb/{id}/items | Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title. |
| [**knowledge_list**](KnowledgeApi.md#knowledge_list) | **GET** /v1/kb | The knowledge bases on this machine. |
| [**knowledge_mark**](KnowledgeApi.md#knowledge_mark) | **POST** /v1/kb/{id}/marks | Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded. |
| [**knowledge_note**](KnowledgeApi.md#knowledge_note) | **POST** /v1/kb/{id}/notes | File a note — a fact, a summary, a correction — cited to passages; proposed until accepted. |
| [**knowledge_note_status**](KnowledgeApi.md#knowledge_note_status) | **POST** /v1/kb/{id}/notes/{note} | Accept a proposed note, withdraw it to proposed, or remove it. |
| [**knowledge_notes**](KnowledgeApi.md#knowledge_notes) | **GET** /v1/kb/{id}/notes | The notes filed into a base. |
| [**knowledge_outline**](KnowledgeApi.md#knowledge_outline) | **GET** /v1/kb/{id}/outline | The table of contents a document&#39;s headings imply — every section once, with where it starts. |
| [**knowledge_page**](KnowledgeApi.md#knowledge_page) | **GET** /v1/kb/{id}/documents/{doc} | One page of a document, from the index. |
| [**knowledge_pages**](KnowledgeApi.md#knowledge_pages) | **GET** /v1/kb/{id}/pages | One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label. |
| [**knowledge_passage**](KnowledgeApi.md#knowledge_passage) | **GET** /v1/kb/{id}/passages/{passage} | One passage by id, with its citation. |
| [**knowledge_pictures**](KnowledgeApi.md#knowledge_pictures) | **POST** /v1/kb/{id}/pictures | The pictures in a base&#39;s PDFs read by a model that sees, checked and added to what a search finds. |
| [**knowledge_policy**](KnowledgeApi.md#knowledge_policy) | **GET** /v1/kb/{id}/policy | Which documents this base is read from, and the order of authority among them. |
| [**knowledge_remove_document**](KnowledgeApi.md#knowledge_remove_document) | **DELETE** /v1/kb/{id}/documents/{doc} | Remove a document, its passages and vectors (notes keep their text and lose the cite). |
| [**knowledge_rename**](KnowledgeApi.md#knowledge_rename) | **POST** /v1/kb/{id}/name | Rename a base — the owner&#39;s act (this gateway&#39;s token). |
| [**knowledge_report**](KnowledgeApi.md#knowledge_report) | **GET** /v1/kb/{id}/report | The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes. |
| [**knowledge_research**](KnowledgeApi.md#knowledge_research) | **POST** /v1/kb/{id}/research | The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model. |
| [**knowledge_reveal**](KnowledgeApi.md#knowledge_reveal) | **POST** /v1/kb/{id}/reveal | Show a document, a kept folder or the base&#39;s own folder in the file manager of the computer the gateway runs on. |
| [**knowledge_score**](KnowledgeApi.md#knowledge_score) | **POST** /v1/kb/{id}/score | Score an extraction against known answers, and name the stage that lost each one. |
| [**knowledge_search**](KnowledgeApi.md#knowledge_search) | **POST** /v1/kb/{id}/search | The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation. |
| [**knowledge_set_access**](KnowledgeApi.md#knowledge_set_access) | **POST** /v1/kb/{id}/access | Grant a base to every agent or to the ones named — the owner&#39;s act. |
| [**knowledge_set_catalog**](KnowledgeApi.md#knowledge_set_catalog) | **POST** /v1/kb/{id}/catalog | Keep a field catalog with the base; an empty object clears it. |
| [**knowledge_set_instructions**](KnowledgeApi.md#knowledge_set_instructions) | **POST** /v1/kb/{id}/instructions | Set a base&#39;s instructions — the administrator&#39;s act (this gateway&#39;s token). |
| [**knowledge_set_policy**](KnowledgeApi.md#knowledge_set_policy) | **POST** /v1/kb/{id}/policy | Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it. |
| [**knowledge_set_sight**](KnowledgeApi.md#knowledge_set_sight) | **POST** /v1/kb/{id}/sight | Name the model that looks at a base&#39;s pages. |
| [**knowledge_sight**](KnowledgeApi.md#knowledge_sight) | **GET** /v1/kb/{id}/sight | Which model looks at a base&#39;s pages, and how many still wait for it. |
| [**knowledge_status**](KnowledgeApi.md#knowledge_status) | **GET** /v1/kb/{id} | What a base holds — its documents, passages, notes, vectors, entities and connections. |
| [**knowledge_sync**](KnowledgeApi.md#knowledge_sync) | **POST** /v1/kb/{id}/sync | Keep a folder in a base — read only what is new or changed, drop what is gone. |
| [**knowledge_versions**](KnowledgeApi.md#knowledge_versions) | **GET** /v1/kb/{id}/versions | The documents that are published again and again, each with its versions and which one holds. |
| [**knowledge_whole_graph**](KnowledgeApi.md#knowledge_whole_graph) | **GET** /v1/kb/{id}/graph | The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities. |


## knowledge_access

> <KbAccessResponse> knowledge_access(id)

Who may use a base — every agent, or the ones named.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.

begin
  # Who may use a base — every agent, or the ones named.
  result = api_instance.knowledge_access(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_access: #{e}"
end
```

#### Using the knowledge_access_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbAccessResponse>, Integer, Hash)> knowledge_access_with_http_info(id)

```ruby
begin
  # Who may use a base — every agent, or the ones named.
  data, status_code, headers = api_instance.knowledge_access_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbAccessResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_access_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |

### Return type

[**KbAccessResponse**](KbAccessResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_add

> <KbAddResponse> knowledge_add(id, kb_add_request)

Add a document — bytes, a path on this machine, a URL, or text — and index it.

One of four sources: `name` + `data` (the file, base64, up to 64 MB — a PDF, DOCX, XLSX, PPTX, ODF, Markdown or text, parsed in the extract worker); `path` (a file or folder on this machine, walked with the same refusals the `files` tool applies — credential stores withheld and named, `node_modules` and hidden folders skipped, documents up to 64 MB; TOKEN-GATED: a path is a read on the machine, so it is 403 to a caller without the token or the extension origin); `url` (a public page through the `read` capability); `text`. A VIDEO OR AUDIO FILE, by `path` or by `url`, is added as what it says (gateway 0.184.0+): its captions when its site has them, else its sound through this gateway's speech-to-text. That can take minutes: past `waitMs` the answer is 202 with how far it is, the document joins the base when it is done, and the same request again asks after the same job. The same bytes added again REPLACE the document. Passages are chunked by the document's own headings with page citations, indexed by words and in the graph, and embedded when the embedder's model is on disk (`embedded` says how many); the report is rewritten. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_add_request = ChatPanel::KbAddRequest.new # KbAddRequest | 

begin
  # Add a document — bytes, a path on this machine, a URL, or text — and index it.
  result = api_instance.knowledge_add(id, kb_add_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_add: #{e}"
end
```

#### Using the knowledge_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbAddResponse>, Integer, Hash)> knowledge_add_with_http_info(id, kb_add_request)

```ruby
begin
  # Add a document — bytes, a path on this machine, a URL, or text — and index it.
  data, status_code, headers = api_instance.knowledge_add_with_http_info(id, kb_add_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbAddResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_add_request** | [**KbAddRequest**](KbAddRequest.md) |  |  |

### Return type

[**KbAddResponse**](KbAddResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_catalog

> <KbCatalogResponse> knowledge_catalog(id)

The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.

begin
  # The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.
  result = api_instance.knowledge_catalog(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_catalog: #{e}"
end
```

#### Using the knowledge_catalog_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbCatalogResponse>, Integer, Hash)> knowledge_catalog_with_http_info(id)

```ruby
begin
  # The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.
  data, status_code, headers = api_instance.knowledge_catalog_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbCatalogResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_catalog_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |

### Return type

[**KbCatalogResponse**](KbCatalogResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_changes

> <KbChanges> knowledge_changes(id, kb_changes_request)

What is new in a base since a day — the statements that changed — and which fields to ask again.

Compared by code, no model: each document added `since` against the version before it (reworded statements with the numbers that moved, new ones, gone ones). With the schema as it is now and the last run (`before`), `plan` names the fields to ask again and why — a new field, one asked differently, one whose source no longer holds, one the new text speaks of — and those to keep; `schema` compares the two schemas. With `answers`, a new run, it also says what the two runs disagree on. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_changes_request = ChatPanel::KbChangesRequest.new # KbChangesRequest | 

begin
  # What is new in a base since a day — the statements that changed — and which fields to ask again.
  result = api_instance.knowledge_changes(id, kb_changes_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_changes: #{e}"
end
```

#### Using the knowledge_changes_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbChanges>, Integer, Hash)> knowledge_changes_with_http_info(id, kb_changes_request)

```ruby
begin
  # What is new in a base since a day — the statements that changed — and which fields to ask again.
  data, status_code, headers = api_instance.knowledge_changes_with_http_info(id, kb_changes_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbChanges>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_changes_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_changes_request** | [**KbChangesRequest**](KbChangesRequest.md) |  |  |

### Return type

[**KbChanges**](KbChanges.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_create

> <KbStatusResponse> knowledge_create(kb_create_request)

Create a knowledge base (or return the one with that id).

A base is a folder under `~/.chatpanel/kb/<id>/` (manifest, passages, notes, vectors, a Markdown report) — a projection over the documents added to it, rebuildable from them. `embed: off` keeps it on words and the graph only. 201 when created, 200 with `existed` when the id was already there. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
kb_create_request = ChatPanel::KbCreateRequest.new # KbCreateRequest | 

begin
  # Create a knowledge base (or return the one with that id).
  result = api_instance.knowledge_create(kb_create_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_create: #{e}"
end
```

#### Using the knowledge_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbStatusResponse>, Integer, Hash)> knowledge_create_with_http_info(kb_create_request)

```ruby
begin
  # Create a knowledge base (or return the one with that id).
  data, status_code, headers = api_instance.knowledge_create_with_http_info(kb_create_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbStatusResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **kb_create_request** | [**KbCreateRequest**](KbCreateRequest.md) |  |  |

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_delete

> <KbOkResponse> knowledge_delete(id)

Delete a base and its folder.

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.

begin
  # Delete a base and its folder.
  result = api_instance.knowledge_delete(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_delete: #{e}"
end
```

#### Using the knowledge_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbOkResponse>, Integer, Hash)> knowledge_delete_with_http_info(id)

```ruby
begin
  # Delete a base and its folder.
  data, status_code, headers = api_instance.knowledge_delete_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbOkResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |

### Return type

[**KbOkResponse**](KbOkResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_documents

> <KbDocuments> knowledge_documents(id)

The documents in a base.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.

begin
  # The documents in a base.
  result = api_instance.knowledge_documents(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_documents: #{e}"
end
```

#### Using the knowledge_documents_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbDocuments>, Integer, Hash)> knowledge_documents_with_http_info(id)

```ruby
begin
  # The documents in a base.
  data, status_code, headers = api_instance.knowledge_documents_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbDocuments>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_documents_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |

### Return type

[**KbDocuments**](KbDocuments.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_embed

> <KbEmbedResponse> knowledge_embed(id, opts)

Embed every passage that has no vector yet, and say where the embedder stands.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
opts = {
  body: { ... } # Object | 
}

begin
  # Embed every passage that has no vector yet, and say where the embedder stands.
  result = api_instance.knowledge_embed(id, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_embed: #{e}"
end
```

#### Using the knowledge_embed_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbEmbedResponse>, Integer, Hash)> knowledge_embed_with_http_info(id, opts)

```ruby
begin
  # Embed every passage that has no vector yet, and say where the embedder stands.
  data, status_code, headers = api_instance.knowledge_embed_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbEmbedResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_embed_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **body** | **Object** |  | [optional] |

### Return type

[**KbEmbedResponse**](KbEmbedResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_extract

> <KbExtractResponse> knowledge_extract(id, kb_extract_request)

A JSON Schema filled from a base — every value with the words that state it and where they are.

Each field of the schema is searched, read by `model` (TOKEN-GATED: the reading runs on this gateway's own chat route) and checked in code: the quote is in the passage it cites, the value is in the quote, its type, choices and bounds hold, and the words are not struck or repealed. A second look then asks whether the quote is about the field at all. What fails comes back in `rejected` with the reason. Every field ends in one `state`; a field the documents do not answer is `not_stated`, never a guess, and two values for one case are a `conflict`, both returned. A quote that stands is evidence, not proof: check what matters. A number the documents state as a rule in words (\"85% of the base\", \"the average of its neighbours\") is never put among the values: it comes back in `rules`, cited the same way (gateway 0.261.0+). Asked for a case (a district, a plan, a model), the parts of the documents written for others only are set aside first and named in `reach`; a value that holds on a condition says it in `when` (0.262.0+). A field nothing answered is looked for again where the model points (`seek`); `more: true` says its passages ran out while they were still giving values. With no `model` the answer is the map — the passages where each field is answered, no model called. One call takes 60 fields and about four minutes; `next` names the rest, for `only`. With `stream: true` (gateway 0.210.0+) the answer is `text/event-stream`: a `step` frame as each stage of a field begins and ends, a `field` frame when one is done, then `done` with the report. An older gateway ignores `stream` and answers with JSON, so check its version first. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_extract_request = ChatPanel::KbExtractRequest.new # KbExtractRequest | 

begin
  # A JSON Schema filled from a base — every value with the words that state it and where they are.
  result = api_instance.knowledge_extract(id, kb_extract_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_extract: #{e}"
end
```

#### Using the knowledge_extract_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbExtractResponse>, Integer, Hash)> knowledge_extract_with_http_info(id, kb_extract_request)

```ruby
begin
  # A JSON Schema filled from a base — every value with the words that state it and where they are.
  data, status_code, headers = api_instance.knowledge_extract_with_http_info(id, kb_extract_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbExtractResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_extract_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_extract_request** | [**KbExtractRequest**](KbExtractRequest.md) |  |  |

### Return type

[**KbExtractResponse**](KbExtractResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, text/event-stream


## knowledge_graph

> <KbGraphResponse> knowledge_graph(id, kb_graph_request)

Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward `query`), its neighbours up to `hops` away — or the path between two.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_graph_request = ChatPanel::KbGraphRequest.new({node: 'node_example'}) # KbGraphRequest | 

begin
  # Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward `query`), its neighbours up to `hops` away — or the path between two.
  result = api_instance.knowledge_graph(id, kb_graph_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_graph: #{e}"
end
```

#### Using the knowledge_graph_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbGraphResponse>, Integer, Hash)> knowledge_graph_with_http_info(id, kb_graph_request)

```ruby
begin
  # Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward `query`), its neighbours up to `hops` away — or the path between two.
  data, status_code, headers = api_instance.knowledge_graph_with_http_info(id, kb_graph_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbGraphResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_graph_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_graph_request** | [**KbGraphRequest**](KbGraphRequest.md) |  |  |

### Return type

[**KbGraphResponse**](KbGraphResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_instructions

> <KbInstructionsResponse> knowledge_instructions(id)

How a model should answer from a base — its administrator's instructions, or null.

Anyone the base is granted to reads them; they also come with the base's status (`kb.instructions`) and every search answer (`instructions`), so a client that only attaches the base gets them. A person's own instructions for a base live in their settings (`ui.kbPrompts`) and are layered after these, unless `personal` is `off`. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.

begin
  # How a model should answer from a base — its administrator's instructions, or null.
  result = api_instance.knowledge_instructions(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_instructions: #{e}"
end
```

#### Using the knowledge_instructions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbInstructionsResponse>, Integer, Hash)> knowledge_instructions_with_http_info(id)

```ruby
begin
  # How a model should answer from a base — its administrator's instructions, or null.
  data, status_code, headers = api_instance.knowledge_instructions_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbInstructionsResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_instructions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |

### Return type

[**KbInstructionsResponse**](KbInstructionsResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_items

> <KbItems> knowledge_items(id, opts)

Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.

The person's meetings, notes and chats are listed only for a caller who may read `/v1/history`; anyone else gets the videos. Open one with `GET /v1/kb/{id}/documents/{doc}` and its id. Another base answers 404: its documents are in `GET /v1/kb/{id}`. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The Library, `chap-library`.
opts = {
  kind: 'videos', # String | One kind; every kind when omitted.
  q: 'q_example', # String | Words the title has.
  offset: 56, # Integer | Where to start.
  limit: 56 # Integer | How many.
}

begin
  # Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.
  result = api_instance.knowledge_items(id, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_items: #{e}"
end
```

#### Using the knowledge_items_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbItems>, Integer, Hash)> knowledge_items_with_http_info(id, opts)

```ruby
begin
  # Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.
  data, status_code, headers = api_instance.knowledge_items_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbItems>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_items_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The Library, &#x60;chap-library&#x60;. |  |
| **kind** | **String** | One kind; every kind when omitted. | [optional] |
| **q** | **String** | Words the title has. | [optional] |
| **offset** | **Integer** | Where to start. | [optional][default to 0] |
| **limit** | **Integer** | How many. | [optional][default to 100] |

### Return type

[**KbItems**](KbItems.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_list

> <KbList> knowledge_list(opts)

The knowledge bases on this machine.

Each base with its id, name, document count, vector count and model. Loads no passages. `view=card` (gateway 0.147.0) answers `cards` instead — every base's library card in one answer (counts, type mix, the largest sections, health, a team base's revision and where its bucket is) — and, for the owner, `remote`: the bases of the other gateways configured as context providers, each group tagged with its gateway. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
opts = {
  view: 'card' # String | `card` — the library view (gateway 0.147.0).
}

begin
  # The knowledge bases on this machine.
  result = api_instance.knowledge_list(opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_list: #{e}"
end
```

#### Using the knowledge_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbList>, Integer, Hash)> knowledge_list_with_http_info(opts)

```ruby
begin
  # The knowledge bases on this machine.
  data, status_code, headers = api_instance.knowledge_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbList>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **view** | **String** | &#x60;card&#x60; — the library view (gateway 0.147.0). | [optional] |

### Return type

[**KbList**](KbList.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_mark

> <KbMarksResponse> knowledge_mark(id, kb_marks_request)

Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.

Many at once; all are checked before any is written. A key given as `null` is cleared. A document's `standing` says what follows from it: an excluded document is never read, a proposed one holds on no day. 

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_marks_request = ChatPanel::KbMarksRequest.new({marks: [ChatPanel::KbMark.new]}) # KbMarksRequest | 

begin
  # Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.
  result = api_instance.knowledge_mark(id, kb_marks_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_mark: #{e}"
end
```

#### Using the knowledge_mark_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbMarksResponse>, Integer, Hash)> knowledge_mark_with_http_info(id, kb_marks_request)

```ruby
begin
  # Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.
  data, status_code, headers = api_instance.knowledge_mark_with_http_info(id, kb_marks_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbMarksResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_mark_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_marks_request** | [**KbMarksRequest**](KbMarksRequest.md) |  |  |

### Return type

[**KbMarksResponse**](KbMarksResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_note

> <KbNoteResponse> knowledge_note(id, kb_note_request)

File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.

How a base improves over time. A note is indexed and searched as its own lane and shown with its status; `status: accepted` is honoured only from a caller with the token (the person, or a client acting for them) — any other caller's note is filed as `proposed`. Unknown cites are dropped. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_note_request = ChatPanel::KbNoteRequest.new({text: 'text_example'}) # KbNoteRequest | 

begin
  # File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.
  result = api_instance.knowledge_note(id, kb_note_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_note: #{e}"
end
```

#### Using the knowledge_note_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbNoteResponse>, Integer, Hash)> knowledge_note_with_http_info(id, kb_note_request)

```ruby
begin
  # File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.
  data, status_code, headers = api_instance.knowledge_note_with_http_info(id, kb_note_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbNoteResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_note_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_note_request** | [**KbNoteRequest**](KbNoteRequest.md) |  |  |

### Return type

[**KbNoteResponse**](KbNoteResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_note_status

> <KbNoteResponse> knowledge_note_status(id, note, kb_note_status_request)

Accept a proposed note, withdraw it to proposed, or remove it.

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
note = 'note_example' # String | The note id.
kb_note_status_request = ChatPanel::KbNoteStatusRequest.new({status: 'proposed'}) # KbNoteStatusRequest | 

begin
  # Accept a proposed note, withdraw it to proposed, or remove it.
  result = api_instance.knowledge_note_status(id, note, kb_note_status_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_note_status: #{e}"
end
```

#### Using the knowledge_note_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbNoteResponse>, Integer, Hash)> knowledge_note_status_with_http_info(id, note, kb_note_status_request)

```ruby
begin
  # Accept a proposed note, withdraw it to proposed, or remove it.
  data, status_code, headers = api_instance.knowledge_note_status_with_http_info(id, note, kb_note_status_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbNoteResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_note_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **note** | **String** | The note id. |  |
| **kb_note_status_request** | [**KbNoteStatusRequest**](KbNoteStatusRequest.md) |  |  |

### Return type

[**KbNoteResponse**](KbNoteResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_notes

> <KbNotes> knowledge_notes(id)

The notes filed into a base.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.

begin
  # The notes filed into a base.
  result = api_instance.knowledge_notes(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_notes: #{e}"
end
```

#### Using the knowledge_notes_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbNotes>, Integer, Hash)> knowledge_notes_with_http_info(id)

```ruby
begin
  # The notes filed into a base.
  data, status_code, headers = api_instance.knowledge_notes_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbNotes>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_notes_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |

### Return type

[**KbNotes**](KbNotes.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_outline

> <KbOutline> knowledge_outline(id, opts)

The table of contents a document's headings imply — every section once, with where it starts.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
opts = {
  doc: 'doc_example' # String | One document; omit for all.
}

begin
  # The table of contents a document's headings imply — every section once, with where it starts.
  result = api_instance.knowledge_outline(id, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_outline: #{e}"
end
```

#### Using the knowledge_outline_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbOutline>, Integer, Hash)> knowledge_outline_with_http_info(id, opts)

```ruby
begin
  # The table of contents a document's headings imply — every section once, with where it starts.
  data, status_code, headers = api_instance.knowledge_outline_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbOutline>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_outline_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **doc** | **String** | One document; omit for all. | [optional] |

### Return type

[**KbOutline**](KbOutline.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_page

> <KbPage> knowledge_page(id, doc, opts)

One page of a document, from the index.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
doc = 'doc_example' # String | The document id.
opts = {
  page: 56 # Integer | The page to read.
}

begin
  # One page of a document, from the index.
  result = api_instance.knowledge_page(id, doc, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_page: #{e}"
end
```

#### Using the knowledge_page_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbPage>, Integer, Hash)> knowledge_page_with_http_info(id, doc, opts)

```ruby
begin
  # One page of a document, from the index.
  data, status_code, headers = api_instance.knowledge_page_with_http_info(id, doc, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbPage>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_page_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **doc** | **String** | The document id. |  |
| **page** | **Integer** | The page to read. | [optional][default to 1] |

### Return type

[**KbPage**](KbPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_pages

> <KbPageStrip> knowledge_pages(id, opts)

One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
opts = {
  doc: 'doc_example' # String | The document; the first one when omitted.
}

begin
  # One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.
  result = api_instance.knowledge_pages(id, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_pages: #{e}"
end
```

#### Using the knowledge_pages_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbPageStrip>, Integer, Hash)> knowledge_pages_with_http_info(id, opts)

```ruby
begin
  # One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.
  data, status_code, headers = api_instance.knowledge_pages_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbPageStrip>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_pages_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **doc** | **String** | The document; the first one when omitted. | [optional] |

### Return type

[**KbPageStrip**](KbPageStrip.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_passage

> <KbPassage> knowledge_passage(id, passage)

One passage by id, with its citation.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
passage = 'passage_example' # String | A passage id (`<doc>#<n>`) or a note id (`note:<id>`).

begin
  # One passage by id, with its citation.
  result = api_instance.knowledge_passage(id, passage)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_passage: #{e}"
end
```

#### Using the knowledge_passage_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbPassage>, Integer, Hash)> knowledge_passage_with_http_info(id, passage)

```ruby
begin
  # One passage by id, with its citation.
  data, status_code, headers = api_instance.knowledge_passage_with_http_info(id, passage)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbPassage>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_passage_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **passage** | **String** | A passage id (&#x60;&lt;doc&gt;#&lt;n&gt;&#x60;) or a note id (&#x60;note:&lt;id&gt;&#x60;). |  |

### Return type

[**KbPassage**](KbPassage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_pictures

> <KbPicturesResponse> knowledge_pictures(id, kb_pictures_request)

The pictures in a base's PDFs read by a model that sees, checked and added to what a search finds.

Scans, figures, drawings and maps hold what the text layer does not. Each page with one is shown to `model`: it copies out the writing, then says what a map or a drawing shows; a number that is in neither the copy nor the page's text is dropped. What is made is indexed as passages of form `picture`, and a page crossed out is marked repealed. TOKEN-GATED. A picture cannot be redacted, so a model that is not on this machine or this network is refused unless `cloud: true`. A call works for its share of time and says how many are `left`; ask again until that is 0. 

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_pictures_request = ChatPanel::KbPicturesRequest.new({model: 'model_example'}) # KbPicturesRequest | 

begin
  # The pictures in a base's PDFs read by a model that sees, checked and added to what a search finds.
  result = api_instance.knowledge_pictures(id, kb_pictures_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_pictures: #{e}"
end
```

#### Using the knowledge_pictures_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbPicturesResponse>, Integer, Hash)> knowledge_pictures_with_http_info(id, kb_pictures_request)

```ruby
begin
  # The pictures in a base's PDFs read by a model that sees, checked and added to what a search finds.
  data, status_code, headers = api_instance.knowledge_pictures_with_http_info(id, kb_pictures_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbPicturesResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_pictures_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_pictures_request** | [**KbPicturesRequest**](KbPicturesRequest.md) |  |  |

### Return type

[**KbPicturesResponse**](KbPicturesResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_policy

> <KbPolicyResponse> knowledge_policy(id)

Which documents this base is read from, and the order of authority among them.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.

begin
  # Which documents this base is read from, and the order of authority among them.
  result = api_instance.knowledge_policy(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_policy: #{e}"
end
```

#### Using the knowledge_policy_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbPolicyResponse>, Integer, Hash)> knowledge_policy_with_http_info(id)

```ruby
begin
  # Which documents this base is read from, and the order of authority among them.
  data, status_code, headers = api_instance.knowledge_policy_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbPolicyResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_policy_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |

### Return type

[**KbPolicyResponse**](KbPolicyResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_remove_document

> <KbStatusResponse> knowledge_remove_document(id, doc)

Remove a document, its passages and vectors (notes keep their text and lose the cite).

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
doc = 'doc_example' # String | The document id.

begin
  # Remove a document, its passages and vectors (notes keep their text and lose the cite).
  result = api_instance.knowledge_remove_document(id, doc)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_remove_document: #{e}"
end
```

#### Using the knowledge_remove_document_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbStatusResponse>, Integer, Hash)> knowledge_remove_document_with_http_info(id, doc)

```ruby
begin
  # Remove a document, its passages and vectors (notes keep their text and lose the cite).
  data, status_code, headers = api_instance.knowledge_remove_document_with_http_info(id, doc)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbStatusResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_remove_document_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **doc** | **String** | The document id. |  |

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_rename

> <KbStatusResponse> knowledge_rename(id, knowledge_rename_request)

Rename a base — the owner's act (this gateway's token).

The name is what a person calls the base (`@name` in a chat); a base made from an uploaded file starts with the file's name. Whitespace is collapsed; 1–120 characters. The id never changes, so binders, chats and agent grants keep pointing at the base. A team base answers 409 `read_only`: its name is its bucket's. 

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
knowledge_rename_request = ChatPanel::KnowledgeRenameRequest.new({name: 'name_example'}) # KnowledgeRenameRequest | 

begin
  # Rename a base — the owner's act (this gateway's token).
  result = api_instance.knowledge_rename(id, knowledge_rename_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_rename: #{e}"
end
```

#### Using the knowledge_rename_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbStatusResponse>, Integer, Hash)> knowledge_rename_with_http_info(id, knowledge_rename_request)

```ruby
begin
  # Rename a base — the owner's act (this gateway's token).
  data, status_code, headers = api_instance.knowledge_rename_with_http_info(id, knowledge_rename_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbStatusResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_rename_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **knowledge_rename_request** | [**KnowledgeRenameRequest**](KnowledgeRenameRequest.md) |  |  |

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_report

> String knowledge_report(id)

The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.

begin
  # The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.
  result = api_instance.knowledge_report(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_report: #{e}"
end
```

#### Using the knowledge_report_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(String, Integer, Hash)> knowledge_report_with_http_info(id)

```ruby
begin
  # The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.
  data, status_code, headers = api_instance.knowledge_report_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => String
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_report_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |

### Return type

**String**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/markdown, application/json


## knowledge_research

> <KbResearchResponse> knowledge_research(id, kb_research_request)

The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.

The harness's loop (events kb-research.js), not a model's tool calls: a whole-document ask (\"what is this about\") reads the outline and the opening of each section; a focused one searches, reads the best passages grouped by document in page order, and — with `model` (TOKEN-GATED: the check runs on this gateway's own chat route) — asks that model once whether what was read answers it, then searches once more for what it says is missing. When the hits split evenly across documents and the question names none, the answer is `ask` (which document?) instead of a guess; call again with `answer` to go on, or `ask: false` to never pause. `attachment` is the block a client attaches before the question (`kind: prefetch`), `null` when nothing matched beyond the plain statement. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_research_request = ChatPanel::KbResearchRequest.new({question: 'question_example'}) # KbResearchRequest | 

begin
  # The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.
  result = api_instance.knowledge_research(id, kb_research_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_research: #{e}"
end
```

#### Using the knowledge_research_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbResearchResponse>, Integer, Hash)> knowledge_research_with_http_info(id, kb_research_request)

```ruby
begin
  # The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.
  data, status_code, headers = api_instance.knowledge_research_with_http_info(id, kb_research_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbResearchResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_research_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_research_request** | [**KbResearchRequest**](KbResearchRequest.md) |  |  |

### Return type

[**KbResearchResponse**](KbResearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_reveal

> <KbRevealResponse> knowledge_reveal(id, opts)

Show a document, a kept folder or the base's own folder in the file manager of the computer the gateway runs on.

Ids in, never a path: the gateway resolves the path from the base's own records and opens Finder / Explorer / the Linux file manager without a shell. A LOCAL action — the owner's client on this computer only (403 without the token, 501 `local_only` from a linked device or a remote gateway's members, 403 `confined` under `--confined`); a team base has nothing on disk (409 `not_on_disk`); a file moved since the last sync is 410 `gone`. 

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
opts = {
  kb_reveal_request: ChatPanel::KbRevealRequest.new # KbRevealRequest | 
}

begin
  # Show a document, a kept folder or the base's own folder in the file manager of the computer the gateway runs on.
  result = api_instance.knowledge_reveal(id, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_reveal: #{e}"
end
```

#### Using the knowledge_reveal_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbRevealResponse>, Integer, Hash)> knowledge_reveal_with_http_info(id, opts)

```ruby
begin
  # Show a document, a kept folder or the base's own folder in the file manager of the computer the gateway runs on.
  data, status_code, headers = api_instance.knowledge_reveal_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbRevealResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_reveal_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_reveal_request** | [**KbRevealRequest**](KbRevealRequest.md) |  | [optional] |

### Return type

[**KbRevealResponse**](KbRevealResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_score

> <KbScore> knowledge_score(id, kb_score_request)

Score an extraction against known answers, and name the stage that lost each one.

By code, no model. Each known field is `right`, `partial`, `wrong`, `missed`, `invented`, `error` or `not_run`; a value the documents state and the run did not give is followed to where it was `lost` (`search`, `read`, `propose`, `check`, `confirm`) — exactly, when the run was asked for its `steps`. With `before`, an earlier score, `change` says what was fixed and what was broken. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_score_request = ChatPanel::KbScoreRequest.new({known: [ChatPanel::KbScoreRequestKnownInner.new({id: 'id_example'})], fields: [ChatPanel::KbExtractResult.new({id: 'id_example', title: 'title_example', state: 'found', values: [ChatPanel::KbExtractValue.new({value: 3.56, quote: 'quote_example'})], rejected: [ChatPanel::KbExtractValue.new({value: 3.56, quote: 'quote_example'})], passages: [ChatPanel::KbExtractCite.new({passage: 'passage_example', doc: 'doc_example', page: 37})], trace: ChatPanel::KbExtractResultTrace.new})]}) # KbScoreRequest | 

begin
  # Score an extraction against known answers, and name the stage that lost each one.
  result = api_instance.knowledge_score(id, kb_score_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_score: #{e}"
end
```

#### Using the knowledge_score_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbScore>, Integer, Hash)> knowledge_score_with_http_info(id, kb_score_request)

```ruby
begin
  # Score an extraction against known answers, and name the stage that lost each one.
  data, status_code, headers = api_instance.knowledge_score_with_http_info(id, kb_score_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbScore>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_score_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_score_request** | [**KbScoreRequest**](KbScoreRequest.md) |  |  |

### Return type

[**KbScore**](KbScore.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_search

> <KbSearchResponse> knowledge_search(id, kb_search_request)

The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.

The words in up to four query shapes (BM25), the meaning when the base has vectors (the query embedded by the same model), the graph's one-hop expansion of the best hits (a passage sharing a name or a section with a hit, and `via` says which), and the notes as their own lane — fused by Reciprocal Rank Fusion with the graph at half weight, then the gateway's reranker fused in (never substituted). Each result carries `lanes` (which found it), `scores` (each lane's own, comparable within one query) and `cite` as the model is told to write it (`[report.pdf p.12]`). `docs` scopes to documents; `queries` adds the caller's own phrasings.  The best passages cannot answer \"how many\" or \"list all\": `count` reads EVERY passage for the words given and says how often each stands, on which pages and in which forms. `unread` names the pages that are pictures nobody has read (`knowledge.pictures` reads them), so what a search could not see is never taken for what is not there. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_search_request = ChatPanel::KbSearchRequest.new({query: 'query_example'}) # KbSearchRequest | 

begin
  # The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.
  result = api_instance.knowledge_search(id, kb_search_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_search: #{e}"
end
```

#### Using the knowledge_search_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbSearchResponse>, Integer, Hash)> knowledge_search_with_http_info(id, kb_search_request)

```ruby
begin
  # The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.
  data, status_code, headers = api_instance.knowledge_search_with_http_info(id, kb_search_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbSearchResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_search_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_search_request** | [**KbSearchRequest**](KbSearchRequest.md) |  |  |

### Return type

[**KbSearchResponse**](KbSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_set_access

> <KbAccessResponse> knowledge_set_access(id, kb_access_request)

Grant a base to every agent or to the ones named — the owner's act.

Grants (docs/knowledge-base.md §3, \"knowledge is granted like skills\"): a caller with the token or the extension's origin is the owner and reaches every base; any other caller names itself (`X-ChatPanel-Agent: claude`, or `?agent=`) — the gateway's own MCP server sends the connected client's name — and reaches the bases whose `access.agents` is `all` (the default) or names it. `GET /v1/kb` lists only those; a base not granted reads as 404 to that caller. 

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_access_request = ChatPanel::KbAccessRequest.new({agents: nil}) # KbAccessRequest | 

begin
  # Grant a base to every agent or to the ones named — the owner's act.
  result = api_instance.knowledge_set_access(id, kb_access_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_set_access: #{e}"
end
```

#### Using the knowledge_set_access_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbAccessResponse>, Integer, Hash)> knowledge_set_access_with_http_info(id, kb_access_request)

```ruby
begin
  # Grant a base to every agent or to the ones named — the owner's act.
  data, status_code, headers = api_instance.knowledge_set_access_with_http_info(id, kb_access_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbAccessResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_set_access_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_access_request** | [**KbAccessRequest**](KbAccessRequest.md) |  |  |

### Return type

[**KbAccessResponse**](KbAccessResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_set_catalog

> <KbCatalogResponse> knowledge_set_catalog(id, kb_catalog)

Keep a field catalog with the base; an empty object clears it.

Write once what the documents are read for. `knowledge.extract` then needs no field list: it picks from the catalog by `groups`, `roles`, `core` or `only`. A search whose question names a field is searched in the words documents use for it too. `guide` is how to read, in plain words - a skill's instructions - for the whole catalog, a group or one field. 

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_catalog = ChatPanel::KbCatalog.new # KbCatalog | 

begin
  # Keep a field catalog with the base; an empty object clears it.
  result = api_instance.knowledge_set_catalog(id, kb_catalog)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_set_catalog: #{e}"
end
```

#### Using the knowledge_set_catalog_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbCatalogResponse>, Integer, Hash)> knowledge_set_catalog_with_http_info(id, kb_catalog)

```ruby
begin
  # Keep a field catalog with the base; an empty object clears it.
  data, status_code, headers = api_instance.knowledge_set_catalog_with_http_info(id, kb_catalog)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbCatalogResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_set_catalog_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_catalog** | [**KbCatalog**](KbCatalog.md) |  |  |

### Return type

[**KbCatalogResponse**](KbCatalogResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_set_instructions

> <KbInstructionsResponse> knowledge_set_instructions(id, kb_instructions_request)

Set a base's instructions — the administrator's act (this gateway's token).

Either part may be sent alone: `text` ('' clears it, at most 4000 characters) and `personal` (`allow`, the default, or `off` — a person's own instructions are then not sent with this base). A member of a hosted gateway cannot change them. A team base copied from its bucket answers 409 `read_only`: its builder sets them. 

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_instructions_request = ChatPanel::KbInstructionsRequest.new # KbInstructionsRequest | 

begin
  # Set a base's instructions — the administrator's act (this gateway's token).
  result = api_instance.knowledge_set_instructions(id, kb_instructions_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_set_instructions: #{e}"
end
```

#### Using the knowledge_set_instructions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbInstructionsResponse>, Integer, Hash)> knowledge_set_instructions_with_http_info(id, kb_instructions_request)

```ruby
begin
  # Set a base's instructions — the administrator's act (this gateway's token).
  data, status_code, headers = api_instance.knowledge_set_instructions_with_http_info(id, kb_instructions_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbInstructionsResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_set_instructions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_instructions_request** | [**KbInstructionsRequest**](KbInstructionsRequest.md) |  |  |

### Return type

[**KbInstructionsResponse**](KbInstructionsResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_set_policy

> <KbPolicyResponse> knowledge_set_policy(id, kb_policy)

Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_policy = ChatPanel::KbPolicy.new # KbPolicy | 

begin
  # Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.
  result = api_instance.knowledge_set_policy(id, kb_policy)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_set_policy: #{e}"
end
```

#### Using the knowledge_set_policy_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbPolicyResponse>, Integer, Hash)> knowledge_set_policy_with_http_info(id, kb_policy)

```ruby
begin
  # Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.
  data, status_code, headers = api_instance.knowledge_set_policy_with_http_info(id, kb_policy)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbPolicyResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_set_policy_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_policy** | [**KbPolicy**](KbPolicy.md) |  |  |

### Return type

[**KbPolicyResponse**](KbPolicyResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_set_sight

> <KbSightResponse> knowledge_set_sight(id, kb_sight)

Name the model that looks at a base's pages.

`auto`, the default, is a model on this machine that sees, shown doubtful tables only. A model named by its id is shown the base's scanned pages too (`offPicture`), and writes them out whole; what the gateway's own OCR read is held against it. A page cannot be redacted: a model that runs outside this machine and network is refused (400 `leaves_machine`) unless `cloud` is true, and the word holds for this base alone. `off` shows them to nobody. 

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
kb_sight = ChatPanel::KbSight.new({model: 'model_example'}) # KbSight | 

begin
  # Name the model that looks at a base's pages.
  result = api_instance.knowledge_set_sight(id, kb_sight)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_set_sight: #{e}"
end
```

#### Using the knowledge_set_sight_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbSightResponse>, Integer, Hash)> knowledge_set_sight_with_http_info(id, kb_sight)

```ruby
begin
  # Name the model that looks at a base's pages.
  data, status_code, headers = api_instance.knowledge_set_sight_with_http_info(id, kb_sight)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbSightResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_set_sight_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **kb_sight** | [**KbSight**](KbSight.md) |  |  |

### Return type

[**KbSightResponse**](KbSightResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_sight

> <KbSightResponse> knowledge_sight(id)

Which model looks at a base's pages, and how many still wait for it.

A PDF's pages with a table the reader is not sure of (`doubts` on a document) are shown to a model that sees, in the background, and read again with both readings. 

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.

begin
  # Which model looks at a base's pages, and how many still wait for it.
  result = api_instance.knowledge_sight(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_sight: #{e}"
end
```

#### Using the knowledge_sight_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbSightResponse>, Integer, Hash)> knowledge_sight_with_http_info(id)

```ruby
begin
  # Which model looks at a base's pages, and how many still wait for it.
  data, status_code, headers = api_instance.knowledge_sight_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbSightResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_sight_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |

### Return type

[**KbSightResponse**](KbSightResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_status

> <KbStatusResponse> knowledge_status(id)

What a base holds — its documents, passages, notes, vectors, entities and connections.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.

begin
  # What a base holds — its documents, passages, notes, vectors, entities and connections.
  result = api_instance.knowledge_status(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_status: #{e}"
end
```

#### Using the knowledge_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbStatusResponse>, Integer, Hash)> knowledge_status_with_http_info(id)

```ruby
begin
  # What a base holds — its documents, passages, notes, vectors, entities and connections.
  data, status_code, headers = api_instance.knowledge_status_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbStatusResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_sync

> <KnowledgeSync200Response> knowledge_sync(id, knowledge_sync_request)

Keep a folder in a base — read only what is new or changed, drop what is gone.

A folder becomes a SOURCE of its base (events kb-folder-sync.js). The first sync makes the base when it does not exist (named after the folder) and reads every file once; each later sync lists the folder — sizes and times, nothing opened — and reads only new and changed files, a changed file REPLACING its document (its id is fixed by its path), a deleted one leaving the base. The walk refuses what a first add refuses: credential stores named as withheld, links out of the folder, the size and count limits. A path is a read on this machine, so this is the owner's only. 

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

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id — a client keys a folder's base by its path (events chat-folders.js folderKbId).
knowledge_sync_request = ChatPanel::KnowledgeSyncRequest.new({path: 'path_example'}) # KnowledgeSyncRequest | 

begin
  # Keep a folder in a base — read only what is new or changed, drop what is gone.
  result = api_instance.knowledge_sync(id, knowledge_sync_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_sync: #{e}"
end
```

#### Using the knowledge_sync_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KnowledgeSync200Response>, Integer, Hash)> knowledge_sync_with_http_info(id, knowledge_sync_request)

```ruby
begin
  # Keep a folder in a base — read only what is new or changed, drop what is gone.
  data, status_code, headers = api_instance.knowledge_sync_with_http_info(id, knowledge_sync_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KnowledgeSync200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_sync_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id — a client keys a folder&#39;s base by its path (events chat-folders.js folderKbId). |  |
| **knowledge_sync_request** | [**KnowledgeSyncRequest**](KnowledgeSyncRequest.md) |  |  |

### Return type

[**KnowledgeSync200Response**](KnowledgeSync200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## knowledge_versions

> <KbVersions> knowledge_versions(id, opts)

The documents that are published again and again, each with its versions and which one holds.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
opts = {
  as_of: Date.parse('2013-10-20') # Date | The day asked about; today without it.
}

begin
  # The documents that are published again and again, each with its versions and which one holds.
  result = api_instance.knowledge_versions(id, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_versions: #{e}"
end
```

#### Using the knowledge_versions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbVersions>, Integer, Hash)> knowledge_versions_with_http_info(id, opts)

```ruby
begin
  # The documents that are published again and again, each with its versions and which one holds.
  data, status_code, headers = api_instance.knowledge_versions_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbVersions>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_versions_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **as_of** | **Date** | The day asked about; today without it. | [optional] |

### Return type

[**KbVersions**](KbVersions.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## knowledge_whole_graph

> <KbWholeGraph> knowledge_whole_graph(id, opts)

The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.

The Library (`chap-library`, gateway 0.184.0) answers with everything it holds: the names its videos and the person's meetings, notes and chats share, and each of those things as an `items` row `near` the names it says. The person's records are there only for a caller who may read `/v1/history`; anyone else gets the videos. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::KnowledgeApi.new
id = 'id_example' # String | The base id.
opts = {
  limit: 56 # Integer | How many entities (by mention weight).
}

begin
  # The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.
  result = api_instance.knowledge_whole_graph(id, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_whole_graph: #{e}"
end
```

#### Using the knowledge_whole_graph_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KbWholeGraph>, Integer, Hash)> knowledge_whole_graph_with_http_info(id, opts)

```ruby
begin
  # The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.
  data, status_code, headers = api_instance.knowledge_whole_graph_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KbWholeGraph>
rescue ChatPanel::ApiError => e
  puts "Error when calling KnowledgeApi->knowledge_whole_graph_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The base id. |  |
| **limit** | **Integer** | How many entities (by mention weight). | [optional][default to 60] |

### Return type

[**KbWholeGraph**](KbWholeGraph.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

