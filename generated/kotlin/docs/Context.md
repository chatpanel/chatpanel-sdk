
# Context

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **title** | **kotlin.String** |  |  |
| **color** | [**inline**](#Color) |  |  |
| **about** | **kotlin.String** |  |  |
| **keywords** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  |
| **updatedAt** | **kotlin.Long** |  |  |
| **counts** | [**ContextCounts**](ContextCounts.md) |  |  [optional] |
| **last** | **kotlin.Long** | The newest item&#39;s time (ms). |  [optional] |
| **instructions** | **kotlin.String** | How Chap answers inside it (v2, 0.156.0) — empty for a caller without read. |  [optional] |
| **refs** | [**kotlin.collections.List&lt;ContextRef&gt;**](ContextRef.md) | What it points at, by reference (v2). A ref the caller cannot open in its own system is &#x60;locked&#x60; (name only) or absent (hidden), as the context&#39;s creator chose. |  [optional] |
| **mcpServers** | **kotlin.collections.List&lt;kotlin.String&gt;** | The MCP servers a turn inside it may find; null &#x3D; every one (v2). |  [optional] |
| **skills** | **kotlin.collections.List&lt;kotlin.String&gt;** | The skills a turn inside it may find; null &#x3D; every one (v2). |  [optional] |
| **access** | [**ContextAccess**](ContextAccess.md) |  |  [optional] |


<a id="Color"></a>
## Enum: color
| Name | Value |
| ---- | ----- |
| color | blue, orange, green, purple, pink, teal, gray |



