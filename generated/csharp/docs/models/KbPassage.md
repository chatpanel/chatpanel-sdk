# ChatPanel.Sdk.Model.KbPassage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | &#x60;&lt;doc&gt;#&lt;n&gt;&#x60;, or &#x60;note:&lt;id&gt;&#x60;. | 
**Text** | **string** |  | 
**Doc** | **string** |  | [optional] 
**Title** | **string** |  | [optional] 
**Kind** | **string** |  | [optional] 
**Page** | **int** |  | [optional] 
**PageEnd** | **int** | Past &#x60;page&#x60; when one sentence crosses a page break — the passage is the sentence whole. | [optional] 
**Label** | **string** | The page number printed on &#x60;page&#x60; (&#x60;&#39;iv&#39;&#x60;, &#x60;&#39;17&#39;&#x60;) — what a reader of the document calls it. Absent when none is printed. | [optional] 
**LabelEnd** | **string** | The printed number of &#x60;pageEnd&#x60;, when the passage crosses a page break. | [optional] 
**Section** | **string** | The heading path, &#x60; › &#x60;-joined. | [optional] 
**Form** | **string** | What the passage is: running prose, mostly list items, or a table (a passage of its own, Markdown rows, cut only between rows with the header row repeated). Absent on a note. | [optional] 
**Table** | [**KbTable**](KbTable.md) |  | [optional] 
**Chars** | **int** |  | [optional] 
**Score** | **decimal** | The fused rank score (RRF) — only its order means anything. | [optional] 
**Scores** | **Dictionary&lt;string, decimal&gt;** | Each lane&#39;s own score (&#x60;text&#x60;, &#x60;vector&#x60;, &#x60;rerank&#x60;), comparable within one query. | [optional] 
**Rerank** | **decimal** |  | [optional] 
**Lanes** | **List&lt;KbPassage.LanesEnum&gt;** |  | [optional] 
**Via** | **List&lt;string&gt;** | For a graph hit: the node(s) it was reached through. | [optional] 
**Cite** | **string** | As the model is told to write it: &#x60;[report.pdf p.12]&#x60;. | [optional] 
**Tags** | **List&lt;string&gt;** | Its document&#39;s. | [optional] 
**Struck** | **string** | Words a law removes, printed &#x60;((like this))&#x60;, followed across the passages they were cut into: &#x60;all&#x60; — nothing in this one is in force (a search puts it after what is, an extraction does not read it); &#x60;start&#x60; — it begins inside a removal that ends within it. Absent otherwise. | [optional] 
**Type** | **string** | What it is from: a document&#39;s type, or &#x60;meeting&#x60;, &#x60;note&#x60;, &#x60;chat&#x60; in the Library. | [optional] 
**Origin** | **string** | Of one of the person&#39;s records, as a model is told it: &#x60;meeting, 2026-11-03&#x60;. | [optional] 
**Date** | **long** | Of one of the person&#39;s records. | [optional] 
**Status** | **string** | A note&#39;s. | [optional] 
**Same** | **int** | How many more passages of the same section say these very words (a caption on every sheet); only the first is returned. | [optional] 
**Cites** | **List&lt;string&gt;** | A note&#39;s passage ids. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

