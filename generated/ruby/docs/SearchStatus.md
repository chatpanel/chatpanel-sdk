# ChatPanel::SearchStatus

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **engines** | [**Array&lt;SearchStatusEnginesInner&gt;**](SearchStatusEnginesInner.md) |  |  |
| **order** | **Array&lt;String&gt;** | The person&#39;s pins, first to last. |  |
| **spread** | **Boolean** |  | [optional] |
| **fanout** | **String** |  |  |
| **resting** | [**Array&lt;SearchTrailResting&gt;**](SearchTrailResting.md) |  | [optional] |
| **searxng** | **String** | &#x60;off&#x60; · &#x60;unknown&#x60; · &#x60;ready&#x60; · &#x60;down&#x60;. | [optional] |
| **browser** | [**SearchStatusBrowser**](SearchStatusBrowser.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::SearchStatus.new(
  engines: null,
  order: null,
  spread: null,
  fanout: null,
  resting: null,
  searxng: null,
  browser: null
)
```

