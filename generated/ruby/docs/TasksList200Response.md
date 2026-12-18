# ChatPanel::TasksList200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ok** | **Boolean** |  |  |
| **tasks** | [**Array&lt;TaskSummary&gt;**](TaskSummary.md) |  |  |
| **browser** | [**AgentBrowserStatus**](AgentBrowserStatus.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::TasksList200Response.new(
  ok: null,
  tasks: null,
  browser: null
)
```

