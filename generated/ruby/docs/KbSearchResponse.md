# ChatPanel::KbSearchResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **results** | [**Array&lt;KbPassage&gt;**](KbPassage.md) |  |  |
| **instructions** | [**KbInstructions**](KbInstructions.md) |  | [optional] |
| **lanes** | [**KbSearchResponseLanes**](KbSearchResponseLanes.md) |  |  |
| **queries** | **Array&lt;String&gt;** | The query shapes searched. |  |
| **ms** | **Float** |  |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbSearchResponse.new(
  results: null,
  instructions: null,
  lanes: null,
  queries: null,
  ms: null
)
```

