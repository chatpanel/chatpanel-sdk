# ChatPanel::Routine

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **title** | **String** |  |  |
| **goal** | **String** | Only when one routine is read (routines.get). | [optional] |
| **schedule** | [**Schedule**](Schedule.md) |  |  |
| **_when** | **String** | The schedule in words |  |
| **enabled** | **Boolean** |  |  |
| **next_at** | **Integer** |  | [optional] |
| **approvals** | [**TaskApprovals**](TaskApprovals.md) |  | [default to &#39;ask&#39;] |
| **model** | **String** |  | [optional] |
| **budget** | [**RoutineBudget**](RoutineBudget.md) |  | [optional] |
| **on_missed** | **String** |  | [optional] |
| **runs** | **Integer** |  |  |
| **last_at** | **Integer** |  | [optional] |
| **last_task_id** | **String** |  | [optional] |
| **note** | **String** | Why the last occurrence did not run; empty when it did. | [optional] |
| **created_at** | **Integer** |  | [optional] |
| **updated_at** | **Integer** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::Routine.new(
  id: null,
  title: null,
  goal: null,
  schedule: null,
  _when: null,
  enabled: null,
  next_at: null,
  approvals: null,
  model: null,
  budget: null,
  on_missed: null,
  runs: null,
  last_at: null,
  last_task_id: null,
  note: null,
  created_at: null,
  updated_at: null
)
```

