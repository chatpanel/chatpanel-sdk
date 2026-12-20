# ChatPanel::KbScoreRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **known** | [**Array&lt;KbScoreRequestKnownInner&gt;**](KbScoreRequestKnownInner.md) | The answers a person has checked, one entry a field. |  |
| **fields** | [**Array&lt;KbExtractResult&gt;**](KbExtractResult.md) | What &#x60;knowledge.extract&#x60; returned. |  |
| **before** | [**KbScore**](KbScore.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbScoreRequest.new(
  known: null,
  fields: null,
  before: null
)
```

