# KbCard

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**name** | **string** |  |
**kind** | **string** | &#x60;team&#x60;: copied from a bucket by revision; &#x60;remote&#x60;: held on another gateway. |
**gateway** | **string** | The gateway that holds a remote base. | [optional]
**docs** | **int** |  | [optional]
**pages** | **int** |  | [optional]
**chunks** | **int** |  | [optional]
**vectors** | **int** |  | [optional]
**entities** | **int** |  | [optional]
**notes** | **int** |  | [optional]
**coverage** | **int** | Percent of passages meaning search reaches. | [optional]
**types** | [**\ChatPanelSdk\Model\KbCardTypesInner[]**](KbCardTypesInner.md) |  | [optional]
**records** | [**\ChatPanelSdk\Model\KbRecordCounts**](KbRecordCounts.md) |  | [optional]
**strip** | [**\ChatPanelSdk\Model\KbCardStripInner[]**](KbCardStripInner.md) |  | [optional]
**health** | [**\ChatPanelSdk\Model\KbCardHealthInner[]**](KbCardHealthInner.md) |  | [optional]
**pill** | [**\ChatPanelSdk\Model\KbCardPill**](KbCardPill.md) |  | [optional]
**updated_at** | **int** |  | [optional]
**synced_at** | **int** |  | [optional]
**team** | [**\ChatPanelSdk\Model\KbCardTeam**](KbCardTeam.md) |  | [optional]
**reveal** | **bool** | Whether this computer has a file to show. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
