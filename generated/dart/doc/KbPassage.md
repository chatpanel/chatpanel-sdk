# chatpanel.model.KbPassage

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | `<doc>#<n>`, or `note:<id>`. | 
**doc** | **String** |  | [optional] 
**title** | **String** |  | [optional] 
**kind** | **String** |  | [optional] 
**page** | **int** |  | [optional] 
**pageEnd** | **int** | Past `page` when one sentence crosses a page break — the passage is the sentence whole. | [optional] 
**label** | **String** | The page number printed on `page` (`'iv'`, `'17'`) — what a reader of the document calls it. Absent when none is printed. | [optional] 
**labelEnd** | **String** | The printed number of `pageEnd`, when the passage crosses a page break. | [optional] 
**section** | **String** | The heading path, ` › `-joined. | [optional] 
**form** | **String** | What the passage is: running prose, mostly list items, or a table (a passage of its own, Markdown rows, cut only between rows with the header row repeated). Absent on a note. | [optional] 
**text** | **String** |  | 
**table** | [**KbTable**](KbTable.md) |  | [optional] 
**chars** | **int** |  | [optional] 
**score** | **num** | The fused rank score (RRF) — only its order means anything. | [optional] 
**scores** | **BuiltMap&lt;String, num&gt;** | Each lane's own score (`text`, `vector`, `rerank`), comparable within one query. | [optional] 
**rerank** | **num** |  | [optional] 
**lanes** | **BuiltList&lt;String&gt;** |  | [optional] 
**via** | **BuiltList&lt;String&gt;** | For a graph hit: the node(s) it was reached through. | [optional] 
**cite** | **String** | As the model is told to write it: `[report.pdf p.12]`. | [optional] 
**tags** | **BuiltList&lt;String&gt;** | Its document's. | [optional] 
**struck** | **String** | Words a law removes, printed `((like this))`, followed across the passages they were cut into: `all` — nothing in this one is in force (a search puts it after what is, an extraction does not read it); `start` — it begins inside a removal that ends within it. Absent otherwise. | [optional] 
**type** | **String** | What it is from: a document's type, or `meeting`, `note`, `chat` in the Library. | [optional] 
**origin** | **String** | Of one of the person's records, as a model is told it: `meeting, 2026-11-03`. | [optional] 
**date** | **int** | Of one of the person's records. | [optional] 
**status** | **String** | A note's. | [optional] 
**same** | **int** | How many more passages of the same section say these very words (a caption on every sheet); only the first is returned. | [optional] 
**cites** | **BuiltList&lt;String&gt;** | A note's passage ids. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


