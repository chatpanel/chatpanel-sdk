# ChatPanel::OcrReaders

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **readers** | [**Array&lt;OcrReadersReadersInner&gt;**](OcrReadersReadersInner.md) |  |  |
| **default** | **String** | What &#x60;auto&#x60; means now. | [optional] |
| **max_pages** | **Integer** | The most pages one call reads. |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::OcrReaders.new(
  readers: null,
  default: null,
  max_pages: null
)
```

