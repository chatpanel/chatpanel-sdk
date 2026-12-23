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
**sources** | **string** | Whose material the whole task answers from, since gateway 0.247.0 (&#x60;takes&#x60; lists &#x60;sources&#x60;): &#x60;mine-only&#x60; closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; &#x60;mine-first&#x60; looks in the person&#39;s material first; &#x60;web-first&#x60; leads with the web. Absent or empty: the person&#39;s setting, as it stands while the task runs. A caller other than the person&#39;s own client can only narrow it to &#x60;mine-only&#x60;, and a value that is not one of the three reads as &#x60;mine-only&#x60;. When it is absent the &#x60;x-chatpanel-sources&#x60; header of the request is read instead. | [optional]
**log** | [**\ChatPanelSdk\Model\TaskLogLine[]**](TaskLogLine.md) |  |
**turns** | [**\ChatPanelSdk\Model\TaskTurnsInner[]**](TaskTurnsInner.md) | Gateway 0.228.0+: the exchanges before the one now, oldest first. &#x60;goal&#x60; stays the first request and &#x60;result&#x60; the latest answer. | [optional]
**ask** | [**\ChatPanelSdk\Model\TaskAsk**](TaskAsk.md) |  | [optional]
**summary** | [**\ChatPanelSdk\Model\TaskSummary**](TaskSummary.md) |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
