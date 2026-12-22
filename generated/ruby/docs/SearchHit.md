# ChatPanel::SearchHit

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **score** | **Float** |  | [optional] |
| **title** | **String** |  | [optional] |
| **type** | [**RecordType**](RecordType.md) |  | [optional] |
| **date** | **Integer** |  | [optional] |
| **snippet** | **String** |  | [optional] |
| **facet_match** | **Array&lt;String&gt;** | Which facets this record matched (person, act, said-there, topic, kind) — when facets ranked the results. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::SearchHit.new(
  id: null,
  score: null,
  title: null,
  type: null,
  date: null,
  snippet: null,
  facet_match: null
)
```

