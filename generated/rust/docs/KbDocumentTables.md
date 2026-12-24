# KbDocumentTables

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**read** | **i32** |  | 
**doubted** | **i32** |  | 
**how** | **std::collections::HashMap<String, i32>** | How many were known by each means (`how` of a KbTable). | 
**see** | Option<**Vec<std::collections::HashMap<String, serde_json::Value>>**> | The first doubted ones: `{ page, caption, why }`. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


