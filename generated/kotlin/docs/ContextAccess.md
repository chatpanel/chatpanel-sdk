
# ContextAccess

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **agents** | **kotlin.collections.List&lt;kotlin.String&gt;** | Agents that may find and use it, by name; null &#x3D; none. |  [optional] |
| **people** | [**inline**](#kotlin.collections.Map&lt;kotlin.String, &#x60;Inner&#x60;&gt;) | A person&#39;s id or &#x60;group:&lt;id&gt;&#x60; → role. |  [optional] |
| **noAccess** | [**inline**](#NoAccess) | What a viewer sees of a ref they cannot open in its own system. |  [optional] |


<a id="kotlin.collections.Map<kotlin.String, `Inner`>"></a>
## Enum: people
| Name | Value |
| ---- | ----- |
| people | viewer, editor, manager |


<a id="NoAccess"></a>
## Enum: noAccess
| Name | Value |
| ---- | ----- |
| noAccess | locked, hidden |



