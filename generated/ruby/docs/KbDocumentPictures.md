# ChatPanel::KbDocumentPictures

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **found** | **Integer** |  |  |
| **described** | **Integer** |  |  |
| **nothing** | **Integer** | Looked at, and nothing to say: a logo, a border. |  |
| **failed** | **Integer** |  |  |
| **waiting** | **Integer** |  |  |
| **dropped** | **Integer** | Statements left out because a figure in them is not on the page. |  |
| **unread** | **String** | The pages that ARE a picture and whose writing nobody has read: &#x60;3787-4007, 84&#x60;. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbDocumentPictures.new(
  found: null,
  described: null,
  nothing: null,
  failed: null,
  waiting: null,
  dropped: null,
  unread: null
)
```

