# RoutineCreate

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**goal** | **String** | The person's own words — each run's goal. | 
**schedule** | [**models::Schedule**](Schedule.md) |  | 
**approvals** | Option<[**models::TaskApprovals**](TaskApprovals.md)> |  | [optional]
**model** | Option<**String**> | The model each run uses; absent means the gateway's tasks.model. | [optional]
**on_missed** | Option<**OnMissed**> |  (enum: skip, runOnce, runAll) | [optional][default to RunOnce]
**budget** | Option<[**models::TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md)> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


