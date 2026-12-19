# ChatPanel::TaskCreate

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **goal** | **String** | The person&#39;s own words. |  |
| **model** | **String** | The model to run it with; absent means the gateway&#39;s tasks.model. | [optional] |
| **from** | **String** |  | [optional][default to &#39;panel&#39;] |
| **approvals** | [**TaskApprovals**](TaskApprovals.md) |  | [optional][default to &#39;ask&#39;] |
| **browser** | [**TaskBrowser**](TaskBrowser.md) |  | [optional][default to &#39;separate&#39;] |
| **budget** | [**TaskCreateBudget**](TaskCreateBudget.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::TaskCreate.new(
  goal: null,
  model: null,
  from: null,
  approvals: null,
  browser: null,
  budget: null
)
```

