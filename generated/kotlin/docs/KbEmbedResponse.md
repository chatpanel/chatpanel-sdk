
# KbEmbedResponse

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **embedded** | **kotlin.Int** |  |  |
| **vectors** | **kotlin.Int** |  |  |
| **state** | **kotlin.String** | &#x60;ready&#x60;, &#x60;idle&#x60;, &#x60;loading&#x60;, &#x60;downloading&#x60;, &#x60;down&#x60;, &#x60;off&#x60;. |  |
| **left** | **kotlin.Int** | Passages still without a vector: a call works for about two minutes, the rest goes on in the background; ask again to wait for more (gateway 0.204.1+). |  [optional] |
| **model** | **kotlin.String** |  |  [optional] |
| **dims** | **kotlin.Int** |  |  [optional] |
| **progress** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) |  |  [optional] |



