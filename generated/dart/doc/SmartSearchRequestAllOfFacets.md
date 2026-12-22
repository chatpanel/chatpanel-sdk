# chatpanel.model.SmartSearchRequestAllOfFacets

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**people** | **BuiltList&lt;String&gt;** | Names as spoken (first or full). | [optional] 
**self** | **bool** | The person asking (\"what did I promise\"). | [optional] 
**says** | **BuiltList&lt;String&gt;** |  | [optional] 
**owes** | **bool** | The people named owe something (an action item assigned to them). | [optional] 
**topics** | **BuiltList&lt;String&gt;** |  | [optional] 
**contains** | **BuiltList&lt;String&gt;** |  | [optional] 
**kind** | **String** |  | [optional] 
**terms** | **BuiltList&lt;String&gt;** | Words the matching line should carry. | [optional] 
**mode** | **String** |  | [optional] [default to 'boost']

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


