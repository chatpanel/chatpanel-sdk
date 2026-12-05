

# ContextAccess

Who may reach the context — shown to its owner and managers only (v2, 0.156.0).

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**agents** | **List&lt;String&gt;** | Agents that may find and use it, by name; null &#x3D; none. |  [optional] |
|**people** | [**Map&lt;String, InnerEnum&gt;**](#Map&lt;String, InnerEnum&gt;) | A person&#39;s id or &#x60;group:&lt;id&gt;&#x60; → role. |  [optional] |
|**noAccess** | [**NoAccessEnum**](#NoAccessEnum) | What a viewer sees of a ref they cannot open in its own system. |  [optional] |



## Enum: Map&lt;String, InnerEnum&gt;

| Name | Value |
|---- | -----|
| VIEWER | &quot;viewer&quot; |
| EDITOR | &quot;editor&quot; |
| MANAGER | &quot;manager&quot; |



## Enum: NoAccessEnum

| Name | Value |
|---- | -----|
| LOCKED | &quot;locked&quot; |
| HIDDEN | &quot;hidden&quot; |



