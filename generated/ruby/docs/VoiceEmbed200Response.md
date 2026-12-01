# ChatPanel::VoiceEmbed200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **vec** | **Array&lt;Float&gt;** | Unit length, five decimals. Its length is the model&#39;s (256 for the default). |  |
| **seconds** | **Float** | How much audio was embedded. |  |
| **model** | **String** | The speaker model that made it — a print from one model does not match another&#39;s. |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::VoiceEmbed200Response.new(
  vec: null,
  seconds: null,
  model: null
)
```

