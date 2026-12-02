
# ContextResponse

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **chunks** | [**kotlin.collections.List&lt;ContextChunk&gt;**](ContextChunk.md) |  |  |
| **tokens** | **kotlin.Int** |  |  |
| **providers** | [**kotlin.collections.Map&lt;kotlin.String, ContextResponseProvidersValue&gt;**](ContextResponseProvidersValue.md) |  |  |
| **query** | **kotlin.String** |  |  [optional] |
| **dropped** | **kotlin.collections.List&lt;kotlin.String&gt;** | Ranked passages that did not fit max_tokens. |  [optional] |
| **reranked** | **kotlin.Boolean** |  |  [optional] |
| **ms** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |



