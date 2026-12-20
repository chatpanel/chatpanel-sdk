# ChatPanel.Sdk.Model.RoutineCreate

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Goal** | **string** | The person&#39;s own words — each run&#39;s goal. | 
**Schedule** | [**Schedule**](Schedule.md) |  | 
**Approvals** | **TaskApprovals** |  | [optional] 
**Model** | **string** | The model each run uses; absent means the gateway&#39;s tasks.model. | [optional] 
**OnMissed** | **string** |  | [optional] [default to OnMissedEnum.RunOnce]
**Budget** | [**TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md) |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

