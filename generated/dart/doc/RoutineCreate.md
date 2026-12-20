# chatpanel.model.RoutineCreate

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**goal** | **String** | The person's own words — each run's goal. | 
**schedule** | [**Schedule**](Schedule.md) |  | 
**approvals** | [**TaskApprovals**](TaskApprovals.md) |  | [optional] 
**model** | **String** | The model each run uses; absent means the gateway's tasks.model. | [optional] 
**onMissed** | **String** |  | [optional] [default to 'runOnce']
**budget** | [**TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


