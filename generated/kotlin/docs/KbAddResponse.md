
# KbAddResponse

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **added** | [**kotlin.collections.List&lt;KbAddResponseAddedInner&gt;**](KbAddResponseAddedInner.md) |  |  |
| **skipped** | [**kotlin.collections.List&lt;KbAddResponseSkippedInner&gt;**](KbAddResponseSkippedInner.md) |  |  |
| **kb** | [**KbStatus**](KbStatus.md) |  |  |
| **unchanged** | [**kotlin.collections.List&lt;KbAddResponseUnchangedInner&gt;**](KbAddResponseUnchangedInner.md) | With &#x60;files&#x60;: those whose document is already here as it is (gateway 0.203.0+). &#x60;back&#x60;: an earlier version published again. |  [optional] |
| **embedded** | **kotlin.Int** | Passages given a vector in this call. |  [optional] |
| **ms** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |



