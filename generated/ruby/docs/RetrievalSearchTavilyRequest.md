# ChatPanel::RetrievalSearchTavilyRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **query** | **String** |  |  |
| **max_results** | **Integer** |  | [optional] |
| **include_raw_content** | [**RetrievalSearchTavilyRequestIncludeRawContent**](RetrievalSearchTavilyRequestIncludeRawContent.md) |  | [optional] |
| **time_range** | **String** |  | [optional] |
| **days** | **Integer** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::RetrievalSearchTavilyRequest.new(
  query: null,
  max_results: null,
  include_raw_content: null,
  time_range: null,
  days: null
)
```

