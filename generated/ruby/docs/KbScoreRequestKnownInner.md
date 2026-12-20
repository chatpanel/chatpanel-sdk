# ChatPanel::KbScoreRequestKnownInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **values** | [**Array&lt;KbKnownValue&gt;**](KbKnownValue.md) | Every value the documents state; &#x60;[]&#x60; when they state none. | [optional] |
| **_not** | [**Array&lt;KbKnownValue&gt;**](KbKnownValue.md) | Values looked at and found wrong. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbScoreRequestKnownInner.new(
  id: null,
  values: null,
  _not: null
)
```

