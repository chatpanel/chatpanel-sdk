# chatpanel.model.KbChangesRequest

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**since** | [**KbChangesRequestSince**](KbChangesRequestSince.md) |  | [optional] 
**docs** | **BuiltList&lt;String&gt;** | Only these documents, whenever they were added. | [optional] 
**limit** | **int** | Statements listed per document and kind; `more` counts the rest. | [optional] [default to 50]
**schema** | [**BuiltMap&lt;String, JsonObject&gt;**](JsonObject.md) | The schema as it is now. | [optional] 
**fields** | [**BuiltList&lt;KbExtractField&gt;**](KbExtractField.md) |  | [optional] 
**before** | [**KbRun**](KbRun.md) |  | [optional] 
**answers** | [**BuiltList&lt;KbExtractResult&gt;**](KbExtractResult.md) | A new run, to compare with `before.answers`. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


