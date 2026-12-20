# chatpanel.model.Task

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**goal** | **String** |  | 
**title** | **String** |  | [optional] 
**status** | [**TaskStatus**](TaskStatus.md) |  | 
**result** | **String** |  | [optional] 
**reason** | **String** |  | [optional] 
**approvals** | [**TaskApprovals**](TaskApprovals.md) |  | [optional] 
**browser** | [**TaskBrowser**](TaskBrowser.md) |  | [optional] 
**log** | [**BuiltList&lt;TaskLogLine&gt;**](TaskLogLine.md) |  | 
**turns** | [**BuiltList&lt;TaskTurnsInner&gt;**](TaskTurnsInner.md) | Gateway 0.228.0+: the exchanges before the one now, oldest first. `goal` stays the first request and `result` the latest answer. | [optional] 
**ask** | [**TaskAsk**](TaskAsk.md) |  | [optional] 
**summary** | [**TaskSummary**](TaskSummary.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


