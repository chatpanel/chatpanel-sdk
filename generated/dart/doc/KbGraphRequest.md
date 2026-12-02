# chatpanel.model.KbGraphRequest

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**node** | **String** | A name, a defined term, a section or a topic — or a passage id as a search prints it (`d3f2a1b4c5d6#12`). | 
**to** | **String** | A second node: the path from `node` to it. | [optional] 
**query** | **String** | The question the walk is for (since 0.149.0): `passages` and `next` are ranked toward it. | [optional] 
**hops** | **int** |  | [optional] [default to 1]
**kinds** | **BuiltList&lt;String&gt;** |  | [optional] 
**limit** | **int** |  | [optional] [default to 20]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


