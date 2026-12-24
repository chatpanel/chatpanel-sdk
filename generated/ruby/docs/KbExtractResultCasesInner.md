# ChatPanel::KbExtractResultCasesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **_case** | **String** |  |  |
| **state** | **String** |  |  |
| **passages** | **Array&lt;String&gt;** | With no &#x60;model&#x60;: the passages that name this case and answer the field. Empty with &#x60;general&#x60;: only rules for all cases were found. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbExtractResultCasesInner.new(
  _case: null,
  state: null,
  passages: null
)
```

