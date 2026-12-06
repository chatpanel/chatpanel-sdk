# ChatPanel::TailscaleState

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** |  |  |
| **address** | **String** | This computer&#39;s https://…ts.net origin. | [optional] |
| **tailnet** | **String** | The tailnet&#39;s DNS name (never its owner&#39;s email). | [optional] |
| **serving** | **Boolean** |  | [optional] |
| **serving_other** | **String** | Another target already on the Link path — setting up replaces it. | [optional] |
| **why** | **String** | What the person does about a state that is not ready. | [optional] |
| **row** | [**TailscaleStateRow**](TailscaleStateRow.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::TailscaleState.new(
  state: null,
  address: null,
  tailnet: null,
  serving: null,
  serving_other: null,
  why: null,
  row: null
)
```

