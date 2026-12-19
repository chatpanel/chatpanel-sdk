# ChatPanel.Sdk.Model.Routine

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Title** | **string** |  | 
**Schedule** | [**Schedule**](Schedule.md) |  | 
**When** | **string** | The schedule in words | 
**Enabled** | **bool** |  | 
**Approvals** | **TaskApprovals** |  | 
**Runs** | **int** |  | 
**Goal** | **string** | Only when one routine is read (routines.get). | [optional] 
**NextAt** | **long** |  | [optional] 
**Model** | **string** |  | [optional] 
**Budget** | [**RoutineBudget**](RoutineBudget.md) |  | [optional] 
**OnMissed** | **string** |  | [optional] 
**LastAt** | **long** |  | [optional] 
**LastTaskId** | **string** |  | [optional] 
**Note** | **string** | Why the last occurrence did not run; empty when it did. | [optional] 
**CreatedAt** | **long** |  | [optional] 
**UpdatedAt** | **long** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

