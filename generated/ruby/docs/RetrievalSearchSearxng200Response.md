# ChatPanel::RetrievalSearchSearxng200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **query** | **String** |  |  |
| **number_of_results** | **Integer** |  |  |
| **results** | [**Array&lt;RetrievalSearchSearxng200ResponseResultsInner&gt;**](RetrievalSearchSearxng200ResponseResultsInner.md) |  |  |
| **answers** | **Array&lt;String&gt;** |  | [optional] |
| **corrections** | **Array&lt;String&gt;** |  | [optional] |
| **infoboxes** | **Array&lt;Object&gt;** |  | [optional] |
| **suggestions** | **Array&lt;String&gt;** |  | [optional] |
| **unresponsive_engines** | **Array&lt;Array&lt;String&gt;&gt;** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::RetrievalSearchSearxng200Response.new(
  query: null,
  number_of_results: null,
  results: null,
  answers: null,
  corrections: null,
  infoboxes: null,
  suggestions: null,
  unresponsive_engines: null
)
```

