# chatpanel.model.KbMark

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**docs** | **BuiltList&lt;String&gt;** |  | [optional] 
**urls** | **BuiltList&lt;String&gt;** | Every version of what is published there. | [optional] 
**withTag** | **String** |  | [optional] 
**tags** | **BuiltList&lt;String&gt;** |  | [optional] 
**addTags** | **BuiltList&lt;String&gt;** |  | [optional] 
**removeTags** | **BuiltList&lt;String&gt;** |  | [optional] 
**validFrom** | [**Date**](Date.md) |  | [optional] 
**validTo** | [**Date**](Date.md) |  | [optional] 
**basis** | **String** | What the dates rest on. | [optional] 
**proposed** | **bool** | Published, not adopted: it holds on no day. | [optional] 
**excluded** | **bool** | Kept, and never read. | [optional] 
**official** | **String** | Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused. | [optional] 
**why** | **String** | Why it is excluded. | [optional] 
**guides** | [**BuiltList&lt;KbGuideMark&gt;**](KbGuideMark.md) | Pages that say where the rest is, beyond those found; or one found that is none (`off`). Replaces what was said before. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


