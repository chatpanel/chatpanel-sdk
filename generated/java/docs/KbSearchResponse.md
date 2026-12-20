

# KbSearchResponse


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**results** | [**List&lt;KbPassage&gt;**](KbPassage.md) |  |  |
|**instructions** | [**KbInstructions**](KbInstructions.md) |  |  [optional] |
|**lanes** | [**KbSearchResponseLanes**](KbSearchResponseLanes.md) |  |  |
|**queries** | **List&lt;String&gt;** | The query shapes searched. |  |
|**ms** | **BigDecimal** |  |  |
|**unread** | [**List&lt;KbUnread&gt;**](KbUnread.md) | Pages this search could not see. Absent when there are none. |  [optional] |
|**count** | [**List&lt;KbWordCount&gt;**](KbWordCount.md) | One for each word of the request&#39;s &#x60;count&#x60;, in its order. |  [optional] |



