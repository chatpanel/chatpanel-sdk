# Context

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | **String** |  | 
**color** | **String** |  | 
**about** | **String** |  | 
**keywords** | **[String]** |  | 
**counts** | [**ContextCounts**](ContextCounts.md) |  | [optional] 
**last** | **Int64** | The newest item&#39;s time (ms). | [optional] 
**updatedAt** | **Int64** |  | 
**instructions** | **String** | How Chap answers inside it (v2, 0.156.0) — empty for a caller without read. | [optional] 
**refs** | [ContextRef] | What it points at, by reference (v2). A ref the caller cannot open in its own system is &#x60;locked&#x60; (name only) or absent (hidden), as the context&#39;s creator chose. | [optional] 
**mcpServers** | **[String]** | The MCP servers a turn inside it may find; null &#x3D; every one (v2). | [optional] 
**skills** | **[String]** | The skills a turn inside it may find; null &#x3D; every one (v2). | [optional] 
**access** | [**ContextAccess**](ContextAccess.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


