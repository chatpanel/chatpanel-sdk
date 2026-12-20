# RoutineCreate

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**goal** | **string** | The person&#39;s own words — each run&#39;s goal. |
**schedule** | [**\ChatPanelSdk\Model\Schedule**](Schedule.md) |  |
**approvals** | [**\ChatPanelSdk\Model\TaskApprovals**](TaskApprovals.md) |  | [optional]
**model** | **string** | The model each run uses; absent means the gateway&#39;s tasks.model. | [optional]
**on_missed** | **string** |  | [optional] [default to 'runOnce']
**budget** | [**\ChatPanelSdk\Model\TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md) |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
