# ChatPanel::KbWholeGraph

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **nodes** | [**Array&lt;KbWholeGraphNodesInner&gt;**](KbWholeGraphNodesInner.md) |  |  |
| **edges** | [**Array&lt;KbWholeGraphEdgesInner&gt;**](KbWholeGraphEdgesInner.md) |  |  |
| **communities** | [**Array&lt;KbWholeGraphCommunitiesInner&gt;**](KbWholeGraphCommunitiesInner.md) |  |  |
| **total** | [**KbWholeGraphTotal**](KbWholeGraphTotal.md) |  | [optional] |
| **items** | [**Array&lt;KbWholeGraphItemsInner&gt;**](KbWholeGraphItemsInner.md) | The Library only: every thing it holds, each beside the names it says. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbWholeGraph.new(
  nodes: null,
  edges: null,
  communities: null,
  total: null,
  items: null
)
```

