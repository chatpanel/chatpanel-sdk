# ChatPanel.Sdk.Model.KbSearchResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Results** | [**List&lt;KbPassage&gt;**](KbPassage.md) |  | 
**Lanes** | [**KbSearchResponseLanes**](KbSearchResponseLanes.md) |  | 
**Queries** | **List&lt;string&gt;** | The query shapes searched. | 
**Ms** | **decimal** |  | 
**Instructions** | [**KbInstructions**](KbInstructions.md) |  | [optional] 
**Unread** | [**List&lt;KbUnread&gt;**](KbUnread.md) | Pages this search could not see. Absent when there are none. | [optional] 
**Count** | [**List&lt;KbWordCount&gt;**](KbWordCount.md) | One for each word of the request&#39;s &#x60;count&#x60;, in its order. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

