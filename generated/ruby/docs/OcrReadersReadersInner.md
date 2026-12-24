# ChatPanel::OcrReadersReadersInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | What &#x60;reader&#x60; takes. |  |
| **label** | **String** |  | [optional] |
| **where** | **String** |  |  |
| **kind** | **String** | &#x60;ocr&#x60; (a model made to read pages), &#x60;system&#x60; or &#x60;model&#x60; (a chat model that sees). More may come. |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::OcrReadersReadersInner.new(
  id: null,
  label: null,
  where: null,
  kind: null
)
```

