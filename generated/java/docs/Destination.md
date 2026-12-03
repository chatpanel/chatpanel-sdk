

# Destination

Where the gateway can send a turn — an API provider or a local CLI agent. The key is never returned.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | Its name (\&quot;Example AI\&quot;, \&quot;claude\&quot;). |  |
|**type** | [**TypeEnum**](#TypeEnum) |  |  |
|**models** | **List&lt;String&gt;** |  |  |
|**baseUrl** | **String** | api: the provider&#39;s base URL. |  [optional] |
|**protocol** | [**ProtocolEnum**](#ProtocolEnum) | api: the API shape it speaks. |  [optional] |
|**hasKey** | **Boolean** | api: a key is saved. |  [optional] |
|**agent** | **String** | agent: the bridge agent that runs it. |  [optional] |
|**service** | **String** | Set when an engine the Runtime started serves it. |  [optional] |
|**fromEndpoint** | **Boolean** | Made from a panel endpoint; deleting that endpoint removes it. |  [optional] |
|**endpointId** | **String** |  |  [optional] |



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



