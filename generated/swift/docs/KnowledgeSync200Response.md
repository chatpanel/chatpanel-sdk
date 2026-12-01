# KnowledgeSync200Response

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**folder** | **String** | The folder as resolved (its real path). | 
**added** | [[String: JSONValue?]] | Files read for the first time: { id, title, pages, chunks, path }. | 
**changed** | [[String: JSONValue]] | Files read again because their size or time moved: { id, title, pages, chunks, replaced, path }. | 
**removed** | **[String]** | Files gone from the folder | 
**same** | **Int** | Files unchanged — not opened. | 
**skipped** | [[String: JSONValue]] | Files left out and why: { path, why }. | [optional] 
**embedded** | **Int** |  | [optional] 
**made** | **Bool** | True when this sync made the base. | [optional] 
**kb** | **[String: JSONValue?]** | The base&#39;s status after the sync. | 
**ms** | **Int** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


