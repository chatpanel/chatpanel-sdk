
# DictationEditResponse

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **decision** | [**DictationEditDecision**](DictationEditDecision.md) |  |  |
| **confidence** | [**java.math.BigDecimal**](java.math.BigDecimal.md) | The model&#39;s probability for the kind; an instruction under 0.9 is already answered as text. |  |
| **state** | **kotlin.String** | The engine&#39;s state: ready, loading, downloading, error or off. |  |
| **ms** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **model** | **kotlin.String** |  |  [optional] |



