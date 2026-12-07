
# DictationEditResponse

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **decision** | [**DictationEditDecision**](DictationEditDecision.md) |  |  |
| **confidence** | [**java.math.BigDecimal**](java.math.BigDecimal.md) | The model&#39;s probability for the kind; an instruction under 0.9 is already answered as text. |  |
| **state** | **kotlin.String** | The engine&#39;s state: ready, loading, downloading, error or off. |  |
| **heard** | **kotlin.String** | The command the model leaned to when it held it under the floor and answered text (for example change at 0.825) — a near-miss for the activity log. Absent otherwise. Since gateway 0.173.6. |  [optional] |
| **ms** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **model** | **kotlin.String** |  |  [optional] |



