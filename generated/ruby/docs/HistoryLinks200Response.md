# ChatPanel::HistoryLinks200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ok** | **Boolean** |  |  |
| **ready** | **Boolean** |  |  |
| **v** | **Integer** | The version of the rule that made them. | [optional] |
| **links** | **Array&lt;Array&lt;Object&gt;&gt;** | &#x60;[id, other id, strength]&#x60;, each pair once. |  |
| **groups** | [**Array&lt;HistoryLinks200ResponseGroupsInner&gt;**](HistoryLinks200ResponseGroupsInner.md) |  |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::HistoryLinks200Response.new(
  ok: null,
  ready: null,
  v: null,
  links: null,
  groups: null
)
```

