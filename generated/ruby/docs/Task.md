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
| **approvals** | [**TaskApprovals**](TaskApprovals.md) |  | [optional][default to &#39;ask&#39;] |
| **browser** | [**TaskBrowser**](TaskBrowser.md) |  | [optional][default to &#39;separate&#39;] |
| **log** | [**Array&lt;TaskLogLine&gt;**](TaskLogLine.md) |  |  |
| **turns** | [**Array&lt;TaskTurnsInner&gt;**](TaskTurnsInner.md) | Gateway 0.228.0+: the exchanges before the one now, oldest first. &#x60;goal&#x60; stays the first request and &#x60;result&#x60; the latest answer. | [optional] |
| **ask** | [**TaskAsk**](TaskAsk.md) |  | [optional] |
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
  approvals: null,
  browser: null,
  log: null,
  turns: null,
  ask: null,
  summary: null
)
```

