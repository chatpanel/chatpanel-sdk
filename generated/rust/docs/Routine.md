# Routine

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | **String** |  | 
**goal** | Option<**String**> | Only when one routine is read (routines.get). | [optional]
**schedule** | [**models::Schedule**](Schedule.md) |  | 
**when** | **String** | The schedule in words | 
**enabled** | **bool** |  | 
**next_at** | Option<**i64**> |  | [optional]
**approvals** | [**models::TaskApprovals**](TaskApprovals.md) |  | 
**model** | Option<**String**> |  | [optional]
**budget** | Option<[**models::RoutineBudget**](RoutineBudget.md)> |  | [optional]
**on_missed** | Option<**OnMissed**> |  (enum: skip, runOnce, runAll) | [optional]
**runs** | **i32** |  | 
**last_at** | Option<**i64**> |  | [optional]
**last_task_id** | Option<**String**> |  | [optional]
**note** | Option<**String**> | Why the last occurrence did not run; empty when it did. | [optional]
**created_at** | Option<**i64**> |  | [optional]
**updated_at** | Option<**i64**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


