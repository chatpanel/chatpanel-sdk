# ChatPanel::KbList

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **cards** | [**Array&lt;KbCard&gt;**](KbCard.md) | With &#x60;view&#x3D;card&#x60; (gateway 0.147.0). | [optional] |
| **remote** | [**Array&lt;KbListRemoteInner&gt;**](KbListRemoteInner.md) | With &#x60;view&#x3D;card&#x60;, for the owner: each configured gateway&#39;s bases, or why it did not answer. | [optional] |
| **kbs** | [**Array&lt;KbListKbsInner&gt;**](KbListKbsInner.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbList.new(
  cards: null,
  remote: null,
  kbs: null
)
```

