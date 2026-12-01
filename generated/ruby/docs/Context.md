# ChatPanel::Context

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **title** | **String** |  |  |
| **color** | **String** |  |  |
| **about** | **String** |  |  |
| **keywords** | **Array&lt;String&gt;** |  |  |
| **counts** | [**ContextCounts**](ContextCounts.md) |  | [optional] |
| **last** | **Integer** | The newest item&#39;s time (ms). | [optional] |
| **updated_at** | **Integer** |  |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::Context.new(
  id: null,
  title: null,
  color: null,
  about: null,
  keywords: null,
  counts: null,
  last: null,
  updated_at: null
)
```

