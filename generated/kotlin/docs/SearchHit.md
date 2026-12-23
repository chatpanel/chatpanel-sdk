
# SearchHit

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **score** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **title** | **kotlin.String** |  |  [optional] |
| **type** | [**RecordType**](RecordType.md) |  |  [optional] |
| **date** | **kotlin.Long** |  |  [optional] |
| **snippet** | **kotlin.String** |  |  [optional] |
| **joined** | **kotlin.Boolean** | Of &#x60;history.related&#x60;: true for a record about the same thing, false for one that only shares its words. |  [optional] |
| **facetMatch** | **kotlin.collections.List&lt;kotlin.String&gt;** | Which facets this record matched (person, act, said-there, topic, kind) — when facets ranked the results. |  [optional] |



