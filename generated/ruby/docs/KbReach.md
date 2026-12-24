# ChatPanel::KbReach

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **others** | [**Array&lt;KbReachPart&gt;**](KbReachPart.md) | Parts set out for other cases only: not searched, and no value is taken from them. |  |
| **sometimes** | [**Array&lt;KbReachPart&gt;**](KbReachPart.md) | Parts that hold on a condition: a value from one carries it in &#x60;when&#x60;. |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbReach.new(
  others: null,
  sometimes: null
)
```

