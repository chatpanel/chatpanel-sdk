# DictationEditResponse

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**decision** | [**DictationEditDecision**](DictationEditDecision.md) |  | 
**confidence** | **Double** | The model&#39;s probability for the kind; an instruction under 0.9 is already answered as text. | 
**heard** | **String** | The command the model leaned to when it held it under the floor and answered text (for example change at 0.825) — a near-miss for the activity log. Absent otherwise. Since gateway 0.173.6. | [optional] 
**ms** | **Double** |  | [optional] 
**model** | **String** |  | [optional] 
**state** | **String** | The engine&#39;s state: ready, loading, downloading, error or off. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


