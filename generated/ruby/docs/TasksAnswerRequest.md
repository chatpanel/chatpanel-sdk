# ChatPanel::TasksAnswerRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **need_id** | **String** |  |  |
| **choice** | **String** |  |  |
| **text** | **String** |  | [optional] |
| **via** | **String** | The answer came from a chat app; see above. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::TasksAnswerRequest.new(
  need_id: null,
  choice: null,
  text: null,
  via: null
)
```

