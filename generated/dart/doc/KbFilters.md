# chatpanel.model.KbFilters

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**pages** | **BuiltList&lt;int&gt;** |  | [optional] 
**label** | **String** |  | [optional] 
**section** | **String** |  | [optional] 
**form** | **String** |  | [optional] 
**types** | **BuiltList&lt;String&gt;** |  | [optional] 
**docs** | **BuiltList&lt;String&gt;** |  | [optional] 
**notDocs** | **BuiltList&lt;String&gt;** | Never these (gateway 0.207.0+). | [optional] 
**tags** | **BuiltList&lt;String&gt;** | Only documents with one of these tags (gateway 0.207.0+). | [optional] 
**notTags** | **BuiltList&lt;String&gt;** | Never documents with one of these tags (gateway 0.207.0+). | [optional] 
**policy** | **String** | `off`: look past the base's saved policy (gateway 0.207.0+). | [optional] [default to 'on']
**asOf** | [**Date**](Date.md) | Read each document's version that held on this day (gateway 0.203.0+); without it, the one that holds now. | [optional] 
**versions** | **String** | `all`: every version, the past ones marked `past` (gateway 0.203.0+). | [optional] [default to 'current']

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


