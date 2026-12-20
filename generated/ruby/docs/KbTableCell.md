# ChatPanel::KbTableCell

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **r** | **Integer** |  |  |
| **c** | **Integer** |  |  |
| **rs** | **Integer** | Rows it covers, when more than one. | [optional] |
| **cs** | **Integer** | Columns it covers, when more than one. | [optional] |
| **text** | **String** |  |  |
| **_in** | **Float** | How far a label is set in: what is under what. | [optional] |
| **box** | **Array&lt;Float&gt;** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbTableCell.new(
  r: null,
  c: null,
  rs: null,
  cs: null,
  text: null,
  _in: null,
  box: null
)
```

