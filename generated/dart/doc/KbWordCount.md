# chatpanel.model.KbWordCount

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**word** | **String** |  | 
**places** | **int** | How often it stands in the passages. | 
**pages** | **int** | On how many pages. | 
**true_** | **BuiltList&lt;int&gt;** | The first of those pages. | [optional] 
**forms** | [**BuiltList&lt;KbWordCountFormsInner&gt;**](KbWordCountFormsInner.md) | The word with what is joined to it (`LR3`, `LR3-40 (M)`), the most frequent first. | 
**more** | **int** | Forms not listed. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


