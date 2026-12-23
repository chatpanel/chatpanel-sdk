

# SearchStatus


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**engines** | [**List&lt;SearchStatusEnginesInner&gt;**](SearchStatusEnginesInner.md) |  |  |
|**order** | **List&lt;String&gt;** | The person&#39;s pins, first to last. |  |
|**spread** | **Boolean** |  |  [optional] |
|**fanout** | [**FanoutEnum**](#FanoutEnum) |  |  |
|**resting** | [**List&lt;SearchTrailResting&gt;**](SearchTrailResting.md) |  |  [optional] |
|**searxng** | **String** | &#x60;off&#x60; · &#x60;unknown&#x60; · &#x60;ready&#x60; · &#x60;down&#x60;. |  [optional] |
|**browser** | [**SearchStatusBrowser**](SearchStatusBrowser.md) |  |  [optional] |



## Enum: FanoutEnum

| Name | Value |
|---- | -----|
| AUTO | &quot;auto&quot; |
| ALWAYS | &quot;always&quot; |
| NEVER | &quot;never&quot; |



