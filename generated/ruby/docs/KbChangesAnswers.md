# ChatPanel::KbChangesAnswers

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **same** | **Array&lt;String&gt;** |  | [optional] |
| **changed** | [**Array&lt;KbChangesAnswersChangedInner&gt;**](KbChangesAnswersChangedInner.md) |  | [optional] |
| **cases** | [**Array&lt;KbChangesAnswersChangedInner&gt;**](KbChangesAnswersChangedInner.md) | The same values, for cases worded differently. | [optional] |
| **unknown** | **Array&lt;String&gt;** | One run did not answer for it: nothing is known of a change. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbChangesAnswers.new(
  same: null,
  changed: null,
  cases: null,
  unknown: null
)
```

