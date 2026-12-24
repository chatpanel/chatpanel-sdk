# chatpanel.model.OcrPage

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**page** | **int** |  | 
**text** | **String** | Markdown, each table where it stood. | 
**tables** | [**BuiltList&lt;BuiltMap&lt;String, JsonObject&gt;&gt;**](BuiltMap.md) | The page's tables as data: `rows` and `cols` (how many), `head` (how many rows are the heading) and `cells`, each `{ r, c, rs?, cs?, text }`. | [optional] 
**error** | **String** | Why this page has no text. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


