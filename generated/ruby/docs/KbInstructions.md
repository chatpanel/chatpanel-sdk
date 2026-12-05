# ChatPanel::KbInstructions

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **text** | **String** |  |  |
| **personal** | **String** | &#x60;off&#x60;: a person&#39;s own instructions are not sent with this base. |  |
| **at** | **Integer** | When they were last set (ms since the epoch). | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbInstructions.new(
  text: null,
  personal: null,
  at: null
)
```

