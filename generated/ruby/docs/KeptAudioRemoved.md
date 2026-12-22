# ChatPanel::KeptAudioRemoved

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ok** | **Boolean** |  | [optional] |
| **removed** | **Integer** | Sessions deleted. |  |
| **failed** | **Integer** | Sessions that could not be deleted; tried again at the next deletion or sweep. |  |
| **recording** | **Integer** | Sessions still recording; deleted when they end. |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KeptAudioRemoved.new(
  ok: null,
  removed: null,
  failed: null,
  recording: null
)
```

