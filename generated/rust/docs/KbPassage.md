# KbPassage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | `<doc>#<n>`, or `note:<id>`. | 
**doc** | Option<**String**> |  | [optional]
**title** | Option<**String**> |  | [optional]
**kind** | Option<**Kind**> |  (enum: text, note) | [optional]
**page** | Option<**i32**> |  | [optional]
**page_end** | Option<**i32**> | Past `page` when one sentence crosses a page break — the passage is the sentence whole. | [optional]
**label** | Option<**String**> | The page number printed on `page` (`'iv'`, `'17'`) — what a reader of the document calls it. Absent when none is printed. | [optional]
**label_end** | Option<**String**> | The printed number of `pageEnd`, when the passage crosses a page break. | [optional]
**section** | Option<**String**> | The heading path, ` › `-joined. | [optional]
**form** | Option<**Form**> | What the passage is: running prose, mostly list items, or a table (a passage of its own, Markdown rows, cut only between rows with the header row repeated). Absent on a note. (enum: prose, list, table) | [optional]
**text** | **String** |  | 
**table** | Option<[**models::KbTable**](KbTable.md)> |  | [optional]
**chars** | Option<**i32**> |  | [optional]
**score** | Option<**f64**> | The fused rank score (RRF) — only its order means anything. | [optional]
**scores** | Option<**std::collections::HashMap<String, f64>**> | Each lane's own score (`text`, `vector`, `rerank`), comparable within one query. | [optional]
**rerank** | Option<**f64**> |  | [optional]
**lanes** | Option<**Vec<Lanes>**> |  (enum: text, vector, graph, notes, rerank) | [optional]
**via** | Option<**Vec<String>**> | For a graph hit: the node(s) it was reached through. | [optional]
**cite** | Option<**String**> | As the model is told to write it: `[report.pdf p.12]`. | [optional]
**tags** | Option<**Vec<String>**> | Its document's. | [optional]
**struck** | Option<**Struck**> | Words a law removes, printed `((like this))`, followed across the passages they were cut into: `all` — nothing in this one is in force (a search puts it after what is, an extraction does not read it); `start` — it begins inside a removal that ends within it. Absent otherwise. (enum: all, start) | [optional]
**r#type** | Option<**String**> | What it is from: a document's type, or `meeting`, `note`, `chat` in the Library. | [optional]
**origin** | Option<**String**> | Of one of the person's records, as a model is told it: `meeting, 2026-11-03`. | [optional]
**date** | Option<**i64**> | Of one of the person's records. | [optional]
**status** | Option<**Status**> | A note's. (enum: proposed, accepted) | [optional]
**same** | Option<**i32**> | How many more passages of the same section say these very words (a caption on every sheet); only the first is returned. | [optional]
**cites** | Option<**Vec<String>**> | A note's passage ids. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


