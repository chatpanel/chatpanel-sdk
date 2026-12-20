# ChatPanel::KbChangesSchema

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **added** | **Array&lt;String&gt;** |  | [optional] |
| **removed** | **Array&lt;String&gt;** |  | [optional] |
| **changed** | [**Array&lt;KbChangesSchemaChangedInner&gt;**](KbChangesSchemaChangedInner.md) |  | [optional] |
| **same** | **Array&lt;String&gt;** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbChangesSchema.new(
  added: null,
  removed: null,
  changed: null,
  same: null
)
```

