# ContextTurn

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ids** | Option<**Vec<String>**> | The binders' members — searched first and only. | [optional]
**line** | Option<**String**> | One line for the hint on the last user message. | [optional]
**instructions** | Option<**String**> | The binders' instructions | [optional]
**bases** | Option<[**Vec<models::ContextTurnBasesInner>**](ContextTurnBasesInner.md)> |  | [optional]
**folders** | Option<[**Vec<models::ContextTurnFoldersInner>**](ContextTurnFoldersInner.md)> | Folders on the caller's computer its refs point at — browsed by the turn's read-only file tools, never indexed. | [optional]
**closed** | Option<[**models::ContextTurnClosed**](ContextTurnClosed.md)> |  | [optional]
**tools** | Option<[**models::ContextTurnTools**](ContextTurnTools.md)> |  | [optional]
**names** | Option<**Vec<String>**> |  | [optional]
**context_ids** | Option<**Vec<String>**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


