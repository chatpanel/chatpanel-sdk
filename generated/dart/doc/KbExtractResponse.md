# chatpanel.model.KbExtractResponse

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**fields** | [**BuiltList&lt;KbExtractResult&gt;**](KbExtractResult.md) |  | 
**report** | [**BuiltMap&lt;String, JsonObject&gt;**](JsonObject.md) | Counts only, no content: fields by state, values refused by reason, calls and time. With `filters.asOf`, `undated` names the documents relied on whose first day nobody stated. With `cases`, `casesLeft` names those time ran out on, field by field. `alike` pairs fields defined in the same words that are not declared `sameAs`. | 
**reach** | [**KbReach**](KbReach.md) |  | [optional] 
**next** | **BuiltList&lt;String&gt;** | The fields not reached, for the next call's `only`. | 
**model** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


