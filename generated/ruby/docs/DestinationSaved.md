# ChatPanel::DestinationSaved

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **destination** | [**Destination**](Destination.md) |  |  |
| **key_dropped** | **Boolean** | The saved key was not kept because the address changed — ask for it again. |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::DestinationSaved.new(
  destination: null,
  key_dropped: null
)
```

