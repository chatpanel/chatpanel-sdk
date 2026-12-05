# ChatPanel::ContextRef

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | &#x60;&lt;type&gt;:&lt;id&gt;&#x60;. |  |
| **type** | **String** |  |  |
| **id** | **String** |  | [optional] |
| **name** | **String** |  | [optional] |
| **provider** | **String** |  | [optional] |
| **no_access** | **String** | Overrides the context&#39;s choice for this ref. | [optional] |
| **locked** | **Boolean** | The caller cannot open it in its own system; only its name is shown. | [optional] |
| **at** | **Integer** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ContextRef.new(
  key: null,
  type: null,
  id: null,
  name: null,
  provider: null,
  no_access: null,
  locked: null,
  at: null
)
```

