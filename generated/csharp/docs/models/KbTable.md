# ChatPanel.Sdk.Model.KbTable
A table as its cells, whatever it was read from: enough to draw it again. A merged cell is one cell with `rs` or `cs`. A raised mark is written in place, `80[^1]`, and its note is in `notes`.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Rows** | **int** |  | 
**Cols** | **int** |  | 
**Head** | **int** | How many of its first rows are headings. | 
**Cells** | [**List&lt;KbTableCell&gt;**](KbTableCell.md) |  | 
**How** | **string** | What its cells were known by: drawn lines, the file&#39;s own markup, or only words lined up by spaces. | 
**Sure** | **bool** | The reading was checked and held. | 
**Id** | **string** | &#x60;p2862.1&#x60;: its page, and its place there. | [optional] 
**Page** | **int** |  | [optional] 
**Caption** | **string** |  | [optional] 
**Notes** | [**List&lt;KbTableNote&gt;**](KbTableNote.md) |  | [optional] 
**Why** | **List&lt;string&gt;** | What did not hold, when it is not sure. | [optional] 
**Box** | **List&lt;decimal&gt;** | Where it stands on the page: left, bottom, right, top, in the page&#39;s points (a PDF). | [optional] 
**Of** | **List&lt;decimal&gt;** | The size of that page. | [optional] 
**Part** | **List&lt;int&gt;** | &#x60;[2, 3]&#x60;: the second of three pages it goes over. | [optional] 
**First** | **string** | The id of its first part. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

