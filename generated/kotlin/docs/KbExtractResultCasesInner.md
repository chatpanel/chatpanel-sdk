
# KbExtractResultCasesInner

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **case** | **kotlin.String** |  |  |
| **state** | [**inline**](#State) |  |  |
| **passages** | **kotlin.collections.List&lt;kotlin.String&gt;** | With no &#x60;model&#x60;: the passages that name this case and answer the field. Empty with &#x60;general&#x60;: only rules for all cases were found. |  [optional] |


<a id="State"></a>
## Enum: state
| Name | Value |
| ---- | ----- |
| state | found, general, rule, not_stated, not_reached, error, evidence, weak, no_evidence |



