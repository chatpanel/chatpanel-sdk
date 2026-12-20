# ChatPanel.Sdk.Model.Task
The whole record (events agent-task.js), with its list row as `summary`.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Goal** | **string** |  | 
**Status** | **TaskStatus** |  | 
**Log** | [**List&lt;TaskLogLine&gt;**](TaskLogLine.md) |  | 
**Title** | **string** |  | [optional] 
**Result** | **string** |  | [optional] 
**Reason** | **string** |  | [optional] 
**Approvals** | **TaskApprovals** |  | [optional] 
**Browser** | **TaskBrowser** |  | [optional] 
**Turns** | [**List&lt;TaskTurnsInner&gt;**](TaskTurnsInner.md) | Gateway 0.228.0+: the exchanges before the one now, oldest first. &#x60;goal&#x60; stays the first request and &#x60;result&#x60; the latest answer. | [optional] 
**Ask** | [**TaskAsk**](TaskAsk.md) |  | [optional] 
**Summary** | [**TaskSummary**](TaskSummary.md) |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

