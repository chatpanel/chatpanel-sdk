# ChatPanel::ContextRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **query** | **String** |  |  |
| **sources** | **Array&lt;String&gt;** |  | [optional] |
| **filters** | [**KbFilters**](KbFilters.md) |  | [optional] |
| **max_tokens** | **Integer** |  | [optional][default to 4000] |
| **limit** | **Integer** |  | [optional][default to 8] |
| **deadline_ms** | **Integer** |  | [optional][default to 4000] |
| **rerank** | **Boolean** |  | [optional][default to true] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ContextRequest.new(
  query: null,
  sources: null,
  filters: null,
  max_tokens: null,
  limit: null,
  deadline_ms: null,
  rerank: null
)
```

