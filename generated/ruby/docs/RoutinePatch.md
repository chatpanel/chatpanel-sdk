# ChatPanel::RoutinePatch

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **goal** | **String** |  | [optional] |
| **schedule** | [**Schedule**](Schedule.md) |  | [optional] |
| **approvals** | [**TaskApprovals**](TaskApprovals.md) |  | [optional][default to &#39;ask&#39;] |
| **model** | **String** |  | [optional] |
| **on_missed** | **String** |  | [optional] |
| **enabled** | **Boolean** |  | [optional] |
| **budget** | [**TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::RoutinePatch.new(
  goal: null,
  schedule: null,
  approvals: null,
  model: null,
  on_missed: null,
  enabled: null,
  budget: null
)
```

