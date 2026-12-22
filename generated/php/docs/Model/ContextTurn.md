# ContextTurn

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ids** | **string[]** | The binders&#39; members — searched first and only. | [optional]
**line** | **string** | One line for the hint on the last user message. | [optional]
**instructions** | **string** | The binders&#39; instructions | [optional]
**bases** | [**\ChatPanelSdk\Model\ContextTurnBasesInner[]**](ContextTurnBasesInner.md) |  | [optional]
**folders** | [**\ChatPanelSdk\Model\ContextTurnFoldersInner[]**](ContextTurnFoldersInner.md) | Folders on the caller&#39;s computer its refs point at — browsed by the turn&#39;s read-only file tools, never indexed. | [optional]
**closed** | [**\ChatPanelSdk\Model\ContextTurnClosed**](ContextTurnClosed.md) |  | [optional]
**tools** | [**\ChatPanelSdk\Model\ContextTurnTools**](ContextTurnTools.md) |  | [optional]
**names** | **string[]** |  | [optional]
**context_ids** | **string[]** |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
