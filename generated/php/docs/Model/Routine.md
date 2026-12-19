# Routine

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**title** | **string** |  |
**goal** | **string** | Only when one routine is read (routines.get). | [optional]
**schedule** | [**\ChatPanelSdk\Model\Schedule**](Schedule.md) |  |
**when** | **string** | The schedule in words |
**enabled** | **bool** |  |
**next_at** | **int** |  | [optional]
**approvals** | [**\ChatPanelSdk\Model\TaskApprovals**](TaskApprovals.md) |  |
**model** | **string** |  | [optional]
**budget** | [**\ChatPanelSdk\Model\RoutineBudget**](RoutineBudget.md) |  | [optional]
**on_missed** | **string** |  | [optional]
**runs** | **int** |  |
**last_at** | **int** |  | [optional]
**last_task_id** | **string** |  | [optional]
**note** | **string** | Why the last occurrence did not run; empty when it did. | [optional]
**created_at** | **int** |  | [optional]
**updated_at** | **int** |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
