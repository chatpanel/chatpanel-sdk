
# SearchStatusEnginesInner

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** | &#x60;searxng&#x60;, a results page (&#x60;bing&#x60;, &#x60;duckduckgo&#x60;…) or &#x60;api:&lt;id&gt;&#x60;. |  |
| **name** | **kotlin.String** |  |  |
| **kind** | **kotlin.String** |  |  |
| **enabled** | **kotlin.Boolean** |  |  |
| **pinned** | **kotlin.Boolean** | The person put it here; otherwise its place is Auto (its score). |  |
| **score** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **success** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **searches** | **kotlin.Int** |  |  [optional] |
| **ms** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **lastFailure** | **kotlin.String** |  |  [optional] |
| **lastFailureAt** | **kotlin.Long** |  |  [optional] |
| **windows** | [**kotlin.collections.Map&lt;kotlin.String, SearchStatusEnginesInnerWindowsValue&gt;**](SearchStatusEnginesInnerWindowsValue.md) |  |  [optional] |
| **allowance** | [**SearchStatusEnginesInnerAllowance**](SearchStatusEnginesInnerAllowance.md) |  |  [optional] |
| **restingUntil** | **kotlin.Long** |  |  [optional] |
| **reason** | **kotlin.String** |  |  [optional] |



