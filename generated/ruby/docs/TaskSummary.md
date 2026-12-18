# ChatPanel::TaskSummary

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **title** | **String** |  |  |
| **from** | **String** |  | [optional] |
| **status** | [**TaskStatus**](TaskStatus.md) |  |  |
| **reason** | **String** |  | [optional] |
| **need** | [**TaskNeed**](TaskNeed.md) |  | [optional] |
| **steps** | **Integer** |  |  |
| **budget** | [**TaskSummaryBudget**](TaskSummaryBudget.md) |  | [optional] |
| **active_ms** | **Integer** |  | [optional] |
| **created_at** | **Integer** |  | [optional] |
| **updated_at** | **Integer** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::TaskSummary.new(
  id: null,
  title: null,
  from: null,
  status: null,
  reason: null,
  need: null,
  steps: null,
  budget: null,
  active_ms: null,
  created_at: null,
  updated_at: null
)
```

