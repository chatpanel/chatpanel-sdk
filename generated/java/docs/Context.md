

# Context


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**title** | **String** |  |  |
|**color** | [**ColorEnum**](#ColorEnum) |  |  |
|**about** | **String** |  |  |
|**keywords** | **List&lt;String&gt;** |  |  |
|**counts** | [**ContextCounts**](ContextCounts.md) |  |  [optional] |
|**last** | **Long** | The newest item&#39;s time (ms). |  [optional] |
|**updatedAt** | **Long** |  |  |
|**instructions** | **String** | How Chap answers inside it (v2, 0.156.0) — empty for a caller without read. |  [optional] |
|**refs** | [**List&lt;ContextRef&gt;**](ContextRef.md) | What it points at, by reference (v2). A ref the caller cannot open in its own system is &#x60;locked&#x60; (name only) or absent (hidden), as the context&#39;s creator chose. |  [optional] |
|**mcpServers** | **List&lt;String&gt;** | The MCP servers a turn inside it may find; null &#x3D; every one (v2). |  [optional] |
|**skills** | **List&lt;String&gt;** | The skills a turn inside it may find; null &#x3D; every one (v2). |  [optional] |
|**access** | [**ContextAccess**](ContextAccess.md) |  |  [optional] |



## Enum: ColorEnum

| Name | Value |
|---- | -----|
| BLUE | &quot;blue&quot; |
| ORANGE | &quot;orange&quot; |
| GREEN | &quot;green&quot; |
| PURPLE | &quot;purple&quot; |
| PINK | &quot;pink&quot; |
| TEAL | &quot;teal&quot; |
| GRAY | &quot;gray&quot; |



