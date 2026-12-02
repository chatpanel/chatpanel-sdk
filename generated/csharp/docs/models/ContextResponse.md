# ChatPanel.Sdk.Model.ContextResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Chunks** | [**List&lt;ContextChunk&gt;**](ContextChunk.md) |  | 
**Tokens** | **int** |  | 
**Providers** | [**Dictionary&lt;string, ContextResponseProvidersValue&gt;**](ContextResponseProvidersValue.md) |  | 
**Query** | **string** |  | [optional] 
**Dropped** | **List&lt;string&gt;** | Ranked passages that did not fit max_tokens. | [optional] 
**Reranked** | **bool** |  | [optional] 
**Ms** | **decimal** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

