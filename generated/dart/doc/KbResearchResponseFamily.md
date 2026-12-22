# chatpanel.model.KbResearchResponseFamily

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**title** | **String** | The tables' title line; empty for a family of columns. | 
**columns** | **String** | The column headings after the first, lower-cased, for a family with no title. | [optional] 
**doc** | **String** |  | 
**k** | **String** | The view key for links into the document, when this gateway signs them. | [optional] 
**tables** | **int** | How many tables of the family were read. | 
**rowsOnly** | **bool** | Only the rows the question names are given (false: every table whole). | 
**groups** | [**BuiltList&lt;KbResearchResponseFamilyGroupsInner&gt;**](KbResearchResponseFamilyGroupsInner.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


