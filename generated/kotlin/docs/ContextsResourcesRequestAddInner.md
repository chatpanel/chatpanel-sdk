
# ContextsResourcesRequestAddInner

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **key** | **kotlin.String** | &#x60;&lt;type&gt;:&lt;id&gt;&#x60;. |  |
| **type** | [**inline**](#Type) |  |  |
| **id** | **kotlin.String** |  |  [optional] |
| **name** | **kotlin.String** |  |  [optional] |
| **provider** | **kotlin.String** |  |  [optional] |
| **noAccess** | [**inline**](#NoAccess) | Overrides the context&#39;s choice for this ref. |  [optional] |
| **locked** | **kotlin.Boolean** | The caller cannot open it in its own system; only its name is shown. |  [optional] |
| **at** | **kotlin.Long** |  |  [optional] |


<a id="Type"></a>
## Enum: type
| Name | Value |
| ---- | ----- |
| type | kb, folder, gw, bedrock, copilot-space, vector-store, file-search-store, notebook, mcp-resource |


<a id="NoAccess"></a>
## Enum: noAccess
| Name | Value |
| ---- | ----- |
| noAccess | locked, hidden |



