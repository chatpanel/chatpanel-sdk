# ChatPanel::KbScoreRowsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **result** | **String** |  |  |
| **missing** | **Array&lt;Hash&lt;String, Object&gt;&gt;** | &#x60;{ value, lost, why?, rank? }&#x60; for each value not given. | [optional] |
| **wrong** | **Array&lt;Object&gt;** | Values given that are not among the known ones. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbScoreRowsInner.new(
  id: null,
  result: null,
  missing: null,
  wrong: null
)
```

