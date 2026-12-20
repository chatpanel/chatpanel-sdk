# KbAddResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**added** | [**Vec<models::KbAddResponseAddedInner>**](KbAddResponseAddedInner.md) |  | 
**unchanged** | Option<[**Vec<models::KbAddResponseUnchangedInner>**](KbAddResponseUnchangedInner.md)> | With `files`: those whose document is already here as it is (gateway 0.203.0+). `back`: an earlier version published again. | [optional]
**skipped** | [**Vec<models::KbAddResponseSkippedInner>**](KbAddResponseSkippedInner.md) |  | 
**embedded** | Option<**i32**> | Passages given a vector in this call. | [optional]
**kb** | [**models::KbStatus**](KbStatus.md) |  | 
**ms** | Option<**f64**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


