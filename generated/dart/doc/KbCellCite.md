# chatpanel.model.KbCellCite

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | [optional] 
**caption** | **String** |  | 
**how** | **String** | As on the table (KbTable). | 
**sure** | **bool** |  | 
**why** | **BuiltList&lt;String&gt;** |  | [optional] 
**page** | **int** |  | [optional] 
**box** | **BuiltList&lt;num&gt;** |  | [optional] 
**of_** | **BuiltList&lt;num&gt;** |  | [optional] 
**part_** | **BuiltList&lt;int&gt;** |  | [optional] 
**cell** | [**KbTableCell**](KbTableCell.md) |  | [optional] 
**row** | **BuiltList&lt;String&gt;** | The headings of its row, from the outermost in. | 
**column** | **BuiltList&lt;String&gt;** |  | 
**notes** | [**BuiltList&lt;KbTableNote&gt;**](KbTableNote.md) |  | 
**true_** | [**BuiltList&lt;BuiltMap&lt;String, JsonObject&gt;&gt;**](BuiltMap.md) | When a note states the value: the cells that carry the note. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


