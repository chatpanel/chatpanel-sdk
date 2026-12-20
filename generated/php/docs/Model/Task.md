# Task

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**goal** | **string** |  |
**title** | **string** |  | [optional]
**status** | [**\ChatPanelSdk\Model\TaskStatus**](TaskStatus.md) |  |
**result** | **string** |  | [optional]
**reason** | **string** |  | [optional]
**approvals** | [**\ChatPanelSdk\Model\TaskApprovals**](TaskApprovals.md) |  | [optional]
**browser** | [**\ChatPanelSdk\Model\TaskBrowser**](TaskBrowser.md) |  | [optional]
**log** | [**\ChatPanelSdk\Model\TaskLogLine[]**](TaskLogLine.md) |  |
**turns** | [**\ChatPanelSdk\Model\TaskTurnsInner[]**](TaskTurnsInner.md) | Gateway 0.228.0+: the exchanges before the one now, oldest first. &#x60;goal&#x60; stays the first request and &#x60;result&#x60; the latest answer. | [optional]
**ask** | [**\ChatPanelSdk\Model\TaskAsk**](TaskAsk.md) |  | [optional]
**summary** | [**\ChatPanelSdk\Model\TaskSummary**](TaskSummary.md) |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
