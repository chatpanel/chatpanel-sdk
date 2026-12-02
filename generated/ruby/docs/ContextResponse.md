# ChatPanel::ContextResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **query** | **String** |  | [optional] |
| **chunks** | [**Array&lt;ContextChunk&gt;**](ContextChunk.md) |  |  |
| **tokens** | **Integer** |  |  |
| **dropped** | **Array&lt;String&gt;** | Ranked passages that did not fit max_tokens. | [optional] |
| **providers** | [**Hash&lt;String, ContextResponseProvidersValue&gt;**](ContextResponseProvidersValue.md) |  |  |
| **reranked** | **Boolean** |  | [optional] |
| **ms** | **Float** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ContextResponse.new(
  query: null,
  chunks: null,
  tokens: null,
  dropped: null,
  providers: null,
  reranked: null,
  ms: null
)
```

