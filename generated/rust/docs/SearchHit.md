# SearchHit

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**score** | Option<**f64**> |  | [optional]
**title** | Option<**String**> |  | [optional]
**r#type** | Option<[**models::RecordType**](RecordType.md)> |  | [optional]
**date** | Option<**i64**> |  | [optional]
**snippet** | Option<**String**> |  | [optional]
**joined** | Option<**bool**> | Of `history.related`: true for a record about the same thing, false for one that only shares its words. | [optional]
**facet_match** | Option<**Vec<String>**> | Which facets this record matched (person, act, said-there, topic, kind) — when facets ranked the results. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


