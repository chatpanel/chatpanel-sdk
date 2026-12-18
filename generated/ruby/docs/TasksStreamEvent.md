# ChatPanel::TasksStreamEvent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **at** | **Integer** | On &#x60;hello&#x60;. | [optional] |
| **id** | **String** | The task that changed. | [optional] |
| **removed** | **Boolean** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::TasksStreamEvent.new(
  type: null,
  at: null,
  id: null,
  removed: null
)
```

