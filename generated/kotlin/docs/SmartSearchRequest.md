
# SmartSearchRequest

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **question** | **kotlin.String** | The natural-language question. |  |
| **type** | [**RecordType**](RecordType.md) |  |  [optional] |
| **since** | **kotlin.Long** | ms since epoch |  [optional] |
| **before** | **kotlin.Long** | ms since epoch |  [optional] |
| **limit** | **kotlin.Int** |  |  [optional] |
| **queries** | **kotlin.collections.List&lt;kotlin.String&gt;** | 2–4 keyword phrasings of your own; they lead. |  [optional] |
| **maxQueries** | **kotlin.Int** |  |  [optional] |
| **facets** | [**SmartSearchRequestAllOfFacets**](SmartSearchRequestAllOfFacets.md) |  |  [optional] |



