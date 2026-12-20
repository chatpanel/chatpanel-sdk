# KbChangesDocumentsInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**doc** | **String** |  | 
**title** | **String** |  | 
**work** | Option<**String**> |  | [optional]
**is** | **Is** |  (enum: new, version) | 
**before** | Option<**String**> | The version it is compared with. | [optional]
**holds** | **bool** |  | 
**same** | **i32** | Statements in both. | 
**changed** | [**Vec<models::KbStatement>**](KbStatement.md) |  | 
**added** | [**Vec<models::KbStatement>**](KbStatement.md) |  | 
**removed** | [**Vec<models::KbStatement>**](KbStatement.md) |  | 
**more** | Option<**std::collections::HashMap<String, i32>**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


