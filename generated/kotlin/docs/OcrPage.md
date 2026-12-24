
# OcrPage

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **page** | **kotlin.Int** |  |  |
| **text** | **kotlin.String** | Markdown, each table where it stood. |  |
| **tables** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | The page&#39;s tables as data: &#x60;rows&#x60; and &#x60;cols&#x60; (how many), &#x60;head&#x60; (how many rows are the heading) and &#x60;cells&#x60;, each &#x60;{ r, c, rs?, cs?, text }&#x60;. |  [optional] |
| **error** | **kotlin.String** | Why this page has no text. |  [optional] |



