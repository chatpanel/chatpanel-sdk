
# KbCellCite

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **caption** | **kotlin.String** |  |  |
| **how** | [**inline**](#How) |  |  |
| **sure** | **kotlin.Boolean** |  |  |
| **row** | **kotlin.collections.List&lt;kotlin.String&gt;** | The headings of its row, from the outermost in. |  |
| **column** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  |
| **notes** | [**kotlin.collections.List&lt;KbTableNote&gt;**](KbTableNote.md) |  |  |
| **id** | **kotlin.String** |  |  [optional] |
| **why** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **page** | **kotlin.Int** |  |  [optional] |
| **box** | [**kotlin.collections.List&lt;java.math.BigDecimal&gt;**](java.math.BigDecimal.md) |  |  [optional] |
| **of** | [**kotlin.collections.List&lt;java.math.BigDecimal&gt;**](java.math.BigDecimal.md) |  |  [optional] |
| **part** | **kotlin.collections.List&lt;kotlin.Int&gt;** |  |  [optional] |
| **cell** | [**KbTableCell**](KbTableCell.md) |  |  [optional] |
| **&#x60;true&#x60;** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | When a note states the value: the cells that carry the note. |  [optional] |


<a id="How"></a>
## Enum: how
| Name | Value |
| ---- | ----- |
| how | ruled, markup, spacing |



