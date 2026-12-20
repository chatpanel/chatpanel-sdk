
# KbTable

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **rows** | **kotlin.Int** |  |  |
| **cols** | **kotlin.Int** |  |  |
| **head** | **kotlin.Int** | How many of its first rows are headings. |  |
| **cells** | [**kotlin.collections.List&lt;KbTableCell&gt;**](KbTableCell.md) |  |  |
| **how** | [**inline**](#How) | What its cells were known by: drawn lines, the file&#39;s own markup, or only words lined up by spaces. |  |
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


<a id="How"></a>
## Enum: how
| Name | Value |
| ---- | ----- |
| how | ruled, markup, spacing |



