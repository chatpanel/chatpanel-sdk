# ChatPanel::KbSearchResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **results** | [**Array&lt;KbPassage&gt;**](KbPassage.md) |  |  |
| **instructions** | [**KbInstructions**](KbInstructions.md) |  | [optional] |
| **lanes** | [**KbSearchResponseLanes**](KbSearchResponseLanes.md) |  |  |
| **queries** | **Array&lt;String&gt;** | The query shapes searched. |  |
| **ms** | **Float** |  |  |
| **unread** | [**Array&lt;KbUnread&gt;**](KbUnread.md) | Pages this search could not see. Absent when there are none. | [optional] |
| **count** | [**Array&lt;KbWordCount&gt;**](KbWordCount.md) | One for each word of the request&#39;s &#x60;count&#x60;, in its order. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbSearchResponse.new(
  results: null,
  instructions: null,
  lanes: null,
  queries: null,
  ms: null,
  unread: null,
  count: null
)
```

