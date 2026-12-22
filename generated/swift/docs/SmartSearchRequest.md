# SmartSearchRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | [**RecordType**](RecordType.md) |  | [optional] 
**since** | **Int64** | ms since epoch | [optional] 
**before** | **Int64** | ms since epoch | [optional] 
**limit** | **Int** |  | [optional] [default to 10]
**question** | **String** | The natural-language question. | 
**queries** | **[String]** | 2–4 keyword phrasings of your own; they lead. | [optional] 
**maxQueries** | **Int** |  | [optional] [default to 4]
**facets** | [**SmartSearchRequestAllOfFacets**](SmartSearchRequestAllOfFacets.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


