# chatpanel.model.KbScore

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**rows** | [**BuiltList&lt;KbScoreRowsInner&gt;**](KbScoreRowsInner.md) |  | 
**report** | [**BuiltMap&lt;String, JsonObject&gt;**](JsonObject.md) | `results` by kind, `found` (share of the known values), `right` (share of the fields), `lost` by stage. | [optional] 
**change** | [**BuiltMap&lt;String, JsonObject&gt;**](JsonObject.md) | Against `before`: `fixed`, `broken`, `same`, and `ok` — nothing that was right is lost. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


