# ChatPanel::KbCatalogGroup

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **title** | **String** |  | [optional] |
| **role** | **String** | Who reads these fields. | [optional] |
| **role_title** | **String** |  | [optional] |
| **guide** | **String** | How to read this group&#39;s fields. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbCatalogGroup.new(
  id: null,
  title: null,
  role: null,
  role_title: null,
  guide: null
)
```

