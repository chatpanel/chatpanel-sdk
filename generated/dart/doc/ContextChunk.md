# chatpanel.model.ContextChunk

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**source_** | [**ContextChunkSource**](ContextChunkSource.md) |  | 
**title** | **String** |  | [optional] 
**content** | **String** |  | 
**rawScore** | **num** | The provider's own score (not comparable across providers). | [optional] 
**score** | **num** | 0–1 within this answer, after fusion. | 
**tokens** | **int** |  | 
**at** | **int** |  | [optional] 
**meta** | [**BuiltMap&lt;String, JsonObject&gt;**](JsonObject.md) | For a passage: kb, kbName, doc, page, label, section, form, cite, lanes. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


