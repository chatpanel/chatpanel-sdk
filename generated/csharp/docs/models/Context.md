# ChatPanel.Sdk.Model.Context

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Title** | **string** |  | 
**Color** | **string** |  | 
**About** | **string** |  | 
**Keywords** | **List&lt;string&gt;** |  | 
**UpdatedAt** | **long** |  | 
**Counts** | [**ContextCounts**](ContextCounts.md) |  | [optional] 
**Last** | **long** | The newest item&#39;s time (ms). | [optional] 
**Instructions** | **string** | How Chap answers inside it (v2, 0.156.0) — empty for a caller without read. | [optional] 
**Refs** | [**List&lt;ContextRef&gt;**](ContextRef.md) | What it points at, by reference (v2). A ref the caller cannot open in its own system is &#x60;locked&#x60; (name only) or absent (hidden), as the context&#39;s creator chose. | [optional] 
**McpServers** | **List&lt;string&gt;** | The MCP servers a turn inside it may find; null &#x3D; every one (v2). | [optional] 
**Skills** | **List&lt;string&gt;** | The skills a turn inside it may find; null &#x3D; every one (v2). | [optional] 
**Access** | [**ContextAccess**](ContextAccess.md) |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

