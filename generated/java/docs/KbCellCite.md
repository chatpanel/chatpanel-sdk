

# KbCellCite

How a value was read out of a table: its row, its column, its notes and its place - said by code from the table's cells, never by the model.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  [optional] |
|**caption** | **String** |  |  |
|**how** | [**HowEnum**](#HowEnum) |  |  |
|**sure** | **Boolean** |  |  |
|**why** | **List&lt;String&gt;** |  |  [optional] |
|**page** | **Integer** |  |  [optional] |
|**box** | **List&lt;BigDecimal&gt;** |  |  [optional] |
|**of** | **List&lt;BigDecimal&gt;** |  |  [optional] |
|**part** | **List&lt;Integer&gt;** |  |  [optional] |
|**cell** | [**KbTableCell**](KbTableCell.md) |  |  [optional] |
|**row** | **List&lt;String&gt;** | The headings of its row, from the outermost in. |  |
|**column** | **List&lt;String&gt;** |  |  |
|**notes** | [**List&lt;KbTableNote&gt;**](KbTableNote.md) |  |  |
|**true** | **List&lt;Map&lt;String, Object&gt;&gt;** | When a note states the value: the cells that carry the note. |  [optional] |



## Enum: HowEnum

| Name | Value |
|---- | -----|
| RULED | &quot;ruled&quot; |
| MARKUP | &quot;markup&quot; |
| SPACING | &quot;spacing&quot; |



