# ChatPanel::KbEmbedResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **embedded** | **Integer** |  |  |
| **left** | **Integer** | Passages still without a vector: a call works for about two minutes, the rest goes on in the background; ask again to wait for more (gateway 0.204.1+). | [optional] |
| **vectors** | **Integer** |  |  |
| **model** | **String** |  | [optional] |
| **dims** | **Integer** |  | [optional] |
| **state** | **String** | &#x60;ready&#x60;, &#x60;idle&#x60;, &#x60;loading&#x60;, &#x60;downloading&#x60;, &#x60;down&#x60;, &#x60;off&#x60;. |  |
| **progress** | **Hash&lt;String, Object&gt;** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbEmbedResponse.new(
  embedded: null,
  left: null,
  vectors: null,
  model: null,
  dims: null,
  state: null,
  progress: null
)
```

