# chatpanel.model.TasksStreamEvent

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **String** | `text` (gateway 0.191.0+) is what a running task's model is writing now — live, never stored; skip it if you only need moves. | 
**at** | **int** | On `hello`. | [optional] 
**id** | **String** | The task that changed | [optional] 
**removed** | **bool** |  | [optional] 
**text** | **String** | On `text`: the words so far in the model's current reply — its narration, or the answer it is writing. Each frame replaces the last. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


