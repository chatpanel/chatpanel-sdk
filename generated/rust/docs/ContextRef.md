# ContextRef

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**key** | **String** | `<type>:<id>`. | 
**r#type** | **Type** |  (enum: kb, folder, gw, bedrock, copilot-space, vector-store, file-search-store, notebook, mcp-resource) | 
**id** | Option<**String**> |  | [optional]
**name** | Option<**String**> |  | [optional]
**provider** | Option<**String**> |  | [optional]
**no_access** | Option<**NoAccess**> | Overrides the context's choice for this ref. (enum: locked, hidden) | [optional]
**locked** | Option<**bool**> | The caller cannot open it in its own system; only its name is shown. | [optional]
**at** | Option<**i64**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


