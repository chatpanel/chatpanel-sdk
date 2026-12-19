# chatpanel.model.BrowserStatus

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**connected** | **bool** |  | 
**pending** | **int** | Calls waiting on the browser. | 
**waiting** | **bool** | A browser holds the stream but has not announced yet. | [optional] 
**browser** | [**BrowserInfo**](BrowserInfo.md) |  | [optional] 
**extension_** | **String** | The extension's version. | [optional] 
**spec** | [**BuiltMap&lt;String, JsonObject&gt;**](JsonObject.md) | The page tool: { name, description, parameters } — hand it to a model as it is. | [optional] 
**system** | **String** | The guidance that goes with the tool. | [optional] 
**actions** | [**BuiltList&lt;BuiltMap&lt;String, JsonObject&gt;&gt;**](BuiltMap.md) | The full specs behind the dispatcher (gateway 0.59.1+) — a hub lists each action with its own arguments. | [optional] 
**jobs** | **bool** | The browser runs agent tasks' browsing (gateway 0.192.0+). | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


