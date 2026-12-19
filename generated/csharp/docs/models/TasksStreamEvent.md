# ChatPanel.Sdk.Model.TasksStreamEvent

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Type** | **string** | &#x60;text&#x60; (gateway 0.191.0+) is what a running task&#39;s model is writing now — live, never stored; skip it if you only need moves. | 
**At** | **long** | On &#x60;hello&#x60;. | [optional] 
**Id** | **string** | The task that changed | [optional] 
**Removed** | **bool** |  | [optional] 
**Text** | **string** | On &#x60;text&#x60;: the words so far in the model&#39;s current reply — its narration, or the answer it is writing. Each frame replaces the last. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

