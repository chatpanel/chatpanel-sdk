# ChatPanel.Sdk.Model.KbResearchResponseSetOut
Asked for ALL of something (\"how many zones are there\", \"list all permit types\"): the one place in the documents that establishes it (events kb-setout.js). `n` and `marks` are its list counted by code, given only when the rows are certain — a name and its short mark each, under a heading. To find every form the documents write of each mark, pass `marks` as `count` to the search. The list is what the documents set out: forms that exist only on a map or in a register outside them are not in it. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Doc** | **string** |  | 
**Page** | **int** |  | 
**Section** | **string** |  | 
**Cite** | **string** |  | 
**Ids** | **List&lt;string&gt;** | Its passages, in the document&#39;s order. | 
**K** | **string** | The view key for links into the document, when this gateway signs them. | [optional] 
**N** | **int** | How many rows its list has. | [optional] 
**Marks** | **List&lt;string&gt;** | The short name each row gives. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

