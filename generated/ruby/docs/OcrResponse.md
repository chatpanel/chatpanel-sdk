# ChatPanel::OcrResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **hash** | **String** | SHA-256 of the bytes. |  |
| **reader** | **String** | Who read. |  |
| **where** | **String** | Where it runs. |  |
| **of** | **Integer** | How many pages the document has. |  |
| **pages** | [**Array&lt;OcrPage&gt;**](OcrPage.md) |  |  |
| **ms** | **Float** |  |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::OcrResponse.new(
  hash: null,
  reader: null,
  where: null,
  of: null,
  pages: null,
  ms: null
)
```

