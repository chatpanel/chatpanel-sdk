
# KbSearchResponse

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **results** | [**kotlin.collections.List&lt;KbPassage&gt;**](KbPassage.md) |  |  |
| **lanes** | [**KbSearchResponseLanes**](KbSearchResponseLanes.md) |  |  |
| **queries** | **kotlin.collections.List&lt;kotlin.String&gt;** | The query shapes searched. |  |
| **ms** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  |
| **instructions** | [**KbInstructions**](KbInstructions.md) |  |  [optional] |
| **unread** | [**kotlin.collections.List&lt;KbUnread&gt;**](KbUnread.md) | Pages this search could not see. Absent when there are none. |  [optional] |
| **count** | [**kotlin.collections.List&lt;KbWordCount&gt;**](KbWordCount.md) | One for each word of the request&#39;s &#x60;count&#x60;, in its order. |  [optional] |



