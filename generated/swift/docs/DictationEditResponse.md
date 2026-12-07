# DictationEditResponse

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**decision** | [**DictationEditDecision**](DictationEditDecision.md) |  | 
**confidence** | **Double** | The model&#39;s probability for the kind; an instruction under 0.9 is already answered as text. | 
**heard** | **String** | When the answer is text: the likeliest command, if at least 5 % likely — a near-miss for the activity log (a line read as words at 0.899, change behind it). Absent otherwise. Since gateway 0.173.6. | [optional] 
**heardConfidence** | **Double** | How likely &#x60;heard&#x60; was. Since gateway 0.173.6. | [optional] 
**ms** | **Double** |  | [optional] 
**model** | **String** |  | [optional] 
**state** | **String** | The engine&#39;s state: ready, loading, downloading, error or off. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


