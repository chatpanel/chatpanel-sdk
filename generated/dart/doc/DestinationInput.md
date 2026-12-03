# chatpanel.model.DestinationInput

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | Letters, numbers, spaces and . _ : @ + ( ) - ; no slashes. | 
**type** | **String** |  | [optional] [default to 'api']
**models** | [**DestinationInputModels**](DestinationInputModels.md) |  | [optional] 
**baseUrl** | **String** | api: required, http(s). | [optional] 
**protocol** | **String** |  | [optional] [default to 'openai']
**apiKey** | **String** | api: write-only. Leave out to keep the saved one (same address only). | [optional] 
**agent** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


