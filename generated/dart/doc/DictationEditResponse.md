# chatpanel.model.DictationEditResponse

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**decision** | [**DictationEditDecision**](DictationEditDecision.md) |  | 
**confidence** | **num** | The model's probability for the kind; an instruction under 0.9 is already answered as text. | 
**heard** | **String** | When the answer is text: the likeliest command, if at least 5 % likely — a near-miss for the activity log (a line read as words at 0.899, change behind it). Absent otherwise. Since gateway 0.173.6. | [optional] 
**heardConfidence** | **num** | How likely `heard` was. Since gateway 0.173.6. | [optional] 
**ms** | **num** |  | [optional] 
**model** | **String** |  | [optional] 
**state** | **String** | The engine's state: ready, loading, downloading, error or off. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


