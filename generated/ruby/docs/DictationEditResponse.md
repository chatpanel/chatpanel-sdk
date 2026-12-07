# ChatPanel::DictationEditResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **decision** | [**DictationEditDecision**](DictationEditDecision.md) |  |  |
| **confidence** | **Float** | The model&#39;s probability for the kind; an instruction under 0.9 is already answered as text. |  |
| **heard** | **String** | When the answer is text: the likeliest command, if at least 5 % likely — a near-miss for the activity log (a line read as words at 0.899, change behind it). Absent otherwise. Since gateway 0.173.6. | [optional] |
| **heard_confidence** | **Float** | How likely &#x60;heard&#x60; was. Since gateway 0.173.6. | [optional] |
| **ms** | **Float** |  | [optional] |
| **model** | **String** |  | [optional] |
| **state** | **String** | The engine&#39;s state: ready, loading, downloading, error or off. |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::DictationEditResponse.new(
  decision: null,
  confidence: null,
  heard: null,
  heard_confidence: null,
  ms: null,
  model: null,
  state: null
)
```

