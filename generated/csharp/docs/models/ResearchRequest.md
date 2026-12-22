# ChatPanel.Sdk.Model.ResearchRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Question** | **string** | The person&#39;s question, in their words. | 
**Previous** | [**ResearchFollowUp**](ResearchFollowUp.md) |  | [optional] 
**Model** | **string** | A model id to read with (condense long records, check the evidence). Needs the gateway token; without one the parts are quoted as they are. | [optional] 
**ExcludeId** | **string** | A record that is not evidence — the conversation asking. | [optional] 
**Facets** | [**ResearchRequestFacets**](ResearchRequestFacets.md) |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

