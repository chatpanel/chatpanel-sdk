# SearchStatusEnginesInner

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | &#x60;searxng&#x60;, a results page (&#x60;bing&#x60;, &#x60;duckduckgo&#x60;…) or &#x60;api:&lt;id&gt;&#x60;. | 
**name** | **String** |  | 
**kind** | **String** |  | 
**enabled** | **Bool** |  | 
**pinned** | **Bool** | The person put it here; otherwise its place is Auto (its score). | 
**score** | **Double** |  | [optional] 
**success** | **Double** |  | [optional] 
**searches** | **Int** |  | [optional] 
**ms** | **Double** |  | [optional] 
**lastFailure** | **String** |  | [optional] 
**lastFailureAt** | **Int64** |  | [optional] 
**windows** | [String: SearchStatusEnginesInnerWindowsValue] |  | [optional] 
**allowance** | [**SearchStatusEnginesInnerAllowance**](SearchStatusEnginesInnerAllowance.md) |  | [optional] 
**restingUntil** | **Int64** |  | [optional] 
**reason** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


