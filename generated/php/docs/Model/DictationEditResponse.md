# DictationEditResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**decision** | [**\ChatPanelSdk\Model\DictationEditDecision**](DictationEditDecision.md) |  |
**confidence** | **float** | The model&#39;s probability for the kind; an instruction under 0.9 is already answered as text. |
**heard** | **string** | The command the model leaned to when it held it under the floor and answered text (for example change at 0.825) — a near-miss for the activity log. Absent otherwise. Since gateway 0.173.6. | [optional]
**ms** | **float** |  | [optional]
**model** | **string** |  | [optional]
**state** | **string** | The engine&#39;s state: ready, loading, downloading, error or off. |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
