# KnowledgeSync200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**folder** | **String** | The folder as resolved (its real path). | 
**added** | **Vec<std::collections::HashMap<String, serde_json::Value>>** | Files read for the first time: { id, title, pages, chunks, path }. | 
**changed** | **Vec<std::collections::HashMap<String, serde_json::Value>>** | Files read again because their size or time moved: { id, title, pages, chunks, replaced, path }. | 
**removed** | **Vec<String>** | Files gone from the folder | 
**same** | **i32** | Files unchanged — not opened. | 
**skipped** | Option<**Vec<std::collections::HashMap<String, serde_json::Value>>**> | Files left out and why: { path, why }. | [optional]
**embedded** | Option<**i32**> |  | [optional]
**made** | Option<**bool**> | True when this sync made the base. | [optional]
**kb** | **std::collections::HashMap<String, serde_json::Value>** | The base's status after the sync. | 
**ms** | Option<**i32**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


