# DictationEditResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**decision** | [**\ChatPanelSdk\Model\DictationEditDecision**](DictationEditDecision.md) |  |
**confidence** | **float** | The model&#39;s probability for the kind; an instruction under 0.9 is already answered as text. |
**heard** | **string** | When the answer is text: the likeliest command, if at least 5 % likely — a near-miss for the activity log (a line read as words at 0.899, change behind it). Absent otherwise. Since gateway 0.173.6. | [optional]
**heard_confidence** | **float** | How likely &#x60;heard&#x60; was. Since gateway 0.173.6. | [optional]
**ms** | **float** |  | [optional]
**model** | **string** |  | [optional]
**state** | **string** | The engine&#39;s state: ready, loading, downloading, error or off. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
