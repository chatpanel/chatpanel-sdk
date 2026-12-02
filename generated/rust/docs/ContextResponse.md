# ContextResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**query** | Option<**String**> |  | [optional]
**chunks** | [**Vec<models::ContextChunk>**](ContextChunk.md) |  | 
**tokens** | **i32** |  | 
**dropped** | Option<**Vec<String>**> | Ranked passages that did not fit max_tokens. | [optional]
**providers** | [**std::collections::HashMap<String, models::ContextResponseProvidersValue>**](ContextResponseProvidersValue.md) |  | 
**reranked** | Option<**bool**> |  | [optional]
**ms** | Option<**f64**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


