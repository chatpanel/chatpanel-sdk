

# KbTable

A table as its cells, whatever it was read from: enough to draw it again. A merged cell is one cell with `rs` or `cs`. A raised mark is written in place, `80[^1]`, and its note is in `notes`.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | &#x60;p2862.1&#x60;: its page, and its place there. |  [optional] |
|**page** | **Integer** |  |  [optional] |
|**caption** | **String** |  |  [optional] |
|**rows** | **Integer** |  |  |
|**cols** | **Integer** |  |  |
|**head** | **Integer** | How many of its first rows are headings. |  |
|**cells** | [**List&lt;KbTableCell&gt;**](KbTableCell.md) |  |  |
|**notes** | [**List&lt;KbTableNote&gt;**](KbTableNote.md) |  |  [optional] |
|**how** | [**HowEnum**](#HowEnum) | What its cells were known by: drawn lines, the file&#39;s own markup, or only words lined up by spaces. |  |
|**sure** | **Boolean** | The reading was checked and held. |  |
|**why** | **List&lt;String&gt;** | What did not hold, when it is not sure. |  [optional] |
|**box** | **List&lt;BigDecimal&gt;** | Where it stands on the page: left, bottom, right, top, in the page&#39;s points (a PDF). |  [optional] |
|**of** | **List&lt;BigDecimal&gt;** | The size of that page. |  [optional] |
|**part** | **List&lt;Integer&gt;** | &#x60;[2, 3]&#x60;: the second of three pages it goes over. |  [optional] |
|**first** | **String** | The id of its first part. |  [optional] |



## Enum: HowEnum

| Name | Value |
|---- | -----|
| RULED | &quot;ruled&quot; |
| MARKUP | &quot;markup&quot; |
| SPACING | &quot;spacing&quot; |



