# ChatPanel::KbDocumentSeenPagesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page** | **Integer** |  |  |
| **shared** | **Float** | Of the words OCR read there, the share the model&#39;s page has too (0 to 1). |  |
| **witness** | **Integer** | How many words OCR read. With few, nothing speaks for or against the page. |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbDocumentSeenPagesInner.new(
  page: null,
  shared: null,
  witness: null
)
```

