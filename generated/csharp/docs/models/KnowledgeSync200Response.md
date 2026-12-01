# ChatPanel.Sdk.Model.KnowledgeSync200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Folder** | **string** | The folder as resolved (its real path). | 
**Added** | **List&lt;Dictionary&lt;string, Object&gt;&gt;** | Files read for the first time: { id, title, pages, chunks, path }. | 
**Changed** | **List&lt;Dictionary&lt;string, Object&gt;&gt;** | Files read again because their size or time moved: { id, title, pages, chunks, replaced, path }. | 
**Removed** | **List&lt;string&gt;** | Files gone from the folder | 
**Same** | **int** | Files unchanged — not opened. | 
**Kb** | **Dictionary&lt;string, Object&gt;** | The base&#39;s status after the sync. | 
**Skipped** | **List&lt;Dictionary&lt;string, Object&gt;&gt;** | Files left out and why: { path, why }. | [optional] 
**Embedded** | **int** |  | [optional] 
**Made** | **bool** | True when this sync made the base. | [optional] 
**Ms** | **int** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

