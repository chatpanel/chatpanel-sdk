# KbStatus

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**name** | **string** |  |
**v** | **int** |  | [optional]
**created_at** | **int** |  | [optional]
**updated_at** | **int** |  | [optional]
**docs** | **int** |  |
**chunks** | **int** |  |
**notes** | **int** |  |
**proposed** | **int** | Notes awaiting acceptance. | [optional]
**read_before** | **int** | Documents an older reader read: a sync with &#x60;rebuild&#x60; reads them again. | [optional]
**vectors** | **int** |  |
**model** | **string** | The embedding model the vectors came from. | [optional]
**dims** | **int** |  | [optional]
**embed** | **string** |  | [optional]
**entities** | **int** |  |
**edges** | **int** |  |
**reach** | **string** | The tightest provenance of its documents (&#x60;internal&#x60;, &#x60;web&#x60;, or empty). | [optional]
**access** | [**\ChatPanelSdk\Model\KbAccess**](KbAccess.md) |  | [optional]
**instructions** | [**\ChatPanelSdk\Model\KbInstructions**](KbInstructions.md) |  | [optional]
**policy** | [**\ChatPanelSdk\Model\KbPolicy**](KbPolicy.md) |  | [optional]
**catalog** | [**\ChatPanelSdk\Model\KbCatalogSummary**](KbCatalogSummary.md) |  | [optional]
**can_instruct** | **bool** | May this caller set the base&#39;s instructions (GET /v1/kb/{id} only). | [optional]
**documents** | [**\ChatPanelSdk\Model\KbDocument[]**](KbDocument.md) |  |
**records** | [**\ChatPanelSdk\Model\KbRecordCounts**](KbRecordCounts.md) |  | [optional]
**bytes** | **int** | On disk. | [optional]
**dir** | **string** | The folder on disk — to a caller with the token only. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
