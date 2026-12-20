# chatpanel.model.KbExtractResultTrace

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**queries** | **BuiltList&lt;String&gt;** |  | [optional] 
**read** | **BuiltList&lt;String&gt;** |  | [optional] 
**rounds** | **int** |  | [optional] 
**seeks** | [**BuiltList&lt;BuiltMap&lt;String, JsonObject&gt;&gt;**](BuiltMap.md) | Each time it was looked for elsewhere: `{ searches, around, fresh }` — leads asked for, and passages not read before that they brought. | [optional] 
**follows** | [**BuiltList&lt;BuiltMap&lt;String, JsonObject&gt;&gt;**](BuiltMap.md) | Each place it was sent to: `{ ref, from, state, passages }` - `opened`, `read` already, `empty`, `missing`. | [optional] 
**calls** | **int** |  | [optional] 
**searchMs** | **num** |  | [optional] 
**modelMs** | **num** |  | [optional] 
**lost** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


