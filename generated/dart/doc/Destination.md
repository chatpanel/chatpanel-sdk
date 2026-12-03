# chatpanel.model.Destination

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | Its name (\"Example AI\", \"claude\"). | 
**type** | **String** |  | 
**models** | **BuiltList&lt;String&gt;** |  | 
**baseUrl** | **String** | api: the provider's base URL. | [optional] 
**protocol** | **String** | api: the API shape it speaks. | [optional] 
**hasKey** | **bool** | api: a key is saved. | [optional] 
**agent** | **String** | agent: the bridge agent that runs it. | [optional] 
**service** | **String** | Set when an engine the Runtime started serves it. | [optional] 
**fromEndpoint** | **bool** | Made from a panel endpoint; deleting that endpoint removes it. | [optional] 
**endpointId** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


