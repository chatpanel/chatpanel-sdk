# ChatPanel::KbStatus

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **v** | **Integer** |  | [optional] |
| **created_at** | **Integer** |  | [optional] |
| **updated_at** | **Integer** |  | [optional] |
| **docs** | **Integer** |  |  |
| **chunks** | **Integer** |  |  |
| **notes** | **Integer** |  |  |
| **proposed** | **Integer** | Notes awaiting acceptance. | [optional] |
| **read_before** | **Integer** | Documents an older reader read: a sync with &#x60;rebuild&#x60; reads them again. | [optional] |
| **vectors** | **Integer** |  |  |
| **model** | **String** | The embedding model the vectors came from. | [optional] |
| **dims** | **Integer** |  | [optional] |
| **embed** | **String** |  | [optional] |
| **entities** | **Integer** |  |  |
| **edges** | **Integer** |  |  |
| **reach** | **String** | The tightest provenance of its documents (&#x60;internal&#x60;, &#x60;web&#x60;, or empty). | [optional] |
| **access** | [**KbAccess**](KbAccess.md) |  | [optional] |
| **instructions** | [**KbInstructions**](KbInstructions.md) |  | [optional] |
| **policy** | [**KbPolicy**](KbPolicy.md) |  | [optional] |
| **catalog** | [**KbCatalogSummary**](KbCatalogSummary.md) |  | [optional] |
| **can_instruct** | **Boolean** | May this caller set the base&#39;s instructions (GET /v1/kb/{id} only). | [optional] |
| **documents** | [**Array&lt;KbDocument&gt;**](KbDocument.md) |  |  |
| **records** | [**KbRecordCounts**](KbRecordCounts.md) |  | [optional] |
| **bytes** | **Integer** | On disk. | [optional] |
| **dir** | **String** | The folder on disk — to a caller with the token only. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbStatus.new(
  id: null,
  name: null,
  v: null,
  created_at: null,
  updated_at: null,
  docs: null,
  chunks: null,
  notes: null,
  proposed: null,
  read_before: null,
  vectors: null,
  model: null,
  dims: null,
  embed: null,
  entities: null,
  edges: null,
  reach: null,
  access: null,
  instructions: null,
  policy: null,
  catalog: null,
  can_instruct: null,
  documents: null,
  records: null,
  bytes: null,
  dir: null
)
```

