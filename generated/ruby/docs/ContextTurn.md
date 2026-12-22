# ChatPanel::ContextTurn

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ids** | **Array&lt;String&gt;** | The binders&#39; members — searched first and only. | [optional] |
| **line** | **String** | One line for the hint on the last user message. | [optional] |
| **instructions** | **String** | The binders&#39; instructions | [optional] |
| **bases** | [**Array&lt;ContextTurnBasesInner&gt;**](ContextTurnBasesInner.md) |  | [optional] |
| **folders** | [**Array&lt;ContextTurnFoldersInner&gt;**](ContextTurnFoldersInner.md) | Folders on the caller&#39;s computer its refs point at — browsed by the turn&#39;s read-only file tools, never indexed. | [optional] |
| **closed** | [**ContextTurnClosed**](ContextTurnClosed.md) |  | [optional] |
| **tools** | [**ContextTurnTools**](ContextTurnTools.md) |  | [optional] |
| **names** | **Array&lt;String&gt;** |  | [optional] |
| **context_ids** | **Array&lt;String&gt;** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ContextTurn.new(
  ids: null,
  line: null,
  instructions: null,
  bases: null,
  folders: null,
  closed: null,
  tools: null,
  names: null,
  context_ids: null
)
```

