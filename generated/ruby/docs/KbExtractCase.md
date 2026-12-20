# ChatPanel::KbExtractCase

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **names** | **Array&lt;String&gt;** | Other ways the documents write it, besides the id. | [optional] |
| **places** | **Array&lt;String&gt;** | The parts of the documents that set it out: a chapter&#39;s or a section&#39;s number (&#x60;23.45&#x60;), or the words of a heading. It is looked for there, with the other cases of the same place, and a figure for it printed elsewhere does not end the search. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbExtractCase.new(
  id: null,
  names: null,
  places: null
)
```

