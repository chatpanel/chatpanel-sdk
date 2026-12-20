# ChatPanel::KbKnownValue

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **value** | **Object** | As the documents state it. |  |
| **applies_to** | **String** |  | [optional] |
| **url** | **String** | The address of the document that states it — outlives the index, as a passage id does not. | [optional] |
| **doc** | **String** |  | [optional] |
| **page** | **Integer** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbKnownValue.new(
  value: null,
  applies_to: null,
  url: null,
  doc: null,
  page: null
)
```

