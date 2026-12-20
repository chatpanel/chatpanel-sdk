# KbChangesRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**since** | [**\ChatPanelSdk\Model\KbChangesRequestSince**](KbChangesRequestSince.md) |  | [optional]
**docs** | **string[]** | Only these documents, whenever they were added. | [optional]
**limit** | **int** | Statements listed per document and kind; &#x60;more&#x60; counts the rest. | [optional] [default to 50]
**schema** | **array<string,mixed>** | The schema as it is now. | [optional]
**fields** | [**\ChatPanelSdk\Model\KbExtractField[]**](KbExtractField.md) |  | [optional]
**before** | [**\ChatPanelSdk\Model\KbRun**](KbRun.md) |  | [optional]
**answers** | [**\ChatPanelSdk\Model\KbExtractResult[]**](KbExtractResult.md) | A new run, to compare with &#x60;before.answers&#x60;. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
