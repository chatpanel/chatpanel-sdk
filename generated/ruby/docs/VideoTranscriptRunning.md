# ChatPanel::VideoTranscriptRunning

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **running** | **Boolean** |  |  |
| **message** | **String** | How far it is, as a sentence to pass on. |  |
| **progress** | [**VideoProgress**](VideoProgress.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::VideoTranscriptRunning.new(
  running: null,
  message: null,
  progress: null
)
```

