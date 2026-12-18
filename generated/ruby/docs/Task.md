# ChatPanel::Task

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **goal** | **String** |  |  |
| **title** | **String** |  | [optional] |
| **status** | [**TaskStatus**](TaskStatus.md) |  |  |
| **result** | **String** |  | [optional] |
| **reason** | **String** |  | [optional] |
| **log** | [**Array&lt;TaskLogLine&gt;**](TaskLogLine.md) |  |  |
| **summary** | [**TaskSummary**](TaskSummary.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::Task.new(
  id: null,
  goal: null,
  title: null,
  status: null,
  result: null,
  reason: null,
  log: null,
  summary: null
)
```

