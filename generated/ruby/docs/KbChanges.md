# ChatPanel::KbChanges

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **documents** | [**Array&lt;KbChangesDocumentsInner&gt;**](KbChangesDocumentsInner.md) |  |  |
| **gone** | **Array&lt;String&gt;** | Documents that do not hold now, or were taken out of the base. |  |
| **plan** | [**KbChangesPlan**](KbChangesPlan.md) |  | [optional] |
| **schema** | [**KbChangesSchema**](KbChangesSchema.md) |  | [optional] |
| **answers** | [**KbChangesAnswers**](KbChangesAnswers.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbChanges.new(
  documents: null,
  gone: null,
  plan: null,
  schema: null,
  answers: null
)
```

