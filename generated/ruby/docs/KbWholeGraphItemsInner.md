# ChatPanel::KbWholeGraphItemsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **label** | **String** | Its title. |  |
| **type** | **String** |  | [optional] |
| **kind** | **String** |  |  |
| **date** | **Integer** |  | [optional] |
| **near** | **Array&lt;String&gt;** | Ids of &#x60;nodes&#x60;, the ones it is most about first. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbWholeGraphItemsInner.new(
  id: null,
  label: null,
  type: null,
  kind: null,
  date: null,
  near: null
)
```

