# ChatPanel::DictationEditDecision

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **kind** | **String** |  |  |
| **scope** | **String** | scratch / replace / transform: how much it covers; from_now_on (transform) is a standing mode. | [optional] |
| **text** | **String** | replace: the new words, as the utterance spells them. | [optional] |
| **find** | **String** | change: the written words to swap. | [optional] |
| **to** | **String** | change: what they become. | [optional] |
| **speaker** | **String** | rename_speaker: the label, e.g. &#39;Speaker 3&#39;. | [optional] |
| **name** | **String** | rename_speaker: who that speaker is. | [optional] |
| **language** | **String** | language: an ISO 639-1 code. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::DictationEditDecision.new(
  kind: null,
  scope: null,
  text: null,
  find: null,
  to: null,
  speaker: null,
  name: null,
  language: null
)
```

