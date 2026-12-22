# SearchStatusEnginesInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** | &#x60;searxng&#x60;, a results page (&#x60;bing&#x60;, &#x60;duckduckgo&#x60;…) or &#x60;api:&lt;id&gt;&#x60;. |
**name** | **string** |  |
**kind** | **string** |  |
**enabled** | **bool** |  |
**pinned** | **bool** | The person put it here; otherwise its place is Auto (its score). |
**score** | **float** |  | [optional]
**success** | **float** |  | [optional]
**searches** | **int** |  | [optional]
**ms** | **float** |  | [optional]
**last_failure** | **string** |  | [optional]
**last_failure_at** | **int** |  | [optional]
**windows** | [**array<string,\ChatPanelSdk\Model\SearchStatusEnginesInnerWindowsValue>**](SearchStatusEnginesInnerWindowsValue.md) |  | [optional]
**allowance** | [**\ChatPanelSdk\Model\SearchStatusEnginesInnerAllowance**](SearchStatusEnginesInnerAllowance.md) |  | [optional]
**resting_until** | **int** |  | [optional]
**reason** | **string** |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
