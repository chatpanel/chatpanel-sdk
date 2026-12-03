
# DestinationInput

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** | Letters, numbers, spaces and . _ : @ + ( ) - ; no slashes. |  |
| **type** | [**inline**](#Type) |  |  [optional] |
| **models** | [**DestinationInputModels**](DestinationInputModels.md) |  |  [optional] |
| **baseUrl** | **kotlin.String** | api: required, http(s). |  [optional] |
| **protocol** | [**inline**](#Protocol) |  |  [optional] |
| **apiKey** | **kotlin.String** | api: write-only. Leave out to keep the saved one (same address only). |  [optional] |
| **agent** | **kotlin.String** |  |  [optional] |


<a id="Type"></a>
## Enum: type
| Name | Value |
| ---- | ----- |
| type | api, agent |


<a id="Protocol"></a>
## Enum: protocol
| Name | Value |
| ---- | ----- |
| protocol | openai, anthropic |



