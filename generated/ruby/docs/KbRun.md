# ChatPanel::KbRun

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **schema** | **Hash&lt;String, Object&gt;** |  | [optional] |
| **fields** | [**Array&lt;KbExtractField&gt;**](KbExtractField.md) |  | [optional] |
| **answers** | [**Array&lt;KbExtractResult&gt;**](KbExtractResult.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbRun.new(
  schema: null,
  fields: null,
  answers: null
)
```

