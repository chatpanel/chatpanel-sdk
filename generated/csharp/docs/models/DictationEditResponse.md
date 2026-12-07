# ChatPanel.Sdk.Model.DictationEditResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Decision** | [**DictationEditDecision**](DictationEditDecision.md) |  | 
**Confidence** | **decimal** | The model&#39;s probability for the kind; an instruction under 0.9 is already answered as text. | 
**State** | **string** | The engine&#39;s state: ready, loading, downloading, error or off. | 
**Heard** | **string** | The command the model leaned to when it held it under the floor and answered text (for example change at 0.825) — a near-miss for the activity log. Absent otherwise. Since gateway 0.173.6. | [optional] 
**Ms** | **decimal** |  | [optional] 
**Model** | **string** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

