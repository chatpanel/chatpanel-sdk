# chatpanel.model.KnowledgeSync200Response

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**folder** | **String** | The folder as resolved (its real path). | 
**added** | [**BuiltList&lt;BuiltMap&lt;String, JsonObject?&gt;&gt;**](BuiltMap.md) | Files read for the first time: { id, title, pages, chunks, path }. | 
**changed** | [**BuiltList&lt;BuiltMap&lt;String, JsonObject&gt;&gt;**](BuiltMap.md) | Files read again because their size or time moved: { id, title, pages, chunks, replaced, path }. | 
**removed** | **BuiltList&lt;String&gt;** | Files gone from the folder | 
**same** | **int** | Files unchanged — not opened. | 
**skipped** | [**BuiltList&lt;BuiltMap&lt;String, JsonObject&gt;&gt;**](BuiltMap.md) | Files left out and why: { path, why }. | [optional] 
**embedded** | **int** |  | [optional] 
**made** | **bool** | True when this sync made the base. | [optional] 
**kb** | [**BuiltMap&lt;String, JsonObject?&gt;**](JsonObject.md) | The base's status after the sync. | 
**ms** | **int** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


