# Task

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**goal** | **String** |  | 
**title** | **String** |  | [optional] 
**status** | [**TaskStatus**](TaskStatus.md) |  | 
**result** | **String** |  | [optional] 
**reason** | **String** |  | [optional] 
**approvals** | [**TaskApprovals**](TaskApprovals.md) |  | [optional] 
**browser** | [**TaskBrowser**](TaskBrowser.md) |  | [optional] 
**log** | [TaskLogLine] |  | 
**turns** | [TaskTurnsInner] | Gateway 0.228.0+: the exchanges before the one now, oldest first. &#x60;goal&#x60; stays the first request and &#x60;result&#x60; the latest answer. | [optional] 
**ask** | [**TaskAsk**](TaskAsk.md) |  | [optional] 
**summary** | [**TaskSummary**](TaskSummary.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


