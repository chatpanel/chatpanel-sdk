# Context

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | **String** |  | 
**color** | **Color** |  (enum: blue, orange, green, purple, pink, teal, gray) | 
**about** | **String** |  | 
**keywords** | **Vec<String>** |  | 
**counts** | Option<[**models::ContextCounts**](ContextCounts.md)> |  | [optional]
**last** | Option<**i64**> | The newest item's time (ms). | [optional]
**updated_at** | **i64** |  | 
**instructions** | Option<**String**> | How Chap answers inside it (v2, 0.156.0) — empty for a caller without read. | [optional]
**refs** | Option<[**Vec<models::ContextRef>**](ContextRef.md)> | What it points at, by reference (v2). A ref the caller cannot open in its own system is `locked` (name only) or absent (hidden), as the context's creator chose. | [optional]
**mcp_servers** | Option<**Vec<String>**> | The MCP servers a turn inside it may find; null = every one (v2). | [optional]
**skills** | Option<**Vec<String>**> | The skills a turn inside it may find; null = every one (v2). | [optional]
**access** | Option<[**models::ContextAccess**](ContextAccess.md)> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


