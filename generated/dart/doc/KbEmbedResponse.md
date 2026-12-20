# chatpanel.model.KbEmbedResponse

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**embedded** | **int** |  | 
**left** | **int** | Passages still without a vector: a call works for about two minutes, the rest goes on in the background; ask again to wait for more (gateway 0.204.1+). | [optional] 
**vectors** | **int** |  | 
**model** | **String** |  | [optional] 
**dims** | **int** |  | [optional] 
**state** | **String** | `ready`, `idle`, `loading`, `downloading`, `down`, `off`. | 
**progress** | [**BuiltMap&lt;String, JsonObject&gt;**](JsonObject.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


