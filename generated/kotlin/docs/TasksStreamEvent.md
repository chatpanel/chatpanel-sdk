
# TasksStreamEvent

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **type** | [**inline**](#Type) | &#x60;text&#x60; (gateway 0.191.0+) is what a running task&#39;s model is writing now — live, never stored; skip it if you only need moves. |  |
| **at** | **kotlin.Long** | On &#x60;hello&#x60;. |  [optional] |
| **id** | **kotlin.String** | The task that changed |  [optional] |
| **removed** | **kotlin.Boolean** |  |  [optional] |
| **text** | **kotlin.String** | On &#x60;text&#x60;: the words so far in the model&#39;s current reply — its narration, or the answer it is writing. Each frame replaces the last. |  [optional] |


<a id="Type"></a>
## Enum: type
| Name | Value |
| ---- | ----- |
| type | hello, task, text |



