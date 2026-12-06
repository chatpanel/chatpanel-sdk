# ChatPanel::RuntimePlugins

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ok** | **Boolean** |  | [optional] |
| **engines** | [**Array&lt;RuntimePluginsEnginesInner&gt;**](RuntimePluginsEnginesInner.md) |  | [optional] |
| **refused** | [**Array&lt;RuntimePluginsRefusedInner&gt;**](RuntimePluginsRefusedInner.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::RuntimePlugins.new(
  ok: null,
  engines: null,
  refused: null
)
```

