# ChatPanel::KbTableNote

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **mark** | **String** |  | [optional] |
| **text** | **String** |  |  |
| **_true** | **String** | In a citation: what the mark stands on - the &#x60;value&#x60;, its &#x60;row&#x60;, its &#x60;column&#x60; or the &#x60;caption&#x60;. | [optional] |
| **states** | **Boolean** | In a citation: the value is stated by this note, not by a cell. | [optional] |
| **page** | **Integer** |  | [optional] |
| **box** | **Array&lt;Float&gt;** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbTableNote.new(
  mark: null,
  text: null,
  _true: null,
  states: null,
  page: null,
  box: null
)
```

