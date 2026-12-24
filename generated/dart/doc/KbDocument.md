# chatpanel.model.KbDocument

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | **String** |  | 
**pages** | **int** |  | 
**unread** | **int** | Pages past the reader's limit: in the file, not in the index (gateway 0.199.0+). | [optional] 
**only** | **String** | The pages that were read, when only some were asked for. | [optional] 
**tables** | [**KbDocumentTables**](KbDocumentTables.md) |  | [optional] 
**guides** | [**BuiltList&lt;KbGuide&gt;**](KbGuide.md) |  | [optional] 
**doubts** | **BuiltList&lt;int&gt;** | Pages of a PDF with a table the reader is not sure of. A model on this machine that sees is shown them when one can answer, in the background, and the document is read again with both readings: a table is laid out as the model saw it only where every figure is printed on the page. Who that model is: knowledge.setSight. | [optional] 
**offPicture** | **BuiltList&lt;int&gt;** | Pages whose words were read off a picture: a scan, or a page whose text layer is not words. | [optional] 
**seenPages** | [**BuiltList&lt;KbDocumentSeenPagesInner&gt;**](KbDocumentSeenPagesInner.md) | Of them, those written out by the model the base names. | [optional] 
**pictures** | [**KbDocumentPictures**](KbDocumentPictures.md) |  | [optional] 
**chunks** | **int** | Passages. | 
**type** | **String** |  | [optional] 
**source_** | [**KbDocumentSource**](KbDocumentSource.md) |  | [optional] 
**addedAt** | **int** |  | [optional] 
**work** | **String** | What it is a version of. | [optional] 
**checkedAt** | **int** | When the same content was last added again. | [optional] 
**validFrom** | [**Date**](Date.md) |  | [optional] 
**validTo** | [**Date**](Date.md) | The first day it no longer holds. | [optional] 
**tags** | **BuiltList&lt;String&gt;** | The caller's own words for what it is — what `filters.tags`, a policy and `prefer` go by (gateway 0.207.0+). | [optional] 
**proposed** | **bool** | Published, not adopted: it holds on no day (gateway 0.207.0+). | [optional] 
**basis** | **String** | What its dates rest on (gateway 0.207.0+). | [optional] 
**official** | **String** | Where it is published. | [optional] 
**excluded** | **bool** |  | [optional] 
**standing** | [**KbStanding**](KbStanding.md) |  | [optional] 
**past** | **bool** | Another version holds now, or it has ended: kept, and left out of a search that does not ask for it. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


