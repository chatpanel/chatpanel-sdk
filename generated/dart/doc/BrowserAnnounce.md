# chatpanel.model.BrowserAnnounce

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**session** | **String** |  | 
**browser** | [**BrowserInfo**](BrowserInfo.md) |  | [optional] 
**extension_** | **String** |  | [optional] 
**spec** | [**BuiltMap&lt;String, JsonObject&gt;**](JsonObject.md) |  | 
**system** | **String** |  | [optional] 
**actions** | [**BuiltList&lt;BuiltMap&lt;String, JsonObject&gt;&gt;**](BuiltMap.md) | Optional — the full specs behind the dispatcher. | [optional] 
**jobs** | **bool** | The browser also runs an agent task's browsing in a window of its own (gateway 0.192.0+). Those calls come only from the task host — POST /v1/browser/call refuses job_* actions. | [optional] [default to false]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


