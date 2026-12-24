# chatpanel.model.KbExtractFrame

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **String** |  | 
**at** | **String** | On a `step`: it begins, or it is over. | [optional] 
**title** | **String** | On a `step`: the field's name. | [optional] 
**field** | [**KbExtractFrameField**](KbExtractFrameField.md) |  | [optional] 
**step** | [**BuiltMap&lt;String, JsonObject?&gt;**](JsonObject.md) | `stage` (search, read, propose, confirm, seek) and what it was given and passed on; with `steps: text`, the `prompt` too. | [optional] 
**report** | [**BuiltMap&lt;String, JsonObject?&gt;**](JsonObject.md) | On `done`. | [optional] 
**reach** | [**KbReach**](KbReach.md) |  | [optional] 
**next** | **BuiltList&lt;String&gt;** | On `done`: the fields not reached. | [optional] 
**model** | **String** |  | [optional] 
**error** | [**BuiltMap&lt;String, JsonObject?&gt;**](JsonObject.md) | On `error`: `message`. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


