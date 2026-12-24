
# KbExtractFrameField

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **title** | **kotlin.String** |  |  |
| **state** | [**inline**](#State) | &#x60;rule&#x60;: no number is stated, and &#x60;rules&#x60; says how it is set (gateway 0.261.0+). |  |
| **propertyValues** | [**kotlin.collections.List&lt;KbExtractValue&gt;**](KbExtractValue.md) |  |  |
| **rejected** | [**kotlin.collections.List&lt;KbExtractValue&gt;**](KbExtractValue.md) |  |  |
| **passages** | [**kotlin.collections.List&lt;KbExtractCite&gt;**](KbExtractCite.md) |  |  |
| **trace** | [**KbExtractResultTrace**](KbExtractResultTrace.md) |  |  |
| **rules** | [**kotlin.collections.List&lt;KbExtractValue&gt;**](KbExtractValue.md) | For a number: what the documents state in words in its place, each quoted and cited; &#x60;value&#x60; is those words. |  [optional] |
| **error** | **kotlin.String** |  |  [optional] |
| **sameAs** | **kotlin.String** | Answered by this field&#39;s lookup. |  [optional] |
| **needs** | [**kotlin.collections.List&lt;KbNeed&gt;**](KbNeed.md) |  |  [optional] |
| **cases** | [**kotlin.collections.List&lt;KbExtractResultCasesInner&gt;**](KbExtractResultCasesInner.md) | With &#x60;cases&#x60; asked: each by its state. &#x60;general&#x60;: no value of its own, and one that is limited to no case. |  [optional] |
| **more** | **kotlin.Boolean** | Its passages or its time ran out while they were still giving values: there may be more than these. |  [optional] |


<a id="State"></a>
## Enum: state
| Name | Value |
| ---- | ----- |
| state | found, conflict, rule, not_stated, no_evidence, not_reached, error, evidence, weak |



