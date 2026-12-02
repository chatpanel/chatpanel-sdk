# ChatPanel::ExtractOutlineEntry

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **title** | **String** |  |  |
| **page** | **Integer** | The page it points at (1-based); 0 when it points nowhere. |  |
| **level** | **Integer** | 1 for a top-level entry, 2 under it. |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ExtractOutlineEntry.new(
  title: null,
  page: null,
  level: null
)
```

