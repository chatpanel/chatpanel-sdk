# Task

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**goal** | **String** |  | 
**title** | Option<**String**> |  | [optional]
**status** | [**models::TaskStatus**](TaskStatus.md) |  | 
**result** | Option<**String**> |  | [optional]
**reason** | Option<**String**> |  | [optional]
**approvals** | Option<[**models::TaskApprovals**](TaskApprovals.md)> |  | [optional]
**browser** | Option<[**models::TaskBrowser**](TaskBrowser.md)> |  | [optional]
**log** | [**Vec<models::TaskLogLine>**](TaskLogLine.md) |  | 
**turns** | Option<[**Vec<models::TaskTurnsInner>**](TaskTurnsInner.md)> | Gateway 0.228.0+: the exchanges before the one now, oldest first. `goal` stays the first request and `result` the latest answer. | [optional]
**ask** | Option<[**models::TaskAsk**](TaskAsk.md)> |  | [optional]
**summary** | Option<[**models::TaskSummary**](TaskSummary.md)> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


