
# DictationEditResponse

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **decision** | [**DictationEditDecision**](DictationEditDecision.md) |  |  |
| **confidence** | [**java.math.BigDecimal**](java.math.BigDecimal.md) | The model&#39;s probability for the kind; an instruction under 0.9 is already answered as text. |  |
| **state** | **kotlin.String** | The engine&#39;s state: ready, loading, downloading, error or off. |  |
| **heard** | **kotlin.String** | When the answer is text: the likeliest command, if at least 5 % likely — a near-miss for the activity log (a line read as words at 0.899, change behind it). Absent otherwise. Since gateway 0.173.6. |  [optional] |
| **heardConfidence** | [**java.math.BigDecimal**](java.math.BigDecimal.md) | How likely &#x60;heard&#x60; was. Since gateway 0.173.6. |  [optional] |
| **ms** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **model** | **kotlin.String** |  |  [optional] |



