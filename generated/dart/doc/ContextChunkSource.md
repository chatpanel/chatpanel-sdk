# chatpanel.model.ContextChunkSource

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **String** | kb, web, bedrock, gw. | 
**provider** | **String** | The base id, the engine, the provider id. | 
**uri** | **String** | kb://<base>/<passage>, a web url, an s3:// location. | [optional] 
**name** | **String** |  | [optional] 
**gateway** | **String** | The other gateway that answered, when one did. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


