# DictationEditResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**decision** | [**models::DictationEditDecision**](DictationEditDecision.md) |  | 
**confidence** | **f64** | The model's probability for the kind; an instruction under 0.9 is already answered as text. | 
**heard** | Option<**String**> | The command the model leaned to when it held it under the floor and answered text (for example change at 0.825) — a near-miss for the activity log. Absent otherwise. Since gateway 0.173.6. | [optional]
**ms** | Option<**f64**> |  | [optional]
**model** | Option<**String**> |  | [optional]
**state** | **String** | The engine's state: ready, loading, downloading, error or off. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


