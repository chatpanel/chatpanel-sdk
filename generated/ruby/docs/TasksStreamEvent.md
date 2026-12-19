# ChatPanel::TasksStreamEvent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | &#x60;text&#x60; (gateway 0.191.0+) is what a running task&#39;s model is writing now — live, never stored; skip it if you only need moves. |  |
| **at** | **Integer** | On &#x60;hello&#x60;. | [optional] |
| **id** | **String** | The task that changed | [optional] |
| **removed** | **Boolean** |  | [optional] |
| **text** | **String** | On &#x60;text&#x60;: the words so far in the model&#39;s current reply — its narration, or the answer it is writing. Each frame replaces the last. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::TasksStreamEvent.new(
  type: null,
  at: null,
  id: null,
  removed: null,
  text: null
)
```

