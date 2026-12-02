# ChatPanel::KbWholeGraph

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **nodes** | [**Array&lt;KbWholeGraphNodesInner&gt;**](KbWholeGraphNodesInner.md) |  |  |
| **edges** | [**Array&lt;KbWholeGraphEdgesInner&gt;**](KbWholeGraphEdgesInner.md) |  |  |
| **communities** | [**Array&lt;KbWholeGraphCommunitiesInner&gt;**](KbWholeGraphCommunitiesInner.md) |  |  |
| **total** | [**KbWholeGraphTotal**](KbWholeGraphTotal.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbWholeGraph.new(
  nodes: null,
  edges: null,
  communities: null,
  total: null
)
```

