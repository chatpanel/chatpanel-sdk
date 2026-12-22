# ChatPanel::HistoryFacets200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ok** | **Boolean** |  |  |
| **id** | **String** |  |  |
| **facets** | **Hash&lt;String, Object&gt;** | The compact facets stored for search (people, says, saysBy, contains, topics, acts). | [optional] |
| **guide** | [**RecordGuide**](RecordGuide.md) |  |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::HistoryFacets200Response.new(
  ok: null,
  id: null,
  facets: null,
  guide: null
)
```

