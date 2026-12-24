
# KbTable

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **rows** | **kotlin.Int** |  |  |
| **cols** | **kotlin.Int** |  |  |
| **head** | **kotlin.Int** | How many of its first rows are headings. |  |
| **cells** | [**kotlin.collections.List&lt;KbTableCell&gt;**](KbTableCell.md) |  |  |
| **how** | **kotlin.String** | What its cells were known by: &#x60;ruled&#x60; drawn lines, &#x60;across&#x60; lines drawn only under its rows, &#x60;spaced&#x60; or &#x60;spacing&#x60; words lined up with white between them, &#x60;markup&#x60; the file&#39;s own, &#x60;seen&#x60; its layout from a model on this machine that was shown the page, every figure of it found in the page&#39;s own print. More may come. |  |
| **sure** | **kotlin.Boolean** | The reading was checked and held. |  |
| **id** | **kotlin.String** | &#x60;p2862.1&#x60;: its page, and its place there. |  [optional] |
| **page** | **kotlin.Int** |  |  [optional] |
| **caption** | **kotlin.String** |  |  [optional] |
| **notes** | [**kotlin.collections.List&lt;KbTableNote&gt;**](KbTableNote.md) |  |  [optional] |
| **why** | **kotlin.collections.List&lt;kotlin.String&gt;** | What did not hold, when it is not sure. |  [optional] |
| **box** | [**kotlin.collections.List&lt;java.math.BigDecimal&gt;**](java.math.BigDecimal.md) | Where it stands on the page: left, bottom, right, top, in the page&#39;s points (a PDF). |  [optional] |
| **of** | [**kotlin.collections.List&lt;java.math.BigDecimal&gt;**](java.math.BigDecimal.md) | The size of that page. |  [optional] |
| **part** | **kotlin.collections.List&lt;kotlin.Int&gt;** | &#x60;[2, 3]&#x60;: the second of three pages it goes over. |  [optional] |
| **first** | **kotlin.String** | The id of its first part. |  [optional] |



