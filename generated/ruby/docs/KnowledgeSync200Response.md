# ChatPanel::KnowledgeSync200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **folder** | **String** | The folder as resolved (its real path). |  |
| **added** | **Array&lt;Hash&lt;String, Object&gt;&gt;** | Files read for the first time: { id, title, pages, chunks, path }. |  |
| **changed** | **Array&lt;Hash&lt;String, Object&gt;&gt;** | Files read again because their size or time moved: { id, title, pages, chunks, replaced, path }. |  |
| **removed** | **Array&lt;String&gt;** | Files gone from the folder |  |
| **same** | **Integer** | Files unchanged — not opened. |  |
| **skipped** | **Array&lt;Hash&lt;String, Object&gt;&gt;** | Files left out and why: { path, why }. | [optional] |
| **embedded** | **Integer** |  | [optional] |
| **made** | **Boolean** | True when this sync made the base. | [optional] |
| **kb** | **Hash&lt;String, Object&gt;** | The base&#39;s status after the sync. |  |
| **ms** | **Integer** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KnowledgeSync200Response.new(
  folder: null,
  added: null,
  changed: null,
  removed: null,
  same: null,
  skipped: null,
  embedded: null,
  made: null,
  kb: null,
  ms: null
)
```

