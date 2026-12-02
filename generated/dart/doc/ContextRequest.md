# chatpanel.model.ContextRequest

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**query** | **String** |  | 
**sources** | **BuiltList&lt;String&gt;** |  | [optional] [default to ListBuilder()]
**filters** | [**KbFilters**](KbFilters.md) |  | [optional] 
**maxTokens** | **int** |  | [optional] [default to 4000]
**limit** | **int** |  | [optional] [default to 8]
**deadlineMs** | **int** |  | [optional] [default to 4000]
**rerank** | **bool** |  | [optional] [default to true]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


