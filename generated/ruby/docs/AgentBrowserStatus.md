# ChatPanel::AgentBrowserStatus

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **available** | **Boolean** | A Chromium-family browser is installed for tasks to use. | [optional] |
| **running** | **Boolean** |  | [optional] |
| **headless** | **Boolean** |  | [optional] |
| **tabs** | **Integer** |  | [optional] |
| **reason** | **String** |  | [optional] |
| **sign_in** | **Boolean** | Gateway 0.229.0+: the window opened for the person to sign in is still held open. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::AgentBrowserStatus.new(
  available: null,
  running: null,
  headless: null,
  tabs: null,
  reason: null,
  sign_in: null
)
```

