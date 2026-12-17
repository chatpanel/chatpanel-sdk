# ChatPanel::KbAddRunning

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **running** | **Boolean** |  |  |
| **message** | **String** | How far it is, as a sentence to pass on. |  |
| **progress** | [**VideoProgress**](VideoProgress.md) |  | [optional] |
| **added** | **Array&lt;Hash&gt;** | Empty: nothing has been added yet. |  |
| **skipped** | **Array&lt;Hash&gt;** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbAddRunning.new(
  running: null,
  message: null,
  progress: null,
  added: null,
  skipped: null
)
```

