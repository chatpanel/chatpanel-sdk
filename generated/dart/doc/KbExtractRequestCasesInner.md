# chatpanel.model.KbExtractRequestCasesInner

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**names** | **BuiltList&lt;String&gt;** | Other ways the documents write it, besides the id. | [optional] 
**places** | **BuiltList&lt;String&gt;** | The parts of the documents that set it out: a chapter's or a section's number (`23.45`), or the words of a heading. It is looked for there, with the other cases of the same place, and a figure for it printed elsewhere does not end the search. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


