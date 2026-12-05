

# ContextRef


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**key** | **String** | &#x60;&lt;type&gt;:&lt;id&gt;&#x60;. |  |
|**type** | [**TypeEnum**](#TypeEnum) |  |  |
|**id** | **String** |  |  [optional] |
|**name** | **String** |  |  [optional] |
|**provider** | **String** |  |  [optional] |
|**noAccess** | [**NoAccessEnum**](#NoAccessEnum) | Overrides the context&#39;s choice for this ref. |  [optional] |
|**locked** | **Boolean** | The caller cannot open it in its own system; only its name is shown. |  [optional] |
|**at** | **Long** |  |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| KB | &quot;kb&quot; |
| FOLDER | &quot;folder&quot; |
| GW | &quot;gw&quot; |
| BEDROCK | &quot;bedrock&quot; |
| COPILOT_SPACE | &quot;copilot-space&quot; |
| VECTOR_STORE | &quot;vector-store&quot; |
| FILE_SEARCH_STORE | &quot;file-search-store&quot; |
| NOTEBOOK | &quot;notebook&quot; |
| MCP_RESOURCE | &quot;mcp-resource&quot; |



## Enum: NoAccessEnum

| Name | Value |
|---- | -----|
| LOCKED | &quot;locked&quot; |
| HIDDEN | &quot;hidden&quot; |



