# ChatPanel::KbUnread

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **doc** | **String** |  |  |
| **title** | **String** |  |  |
| **n** | **Integer** | How many pages. |  |
| **pages** | **String** | Which, the longest runs first: &#x60;3787-4007, 84&#x60;; ends in &#x60;…&#x60; when cut. |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbUnread.new(
  doc: null,
  title: null,
  n: null,
  pages: null
)
```

