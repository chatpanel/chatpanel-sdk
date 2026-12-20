# ChatPanel::TasksFollowUpRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **text** | **String** | The follow-up — \&quot;and next week?\&quot;, \&quot;carry on\&quot;. |  |
| **model** | **String** | Move the task to another model for this turn and after. | [optional] |
| **budget** | [**TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::TasksFollowUpRequest.new(
  text: null,
  model: null,
  budget: null
)
```

