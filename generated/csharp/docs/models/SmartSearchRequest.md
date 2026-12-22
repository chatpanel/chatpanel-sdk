# ChatPanel.Sdk.Model.SmartSearchRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Question** | **string** | The natural-language question. | 
**Type** | **RecordType** |  | [optional] 
**Since** | **long** | ms since epoch | [optional] 
**Before** | **long** | ms since epoch | [optional] 
**Limit** | **int** |  | [optional] [default to 10]
**Queries** | **List&lt;string&gt;** | 2–4 keyword phrasings of your own; they lead. | [optional] 
**MaxQueries** | **int** |  | [optional] [default to 4]
**Facets** | [**SmartSearchRequestAllOfFacets**](SmartSearchRequestAllOfFacets.md) |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

