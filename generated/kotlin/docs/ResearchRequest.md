
# ResearchRequest

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **question** | **kotlin.String** | The person&#39;s question, in their words. |  |
| **previous** | [**ResearchFollowUp**](ResearchFollowUp.md) |  |  [optional] |
| **model** | **kotlin.String** | A model id to read with (condense long records, check the evidence). Needs the gateway token; without one the parts are quoted as they are. |  [optional] |
| **excludeId** | **kotlin.String** | A record that is not evidence — the conversation asking. |  [optional] |
| **facets** | [**ResearchRequestFacets**](ResearchRequestFacets.md) |  |  [optional] |



