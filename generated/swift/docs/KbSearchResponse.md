# KbSearchResponse

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**results** | [KbPassage] |  | 
**instructions** | [**KbInstructions**](KbInstructions.md) |  | [optional] 
**lanes** | [**KbSearchResponseLanes**](KbSearchResponseLanes.md) |  | 
**queries** | **[String]** | The query shapes searched. | 
**ms** | **Double** |  | 
**unread** | [KbUnread] | Pages this search could not see. Absent when there are none. | [optional] 
**count** | [KbWordCount] | One for each word of the request&#39;s &#x60;count&#x60;, in its order. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


