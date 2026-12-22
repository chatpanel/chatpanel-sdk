# ChatPanel::GatewaySettings

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** |  |  |
| **v** | **Integer** |  | [optional] |
| **version** | **String** | The gateway that wrote it. | [optional] |
| **config** | **Hash&lt;String, Object&gt;** | A domain object whose shape is owned by &#x60;@chatpanel/events&#x60;; the SDK carries it as-is. |  |
| **not_carried** | [**Array&lt;RestoreItem&gt;**](RestoreItem.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::GatewaySettings.new(
  type: null,
  v: null,
  version: null,
  config: null,
  not_carried: null
)
```

