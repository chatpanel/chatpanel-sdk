# ChatPanel::KbInstructionsResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **instructions** | [**KbInstructions**](KbInstructions.md) |  |  |
| **can_instruct** | **Boolean** | May this caller set them — the gateway&#39;s token, not a team copy. A client draws one box for a person&#39;s own base, the administrator&#39;s read-only beside the person&#39;s own otherwise. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbInstructionsResponse.new(
  instructions: null,
  can_instruct: null
)
```

