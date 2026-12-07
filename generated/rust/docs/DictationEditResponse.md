# DictationEditResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**decision** | [**models::DictationEditDecision**](DictationEditDecision.md) |  | 
**confidence** | **f64** | The model's probability for the kind; an instruction under 0.9 is already answered as text. | 
**ms** | Option<**f64**> |  | [optional]
**model** | Option<**String**> |  | [optional]
**state** | **String** | The engine's state: ready, loading, downloading, error or off. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


