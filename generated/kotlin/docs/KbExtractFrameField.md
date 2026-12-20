
# KbExtractFrameField

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **title** | **kotlin.String** |  |  |
| **state** | [**inline**](#State) |  |  |
| **propertyValues** | [**kotlin.collections.List&lt;KbExtractValue&gt;**](KbExtractValue.md) |  |  |
| **rejected** | [**kotlin.collections.List&lt;KbExtractValue&gt;**](KbExtractValue.md) |  |  |
| **passages** | [**kotlin.collections.List&lt;KbExtractCite&gt;**](KbExtractCite.md) |  |  |
| **trace** | [**KbExtractResultTrace**](KbExtractResultTrace.md) |  |  |
| **error** | **kotlin.String** |  |  [optional] |
| **sameAs** | **kotlin.String** | Answered by this field&#39;s lookup. |  [optional] |
| **needs** | [**kotlin.collections.List&lt;KbNeed&gt;**](KbNeed.md) |  |  [optional] |
| **cases** | [**kotlin.collections.List&lt;KbExtractResultCasesInner&gt;**](KbExtractResultCasesInner.md) | With &#x60;cases&#x60; asked: each by its state. &#x60;general&#x60;: no value of its own, and one that is limited to no case. |  [optional] |
| **more** | **kotlin.Boolean** | Its passages or its time ran out while they were still giving values: there may be more than these. |  [optional] |


<a id="State"></a>
## Enum: state
| Name | Value |
| ---- | ----- |
| state | found, conflict, not_stated, no_evidence, not_reached, error, evidence, weak |



