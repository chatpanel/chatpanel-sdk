# KbSearchResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**results** | [**\ChatPanelSdk\Model\KbPassage[]**](KbPassage.md) |  |
**instructions** | [**\ChatPanelSdk\Model\KbInstructions**](KbInstructions.md) |  | [optional]
**lanes** | [**\ChatPanelSdk\Model\KbSearchResponseLanes**](KbSearchResponseLanes.md) |  |
**queries** | **string[]** | The query shapes searched. |
**ms** | **float** |  |
**unread** | [**\ChatPanelSdk\Model\KbUnread[]**](KbUnread.md) | Pages this search could not see. Absent when there are none. | [optional]
**count** | [**\ChatPanelSdk\Model\KbWordCount[]**](KbWordCount.md) | One for each word of the request&#39;s &#x60;count&#x60;, in its order. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
