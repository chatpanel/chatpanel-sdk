
# KbScoreRowsInner

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **result** | [**inline**](#Result) |  |  |
| **missing** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | &#x60;{ value, lost, why?, rank? }&#x60; for each value not given. |  [optional] |
| **wrong** | [**kotlin.collections.List&lt;kotlin.Any&gt;**](kotlin.Any.md) | Values given that are not among the known ones. |  [optional] |


<a id="Result"></a>
## Enum: result
| Name | Value |
| ---- | ----- |
| result | right, partial, wrong, missed, invented, error, not_run |



