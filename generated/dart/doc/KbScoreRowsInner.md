# chatpanel.model.KbScoreRowsInner

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**result** | **String** |  | 
**missing** | [**BuiltList&lt;BuiltMap&lt;String, JsonObject&gt;&gt;**](BuiltMap.md) | `{ value, lost, why?, rank? }` for each value not given. | [optional] 
**wrong** | [**BuiltList&lt;JsonObject&gt;**](JsonObject.md) | Values given that are not among the known ones. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


