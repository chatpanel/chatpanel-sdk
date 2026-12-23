# chatpanel.model.SearchHit

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**score** | **num** |  | [optional] 
**title** | **String** |  | [optional] 
**type** | [**RecordType**](RecordType.md) |  | [optional] 
**date** | **int** |  | [optional] 
**snippet** | **String** |  | [optional] 
**joined** | **bool** | Of `history.related`: true for a record about the same thing, false for one that only shares its words. | [optional] 
**facetMatch** | **BuiltList&lt;String&gt;** | Which facets this record matched (person, act, said-there, topic, kind) — when facets ranked the results. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


