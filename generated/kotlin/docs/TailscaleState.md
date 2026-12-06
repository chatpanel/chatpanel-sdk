
# TailscaleState

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **state** | [**inline**](#State) |  |  |
| **address** | **kotlin.String** | This computer&#39;s https://…ts.net origin. |  [optional] |
| **tailnet** | **kotlin.String** | The tailnet&#39;s DNS name (never its owner&#39;s email). |  [optional] |
| **serving** | **kotlin.Boolean** |  |  [optional] |
| **servingOther** | **kotlin.String** | Another target already on the Link path — setting up replaces it. |  [optional] |
| **why** | **kotlin.String** | What the person does about a state that is not ready. |  [optional] |
| **row** | [**TailscaleStateRow**](TailscaleStateRow.md) |  |  [optional] |


<a id="State"></a>
## Enum: state
| Name | Value |
| ---- | ----- |
| state | missing, stopped, no-https, ready, serving |



