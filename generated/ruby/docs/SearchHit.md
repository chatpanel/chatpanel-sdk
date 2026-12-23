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
| **joined** | **Boolean** | Of &#x60;history.related&#x60;: true for a record about the same thing, false for one that only shares its words. | [optional] |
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
  joined: null,
  facet_match: null
)
```

