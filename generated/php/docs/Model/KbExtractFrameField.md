# KbExtractFrameField

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**title** | **string** |  |
**state** | **string** |  |
**values** | [**\ChatPanelSdk\Model\KbExtractValue[]**](KbExtractValue.md) |  |
**rejected** | [**\ChatPanelSdk\Model\KbExtractValue[]**](KbExtractValue.md) |  |
**passages** | [**\ChatPanelSdk\Model\KbExtractCite[]**](KbExtractCite.md) |  |
**error** | **string** |  | [optional]
**same_as** | **string** | Answered by this field&#39;s lookup. | [optional]
**needs** | [**\ChatPanelSdk\Model\KbNeed[]**](KbNeed.md) |  | [optional]
**cases** | [**\ChatPanelSdk\Model\KbExtractResultCasesInner[]**](KbExtractResultCasesInner.md) | With &#x60;cases&#x60; asked: each by its state. &#x60;general&#x60;: no value of its own, and one that is limited to no case. | [optional]
**more** | **bool** | Its passages or its time ran out while they were still giving values: there may be more than these. | [optional]
**trace** | [**\ChatPanelSdk\Model\KbExtractResultTrace**](KbExtractResultTrace.md) |  |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
