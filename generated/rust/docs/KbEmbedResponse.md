# KbEmbedResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**embedded** | **i32** |  | 
**left** | Option<**i32**> | Passages still without a vector: a call works for about two minutes, the rest goes on in the background; ask again to wait for more (gateway 0.204.1+). | [optional]
**vectors** | **i32** |  | 
**model** | Option<**String**> |  | [optional]
**dims** | Option<**i32**> |  | [optional]
**state** | **String** | `ready`, `idle`, `loading`, `downloading`, `down`, `off`. | 
**progress** | Option<**std::collections::HashMap<String, serde_json::Value>**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


