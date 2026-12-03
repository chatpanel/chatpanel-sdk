

# DestinationInput


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | Letters, numbers, spaces and . _ : @ + ( ) - ; no slashes. |  |
|**type** | [**TypeEnum**](#TypeEnum) |  |  [optional] |
|**models** | [**DestinationInputModels**](DestinationInputModels.md) |  |  [optional] |
|**baseUrl** | **String** | api: required, http(s). |  [optional] |
|**protocol** | [**ProtocolEnum**](#ProtocolEnum) |  |  [optional] |
|**apiKey** | **String** | api: write-only. Leave out to keep the saved one (same address only). |  [optional] |
|**agent** | **String** |  |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| API | &quot;api&quot; |
| AGENT | &quot;agent&quot; |



## Enum: ProtocolEnum

| Name | Value |
|---- | -----|
| OPENAI | &quot;openai&quot; |
| ANTHROPIC | &quot;anthropic&quot; |



