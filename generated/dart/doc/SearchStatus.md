# chatpanel.model.SearchStatus

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**engines** | [**BuiltList&lt;SearchStatusEnginesInner&gt;**](SearchStatusEnginesInner.md) |  | 
**order** | **BuiltList&lt;String&gt;** | The person's pins, first to last. | 
**spread** | **bool** |  | [optional] 
**fanout** | **String** |  | 
**resting** | [**BuiltList&lt;SearchTrailResting&gt;**](SearchTrailResting.md) |  | [optional] 
**searxng** | **String** | `off` · `unknown` · `ready` · `down`. | [optional] 
**browser** | [**SearchStatusBrowser**](SearchStatusBrowser.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


