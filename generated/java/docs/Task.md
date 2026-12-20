

# Task

The whole record (events agent-task.js), with its list row as `summary`.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**goal** | **String** |  |  |
|**title** | **String** |  |  [optional] |
|**status** | **TaskStatus** |  |  |
|**result** | **String** |  |  [optional] |
|**reason** | **String** |  |  [optional] |
|**approvals** | **TaskApprovals** |  |  [optional] |
|**browser** | **TaskBrowser** |  |  [optional] |
|**log** | [**List&lt;TaskLogLine&gt;**](TaskLogLine.md) |  |  |
|**turns** | [**List&lt;TaskTurnsInner&gt;**](TaskTurnsInner.md) | Gateway 0.228.0+: the exchanges before the one now, oldest first. &#x60;goal&#x60; stays the first request and &#x60;result&#x60; the latest answer. |  [optional] |
|**ask** | [**TaskAsk**](TaskAsk.md) |  |  [optional] |
|**summary** | [**TaskSummary**](TaskSummary.md) |  |  [optional] |



