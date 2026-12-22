# ChatPanel::SettingsImport

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **settings** | **Hash&lt;String, Object&gt;** | A domain object whose shape is owned by &#x60;@chatpanel/events&#x60;; the SDK carries it as-is. | [optional] |
| **gateway** | [**GatewaySettings**](GatewaySettings.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::SettingsImport.new(
  settings: null,
  gateway: null
)
```

