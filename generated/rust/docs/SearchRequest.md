# SearchRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**r#type** | Option<[**models::RecordType**](RecordType.md)> |  | [optional]
**since** | Option<**i64**> | ms since epoch | [optional]
**before** | Option<**i64**> | ms since epoch | [optional]
**limit** | Option<**i32**> |  | [optional][default to 10]
**query** | **String** |  | 
**offset** | Option<**i32**> |  | [optional][default to 0]
**facets** | Option<[**models::FacetConstraints**](FacetConstraints.md)> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


