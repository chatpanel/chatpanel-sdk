# ChatPanel::ContextTurnClosed

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **bases** | [**Array&lt;ContextTurnClosedBasesInner&gt;**](ContextTurnClosedBasesInner.md) |  | [optional] |
| **folders** | [**Array&lt;ContextTurnFoldersInner&gt;**](ContextTurnFoldersInner.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ContextTurnClosed.new(
  bases: null,
  folders: null
)
```

