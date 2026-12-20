# ChatPanel.Sdk.Model.KbEmbedResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Embedded** | **int** |  | 
**Vectors** | **int** |  | 
**State** | **string** | &#x60;ready&#x60;, &#x60;idle&#x60;, &#x60;loading&#x60;, &#x60;downloading&#x60;, &#x60;down&#x60;, &#x60;off&#x60;. | 
**Left** | **int** | Passages still without a vector: a call works for about two minutes, the rest goes on in the background; ask again to wait for more (gateway 0.204.1+). | [optional] 
**Model** | **string** |  | [optional] 
**Dims** | **int** |  | [optional] 
**Progress** | **Dictionary&lt;string, Object&gt;** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

