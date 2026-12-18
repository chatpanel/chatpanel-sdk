# ChatPanel::AgentBrowserStatus

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **available** | **Boolean** | A Chromium-family browser is installed for tasks to use. | [optional] |
| **running** | **Boolean** |  | [optional] |
| **headless** | **Boolean** |  | [optional] |
| **tabs** | **Integer** |  | [optional] |
| **reason** | **String** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::AgentBrowserStatus.new(
  available: null,
  running: null,
  headless: null,
  tabs: null,
  reason: null
)
```

