# ChatPanel::SettingsImportResult

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ok** | **Boolean** |  |  |
| **sections** | **Array&lt;String&gt;** | The shared sections restored. | [optional] |
| **applied** | **Array&lt;String&gt;** | The gateway config sections restored. | [optional] |
| **_redo** | [**Array&lt;RestoreItem&gt;**](RestoreItem.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::SettingsImportResult.new(
  ok: null,
  sections: null,
  applied: null,
  _redo: null
)
```

