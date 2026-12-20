# chatpanel.model.KbPicturesRequest

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**model** | **String** | A model that can look at a picture (from `GET /v1/models`). | 
**docs** | **BuiltList&lt;String&gt;** | Only these documents. | [optional] 
**limit** | **int** | At most this many pictures in this call. | [optional] 
**parallel** | **int** |  | [optional] [default to 1]
**again** | **bool** | Look at every picture afresh. | [optional] [default to false]
**cloud** | **bool** | The pictures may leave this machine. | [optional] [default to false]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


