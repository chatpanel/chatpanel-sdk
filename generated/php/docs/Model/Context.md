# Context

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**title** | **string** |  |
**color** | **string** |  |
**about** | **string** |  |
**keywords** | **string[]** |  |
**counts** | [**\ChatPanelSdk\Model\ContextCounts**](ContextCounts.md) |  | [optional]
**last** | **int** | The newest item&#39;s time (ms). | [optional]
**updated_at** | **int** |  |
**instructions** | **string** | How Chap answers inside it (v2, 0.156.0) — empty for a caller without read. | [optional]
**refs** | [**\ChatPanelSdk\Model\ContextRef[]**](ContextRef.md) | What it points at, by reference (v2). A ref the caller cannot open in its own system is &#x60;locked&#x60; (name only) or absent (hidden), as the context&#39;s creator chose. | [optional]
**mcp_servers** | **string[]** | The MCP servers a turn inside it may find; null &#x3D; every one (v2). | [optional]
**skills** | **string[]** | The skills a turn inside it may find; null &#x3D; every one (v2). | [optional]
**access** | [**\ChatPanelSdk\Model\ContextAccess**](ContextAccess.md) |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
