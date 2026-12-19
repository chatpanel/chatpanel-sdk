# chatpanel.model.TaskCreate

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**goal** | **String** | The person's own words. | 
**model** | **String** | The model to run it with; absent means the gateway's tasks.model. | [optional] 
**from** | **String** |  | [optional] [default to 'panel']
**approvals** | [**TaskApprovals**](TaskApprovals.md) |  | [optional] 
**browser** | [**TaskBrowser**](TaskBrowser.md) |  | [optional] 
**budget** | [**TaskCreateBudget**](TaskCreateBudget.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


