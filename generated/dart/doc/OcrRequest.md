# chatpanel.model.OcrRequest

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** | The file name; the bytes decide what it is. | [optional] 
**data** | **String** | The PDF or image, base64. At most 64 MB decoded. | 
**pages** | **BuiltList&lt;int&gt;** | Which pages, 1-based. Absent: the first ones. | [optional] 
**reader** | **String** | `auto` (the default), `system`, or a reader's `id`. | [optional] 
**cloud** | **bool** | `true` allows a reader outside this machine and network to be sent the page. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


