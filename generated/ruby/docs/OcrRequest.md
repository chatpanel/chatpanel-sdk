# ChatPanel::OcrRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | The file name; the bytes decide what it is. | [optional] |
| **data** | **String** | The PDF or image, base64. At most 64 MB decoded. |  |
| **pages** | **Array&lt;Integer&gt;** | Which pages, 1-based. Absent: the first ones. | [optional] |
| **reader** | **String** | &#x60;auto&#x60; (the default), &#x60;system&#x60;, or a reader&#39;s &#x60;id&#x60;. | [optional] |
| **cloud** | **Boolean** | &#x60;true&#x60; allows a reader outside this machine and network to be sent the page. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::OcrRequest.new(
  name: null,
  data: null,
  pages: null,
  reader: null,
  cloud: null
)
```

