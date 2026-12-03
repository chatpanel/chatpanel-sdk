# ChatPanel::DestinationInput

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Letters, numbers, spaces and . _ : @ + ( ) - ; no slashes. |  |
| **type** | **String** |  | [optional][default to &#39;api&#39;] |
| **models** | [**DestinationInputModels**](DestinationInputModels.md) |  | [optional] |
| **base_url** | **String** | api: required, http(s). | [optional] |
| **protocol** | **String** |  | [optional][default to &#39;openai&#39;] |
| **api_key** | **String** | api: write-only. Leave out to keep the saved one (same address only). | [optional] |
| **agent** | **String** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::DestinationInput.new(
  id: null,
  type: null,
  models: null,
  base_url: null,
  protocol: null,
  api_key: null,
  agent: null
)
```

