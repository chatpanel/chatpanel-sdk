# KbSearchResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**results** | [**Vec<models::KbPassage>**](KbPassage.md) |  | 
**instructions** | Option<[**models::KbInstructions**](KbInstructions.md)> |  | [optional]
**lanes** | [**models::KbSearchResponseLanes**](KbSearchResponseLanes.md) |  | 
**queries** | **Vec<String>** | The query shapes searched. | 
**ms** | **f64** |  | 
**unread** | Option<[**Vec<models::KbUnread>**](KbUnread.md)> | Pages this search could not see. Absent when there are none. | [optional]
**count** | Option<[**Vec<models::KbWordCount>**](KbWordCount.md)> | One for each word of the request's `count`, in its order. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


