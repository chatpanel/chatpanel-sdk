# KbEmbedResponse

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**embedded** | **Int** |  | 
**_left** | **Int** | Passages still without a vector: a call works for about two minutes, the rest goes on in the background; ask again to wait for more (gateway 0.204.1+). | [optional] 
**vectors** | **Int** |  | 
**model** | **String** |  | [optional] 
**dims** | **Int** |  | [optional] 
**state** | **String** | &#x60;ready&#x60;, &#x60;idle&#x60;, &#x60;loading&#x60;, &#x60;downloading&#x60;, &#x60;down&#x60;, &#x60;off&#x60;. | 
**progress** | **[String: JSONValue]** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


