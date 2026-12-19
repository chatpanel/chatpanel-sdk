# chatpanel.model.Routine

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | **String** |  | 
**goal** | **String** | Only when one routine is read (routines.get). | [optional] 
**schedule** | [**Schedule**](Schedule.md) |  | 
**when_** | **String** | The schedule in words | 
**enabled** | **bool** |  | 
**nextAt** | **int** |  | [optional] 
**approvals** | [**TaskApprovals**](TaskApprovals.md) |  | 
**model** | **String** |  | [optional] 
**budget** | [**RoutineBudget**](RoutineBudget.md) |  | [optional] 
**onMissed** | **String** |  | [optional] 
**runs** | **int** |  | 
**lastAt** | **int** |  | [optional] 
**lastTaskId** | **String** |  | [optional] 
**note** | **String** | Why the last occurrence did not run; empty when it did. | [optional] 
**createdAt** | **int** |  | [optional] 
**updatedAt** | **int** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


