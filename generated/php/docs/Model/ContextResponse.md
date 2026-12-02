# ContextResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**query** | **string** |  | [optional]
**chunks** | [**\ChatPanelSdk\Model\ContextChunk[]**](ContextChunk.md) |  |
**tokens** | **int** |  |
**dropped** | **string[]** | Ranked passages that did not fit max_tokens. | [optional]
**providers** | [**array<string,\ChatPanelSdk\Model\ContextResponseProvidersValue>**](ContextResponseProvidersValue.md) |  |
**reranked** | **bool** |  | [optional]
**ms** | **float** |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
