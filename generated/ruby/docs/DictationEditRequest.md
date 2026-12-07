# ChatPanel::DictationEditRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **utterance** | **String** | One finished utterance from speech-to-text, as heard (up to 2,000 characters). |  |
| **text** | **String** | What this dictation wrote so far; only its last 4,000 characters are read. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::DictationEditRequest.new(
  utterance: null,
  text: null
)
```

