# ResearchRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**question** | **string** | The person&#39;s question, in their words. |
**previous** | [**\ChatPanelSdk\Model\ResearchFollowUp**](ResearchFollowUp.md) |  | [optional]
**model** | **string** | A model id to read with (condense long records, check the evidence). Needs the gateway token; without one the parts are quoted as they are. | [optional]
**exclude_id** | **string** | A record that is not evidence — the conversation asking. | [optional]
**facets** | [**\ChatPanelSdk\Model\ResearchRequestFacets**](ResearchRequestFacets.md) |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
