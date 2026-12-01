# ChatPanel::ContextsSuggestRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **title** | **String** |  | [optional] |
| **text** | **String** |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 3] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ContextsSuggestRequest.new(
  id: null,
  title: null,
  text: null,
  limit: null
)
```

