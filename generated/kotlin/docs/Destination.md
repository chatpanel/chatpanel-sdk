
# Destination

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** | Its name (\&quot;Example AI\&quot;, \&quot;claude\&quot;). |  |
| **type** | [**inline**](#Type) |  |  |
| **models** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  |
| **baseUrl** | **kotlin.String** | api: the provider&#39;s base URL. |  [optional] |
| **protocol** | [**inline**](#Protocol) | api: the API shape it speaks. |  [optional] |
| **hasKey** | **kotlin.Boolean** | api: a key is saved. |  [optional] |
| **agent** | **kotlin.String** | agent: the bridge agent that runs it. |  [optional] |
| **service** | **kotlin.String** | Set when an engine the Runtime started serves it. |  [optional] |
| **fromEndpoint** | **kotlin.Boolean** | Made from a panel endpoint; deleting that endpoint removes it. |  [optional] |
| **endpointId** | **kotlin.String** |  |  [optional] |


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



