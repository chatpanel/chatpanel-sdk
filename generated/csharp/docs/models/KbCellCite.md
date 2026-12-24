# ChatPanel.Sdk.Model.KbCellCite
How a value was read out of a table: its row, its column, its notes and its place - said by code from the table's cells, never by the model.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Caption** | **string** |  | 
**How** | **string** | As on the table (KbTable). | 
**Sure** | **bool** |  | 
**Row** | **List&lt;string&gt;** | The headings of its row, from the outermost in. | 
**Column** | **List&lt;string&gt;** |  | 
**Notes** | [**List&lt;KbTableNote&gt;**](KbTableNote.md) |  | 
**Id** | **string** |  | [optional] 
**Why** | **List&lt;string&gt;** |  | [optional] 
**Page** | **int** |  | [optional] 
**Box** | **List&lt;decimal&gt;** |  | [optional] 
**Of** | **List&lt;decimal&gt;** |  | [optional] 
**Part** | **List&lt;int&gt;** |  | [optional] 
**Cell** | [**KbTableCell**](KbTableCell.md) |  | [optional] 
**True** | **List&lt;Dictionary&lt;string, Object&gt;&gt;** | When a note states the value: the cells that carry the note. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

