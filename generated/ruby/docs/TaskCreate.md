# ChatPanel::TaskCreate

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **goal** | **String** | The person&#39;s own words. |  |
| **model** | **String** | The model to run it with; absent means the gateway&#39;s tasks.model. | [optional] |
| **from** | **String** |  | [optional][default to &#39;panel&#39;] |
| **approvals** | [**TaskApprovals**](TaskApprovals.md) |  | [optional][default to &#39;ask&#39;] |
| **browser** | [**TaskBrowser**](TaskBrowser.md) |  | [optional][default to &#39;separate&#39;] |
| **sources** | **String** | Whose material the whole task answers from, since gateway 0.247.0 (&#x60;takes&#x60; lists &#x60;sources&#x60;): &#x60;mine-only&#x60; closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; &#x60;mine-first&#x60; looks in the person&#39;s material first; &#x60;web-first&#x60; leads with the web. Absent or empty: the person&#39;s setting, as it stands while the task runs. A caller other than the person&#39;s own client can only narrow it to &#x60;mine-only&#x60;, and a value that is not one of the three reads as &#x60;mine-only&#x60;. When it is absent the &#x60;x-chatpanel-sources&#x60; header of the request is read instead. | [optional] |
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
  sources: null,
  budget: null
)
```

