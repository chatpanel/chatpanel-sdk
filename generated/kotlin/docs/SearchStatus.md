
# SearchStatus

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **engines** | [**kotlin.collections.List&lt;SearchStatusEnginesInner&gt;**](SearchStatusEnginesInner.md) |  |  |
| **order** | **kotlin.collections.List&lt;kotlin.String&gt;** | The person&#39;s pins, first to last. |  |
| **fanout** | [**inline**](#Fanout) |  |  |
| **spread** | **kotlin.Boolean** |  |  [optional] |
| **resting** | [**kotlin.collections.List&lt;SearchTrailResting&gt;**](SearchTrailResting.md) |  |  [optional] |
| **searxng** | **kotlin.String** | &#x60;off&#x60; · &#x60;unknown&#x60; · &#x60;ready&#x60; · &#x60;down&#x60;. |  [optional] |
| **browser** | [**SearchStatusBrowser**](SearchStatusBrowser.md) |  |  [optional] |


<a id="Fanout"></a>
## Enum: fanout
| Name | Value |
| ---- | ----- |
| fanout | auto, always, never |



