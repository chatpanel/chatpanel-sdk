# SearchStatusEnginesInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | `searxng`, a results page (`bing`, `duckduckgo`…) or `api:<id>`. | 
**name** | **String** |  | 
**kind** | **String** |  | 
**enabled** | **bool** |  | 
**pinned** | **bool** | The person put it here; otherwise its place is Auto (its score). | 
**score** | Option<**f64**> |  | [optional]
**success** | Option<**f64**> |  | [optional]
**searches** | Option<**i32**> |  | [optional]
**ms** | Option<**f64**> |  | [optional]
**last_failure** | Option<**String**> |  | [optional]
**last_failure_at** | Option<**i64**> |  | [optional]
**windows** | Option<[**std::collections::HashMap<String, models::SearchStatusEnginesInnerWindowsValue>**](SearchStatusEnginesInnerWindowsValue.md)> |  | [optional]
**allowance** | Option<[**models::SearchStatusEnginesInnerAllowance**](SearchStatusEnginesInnerAllowance.md)> |  | [optional]
**resting_until** | Option<**i64**> |  | [optional]
**reason** | Option<**String**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


