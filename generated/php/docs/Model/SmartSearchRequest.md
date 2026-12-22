# SmartSearchRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | [**\ChatPanelSdk\Model\RecordType**](RecordType.md) |  | [optional]
**since** | **int** | ms since epoch | [optional]
**before** | **int** | ms since epoch | [optional]
**limit** | **int** |  | [optional] [default to 10]
**question** | **string** | The natural-language question. |
**queries** | **string[]** | 2–4 keyword phrasings of your own; they lead. | [optional]
**max_queries** | **int** |  | [optional] [default to 4]
**facets** | [**\ChatPanelSdk\Model\SmartSearchRequestAllOfFacets**](SmartSearchRequestAllOfFacets.md) |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
