# ChatPanel::ContextChunk

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **source** | [**ContextChunkSource**](ContextChunkSource.md) |  |  |
| **title** | **String** |  | [optional] |
| **content** | **String** |  |  |
| **raw_score** | **Float** | The provider&#39;s own score (not comparable across providers). | [optional] |
| **score** | **Float** | 0–1 within this answer, after fusion. |  |
| **tokens** | **Integer** |  |  |
| **at** | **Integer** |  | [optional] |
| **meta** | **Hash&lt;String, Object&gt;** | For a passage: kb, kbName, doc, page, label, section, form, cite, lanes. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ContextChunk.new(
  id: null,
  source: null,
  title: null,
  content: null,
  raw_score: null,
  score: null,
  tokens: null,
  at: null,
  meta: null
)
```

