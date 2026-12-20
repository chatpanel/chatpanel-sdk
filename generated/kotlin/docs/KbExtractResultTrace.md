
# KbExtractResultTrace

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **queries** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **read** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **rounds** | **kotlin.Int** |  |  [optional] |
| **seeks** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | Each time it was looked for elsewhere: &#x60;{ searches, around, fresh }&#x60; — leads asked for, and passages not read before that they brought. |  [optional] |
| **follows** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | Each place it was sent to: &#x60;{ ref, from, state, passages }&#x60; - &#x60;opened&#x60;, &#x60;read&#x60; already, &#x60;empty&#x60;, &#x60;missing&#x60;. |  [optional] |
| **calls** | **kotlin.Int** |  |  [optional] |
| **searchMs** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **modelMs** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **lost** | **kotlin.String** |  |  [optional] |



