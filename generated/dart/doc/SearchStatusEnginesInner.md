# chatpanel.model.SearchStatusEnginesInner

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | `searxng`, a results page (`bing`, `duckduckgo`…) or `api:<id>`. | 
**name** | **String** |  | 
**kind** | **String** |  | 
**enabled** | **bool** |  | 
**pinned** | **bool** | The person put it here; otherwise its place is Auto (its score). | 
**score** | **num** |  | [optional] 
**success** | **num** |  | [optional] 
**searches** | **int** |  | [optional] 
**ms** | **num** |  | [optional] 
**lastFailure** | **String** |  | [optional] 
**lastFailureAt** | **int** |  | [optional] 
**windows** | [**BuiltMap&lt;String, SearchStatusEnginesInnerWindowsValue&gt;**](SearchStatusEnginesInnerWindowsValue.md) |  | [optional] 
**allowance** | [**SearchStatusEnginesInnerAllowance**](SearchStatusEnginesInnerAllowance.md) |  | [optional] 
**restingUntil** | **int** |  | [optional] 
**reason** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


