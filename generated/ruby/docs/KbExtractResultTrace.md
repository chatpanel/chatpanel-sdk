# ChatPanel::KbExtractResultTrace

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **queries** | **Array&lt;String&gt;** |  | [optional] |
| **read** | **Array&lt;String&gt;** |  | [optional] |
| **rounds** | **Integer** |  | [optional] |
| **seeks** | **Array&lt;Hash&lt;String, Object&gt;&gt;** | Each time it was looked for elsewhere: &#x60;{ searches, around, fresh }&#x60; — leads asked for, and passages not read before that they brought. | [optional] |
| **follows** | **Array&lt;Hash&lt;String, Object&gt;&gt;** | Each place it was sent to: &#x60;{ ref, from, state, passages }&#x60; - &#x60;opened&#x60;, &#x60;read&#x60; already, &#x60;empty&#x60;, &#x60;missing&#x60;. | [optional] |
| **calls** | **Integer** |  | [optional] |
| **search_ms** | **Float** |  | [optional] |
| **model_ms** | **Float** |  | [optional] |
| **lost** | **String** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbExtractResultTrace.new(
  queries: null,
  read: null,
  rounds: null,
  seeks: null,
  follows: null,
  calls: null,
  search_ms: null,
  model_ms: null,
  lost: null
)
```

