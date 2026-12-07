# ChatPanel.Sdk.Model.DictationEditResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Decision** | [**DictationEditDecision**](DictationEditDecision.md) |  | 
**Confidence** | **decimal** | The model&#39;s probability for the kind; an instruction under 0.9 is already answered as text. | 
**State** | **string** | The engine&#39;s state: ready, loading, downloading, error or off. | 
**Heard** | **string** | When the answer is text: the likeliest command, if at least 5 % likely — a near-miss for the activity log (a line read as words at 0.899, change behind it). Absent otherwise. Since gateway 0.173.6. | [optional] 
**HeardConfidence** | **decimal** | How likely &#x60;heard&#x60; was. Since gateway 0.173.6. | [optional] 
**Ms** | **decimal** |  | [optional] 
**Model** | **string** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

