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
**ms** | **num** |  | [optional] 
**model** | **String** |  | [optional] 
**state** | **String** | The engine's state: ready, loading, downloading, error or off. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


