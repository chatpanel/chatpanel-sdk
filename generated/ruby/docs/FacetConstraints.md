# ChatPanel::FacetConstraints

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **people** | **Array&lt;String&gt;** | Names as spoken (first or full). | [optional] |
| **_self** | **Boolean** | The person asking (\&quot;what did I promise\&quot;). | [optional] |
| **says** | **Array&lt;String&gt;** |  | [optional] |
| **owes** | **Boolean** | The people named owe something (an action item assigned to them). | [optional] |
| **topics** | **Array&lt;String&gt;** |  | [optional] |
| **contains** | **Array&lt;String&gt;** |  | [optional] |
| **kind** | **String** |  | [optional] |
| **terms** | **Array&lt;String&gt;** | Words the matching line should carry. | [optional] |
| **mode** | **String** |  | [optional][default to &#39;boost&#39;] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::FacetConstraints.new(
  people: null,
  _self: null,
  says: null,
  owes: null,
  topics: null,
  contains: null,
  kind: null,
  terms: null,
  mode: null
)
```

