# ChatPanel::KbResearchResponseSetOut

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **doc** | **String** |  |  |
| **k** | **String** | The view key for links into the document, when this gateway signs them. | [optional] |
| **page** | **Integer** |  |  |
| **section** | **String** |  |  |
| **cite** | **String** |  |  |
| **ids** | **Array&lt;String&gt;** | Its passages, in the document&#39;s order. |  |
| **n** | **Integer** | How many rows its list has. | [optional] |
| **marks** | **Array&lt;String&gt;** | The short name each row gives. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbResearchResponseSetOut.new(
  doc: null,
  k: null,
  page: null,
  section: null,
  cite: null,
  ids: null,
  n: null,
  marks: null
)
```

