# ChatPanel::RoutineCreate

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **goal** | **String** | The person&#39;s own words — each run&#39;s goal. |  |
| **schedule** | [**Schedule**](Schedule.md) |  |  |
| **approvals** | [**TaskApprovals**](TaskApprovals.md) |  | [optional][default to &#39;ask&#39;] |
| **model** | **String** | The model each run uses; absent means the gateway&#39;s tasks.model. | [optional] |
| **on_missed** | **String** |  | [optional][default to &#39;runOnce&#39;] |
| **budget** | [**TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::RoutineCreate.new(
  goal: null,
  schedule: null,
  approvals: null,
  model: null,
  on_missed: null,
  budget: null
)
```

