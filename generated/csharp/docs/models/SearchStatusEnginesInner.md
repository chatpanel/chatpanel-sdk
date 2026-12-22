# ChatPanel.Sdk.Model.SearchStatusEnginesInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | &#x60;searxng&#x60;, a results page (&#x60;bing&#x60;, &#x60;duckduckgo&#x60;…) or &#x60;api:&lt;id&gt;&#x60;. | 
**Name** | **string** |  | 
**Kind** | **string** |  | 
**Enabled** | **bool** |  | 
**Pinned** | **bool** | The person put it here; otherwise its place is Auto (its score). | 
**Score** | **decimal** |  | [optional] 
**Success** | **decimal** |  | [optional] 
**Searches** | **int** |  | [optional] 
**Ms** | **decimal** |  | [optional] 
**LastFailure** | **string** |  | [optional] 
**LastFailureAt** | **long** |  | [optional] 
**Windows** | [**Dictionary&lt;string, SearchStatusEnginesInnerWindowsValue&gt;**](SearchStatusEnginesInnerWindowsValue.md) |  | [optional] 
**Allowance** | [**SearchStatusEnginesInnerAllowance**](SearchStatusEnginesInnerAllowance.md) |  | [optional] 
**RestingUntil** | **long** |  | [optional] 
**Reason** | **string** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

