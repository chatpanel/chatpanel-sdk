# chatpanel.model.ContextResponse

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**query** | **String** |  | [optional] 
**chunks** | [**BuiltList&lt;ContextChunk&gt;**](ContextChunk.md) |  | 
**tokens** | **int** |  | 
**dropped** | **BuiltList&lt;String&gt;** | Ranked passages that did not fit max_tokens. | [optional] 
**providers** | [**BuiltMap&lt;String, ContextResponseProvidersValue&gt;**](ContextResponseProvidersValue.md) |  | 
**reranked** | **bool** |  | [optional] 
**ms** | **num** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


