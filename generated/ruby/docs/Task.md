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
| **sources** | **String** | Whose material the whole task answers from, since gateway 0.247.0 (&#x60;takes&#x60; lists &#x60;sources&#x60;): &#x60;mine-only&#x60; closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; &#x60;mine-first&#x60; looks in the person&#39;s material first; &#x60;web-first&#x60; leads with the web. Absent or empty: the person&#39;s setting, as it stands while the task runs. A caller other than the person&#39;s own client can only narrow it to &#x60;mine-only&#x60;, and a value that is not one of the three reads as &#x60;mine-only&#x60;. When it is absent the &#x60;x-chatpanel-sources&#x60; header of the request is read instead. | [optional] |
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
  sources: null,
  log: null,
  turns: null,
  ask: null,
  summary: null
)
```

