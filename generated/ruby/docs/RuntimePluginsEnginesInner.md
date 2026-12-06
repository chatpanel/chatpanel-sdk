# ChatPanel::RuntimePluginsEnginesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **label** | **String** |  |  |
| **kind** | **String** | local | remote for a manifest; local | container for a built-in. |  |
| **builtin** | **Boolean** |  | [optional] |
| **source** | **String** | shipped | own | [optional] |
| **provides** | **Array&lt;String&gt;** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::RuntimePluginsEnginesInner.new(
  id: null,
  label: null,
  kind: null,
  builtin: null,
  source: null,
  provides: null
)
```

