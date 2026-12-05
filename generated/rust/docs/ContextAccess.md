# ContextAccess

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**agents** | Option<**Vec<String>**> | Agents that may find and use it, by name; null = none. | [optional]
**people** | Option<**std::collections::HashMap<String, Inner>**> | A person's id or `group:<id>` → role. (enum: viewer, editor, manager) | [optional]
**no_access** | Option<**NoAccess**> | What a viewer sees of a ref they cannot open in its own system. (enum: locked, hidden) | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


