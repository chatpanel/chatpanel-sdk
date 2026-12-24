# chatpanel.model.KbTable

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | `p2862.1`: its page, and its place there. | [optional] 
**page** | **int** |  | [optional] 
**caption** | **String** |  | [optional] 
**rows** | **int** |  | 
**cols** | **int** |  | 
**head** | **int** | How many of its first rows are headings. | 
**cells** | [**BuiltList&lt;KbTableCell&gt;**](KbTableCell.md) |  | 
**notes** | [**BuiltList&lt;KbTableNote&gt;**](KbTableNote.md) |  | [optional] 
**how** | **String** | What its cells were known by: `ruled` drawn lines, `across` lines drawn only under its rows, `spaced` or `spacing` words lined up with white between them, `markup` the file's own, `seen` its layout from a model on this machine that was shown the page, every figure of it found in the page's own print. More may come. | 
**sure** | **bool** | The reading was checked and held. | 
**why** | **BuiltList&lt;String&gt;** | What did not hold, when it is not sure. | [optional] 
**box** | **BuiltList&lt;num&gt;** | Where it stands on the page: left, bottom, right, top, in the page's points (a PDF). | [optional] 
**of_** | **BuiltList&lt;num&gt;** | The size of that page. | [optional] 
**part_** | **BuiltList&lt;int&gt;** | `[2, 3]`: the second of three pages it goes over. | [optional] 
**first** | **String** | The id of its first part. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


