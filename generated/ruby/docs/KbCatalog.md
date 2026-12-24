# ChatPanel::KbCatalog

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **version** | **String** |  | [optional] |
| **title** | **String** |  | [optional] |
| **guide** | **String** | How to read these documents, told to the model with every field. | [optional] |
| **groups** | [**Array&lt;KbCatalogGroup&gt;**](KbCatalogGroup.md) |  | [optional] |
| **fields** | [**Array&lt;KbCatalogField&gt;**](KbCatalogField.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbCatalog.new(
  id: null,
  version: null,
  title: null,
  guide: null,
  groups: null,
  fields: null
)
```

