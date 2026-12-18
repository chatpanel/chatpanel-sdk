# ChatPanel::TaskEvent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **task** | [**Task**](Task.md) |  |  |
| **summary** | [**TaskSummary**](TaskSummary.md) |  |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::TaskEvent.new(
  type: null,
  task: null,
  summary: null
)
```

