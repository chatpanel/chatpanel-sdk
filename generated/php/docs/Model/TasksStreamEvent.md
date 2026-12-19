# TasksStreamEvent

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **string** | &#x60;text&#x60; (gateway 0.191.0+) is what a running task&#39;s model is writing now — live, never stored; skip it if you only need moves. |
**at** | **int** | On &#x60;hello&#x60;. | [optional]
**id** | **string** | The task that changed | [optional]
**removed** | **bool** |  | [optional]
**text** | **string** | On &#x60;text&#x60;: the words so far in the model&#39;s current reply — its narration, or the answer it is writing. Each frame replaces the last. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
