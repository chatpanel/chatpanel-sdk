# ChatPanel::RetrievalSearchTavily200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **query** | **String** |  |  |
| **answer** | **String** |  | [optional] |
| **images** | **Array&lt;String&gt;** |  | [optional] |
| **follow_up_questions** | **Array&lt;String&gt;** |  | [optional] |
| **response_time** | **Float** |  |  |
| **results** | [**Array&lt;RetrievalSearchTavily200ResponseResultsInner&gt;**](RetrievalSearchTavily200ResponseResultsInner.md) |  |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::RetrievalSearchTavily200Response.new(
  query: null,
  answer: null,
  images: null,
  follow_up_questions: null,
  response_time: null,
  results: null
)
```

