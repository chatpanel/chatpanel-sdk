# ChatPanel::RuntimeServiceRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **action** | **String** |  | [optional][default to &#39;start&#39;] |
| **model** | **String** | With &#x60;action: model&#x60; or &#x60;delete-model&#x60; — a catalogue id or a Hugging Face owner/name (a GGUF as owner/repo:QUANT). | [optional] |
| **force** | **Boolean** | With &#x60;action: start&#x60; (gateway 0.74+) — start a native model past the live-memory check (&#x60;GET /v1/runtime/plan&#x60;). | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::RuntimeServiceRequest.new(
  action: null,
  model: null,
  force: null
)
```

