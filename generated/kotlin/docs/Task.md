
# Task

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **goal** | **kotlin.String** |  |  |
| **status** | [**TaskStatus**](TaskStatus.md) |  |  |
| **log** | [**kotlin.collections.List&lt;TaskLogLine&gt;**](TaskLogLine.md) |  |  |
| **title** | **kotlin.String** |  |  [optional] |
| **result** | **kotlin.String** |  |  [optional] |
| **reason** | **kotlin.String** |  |  [optional] |
| **approvals** | [**TaskApprovals**](TaskApprovals.md) |  |  [optional] |
| **browser** | [**TaskBrowser**](TaskBrowser.md) |  |  [optional] |
| **turns** | [**kotlin.collections.List&lt;TaskTurnsInner&gt;**](TaskTurnsInner.md) | Gateway 0.228.0+: the exchanges before the one now, oldest first. &#x60;goal&#x60; stays the first request and &#x60;result&#x60; the latest answer. |  [optional] |
| **ask** | [**TaskAsk**](TaskAsk.md) |  |  [optional] |
| **summary** | [**TaskSummary**](TaskSummary.md) |  |  [optional] |



