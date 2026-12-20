
# KbPassage

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** | &#x60;&lt;doc&gt;#&lt;n&gt;&#x60;, or &#x60;note:&lt;id&gt;&#x60;. |  |
| **text** | **kotlin.String** |  |  |
| **doc** | **kotlin.String** |  |  [optional] |
| **title** | **kotlin.String** |  |  [optional] |
| **kind** | [**inline**](#Kind) |  |  [optional] |
| **page** | **kotlin.Int** |  |  [optional] |
| **pageEnd** | **kotlin.Int** | Past &#x60;page&#x60; when one sentence crosses a page break — the passage is the sentence whole. |  [optional] |
| **label** | **kotlin.String** | The page number printed on &#x60;page&#x60; (&#x60;&#39;iv&#39;&#x60;, &#x60;&#39;17&#39;&#x60;) — what a reader of the document calls it. Absent when none is printed. |  [optional] |
| **labelEnd** | **kotlin.String** | The printed number of &#x60;pageEnd&#x60;, when the passage crosses a page break. |  [optional] |
| **section** | **kotlin.String** | The heading path, &#x60; › &#x60;-joined. |  [optional] |
| **form** | [**inline**](#Form) | What the passage is: running prose, mostly list items, or a table (a passage of its own, Markdown rows, cut only between rows with the header row repeated). Absent on a note. |  [optional] |
| **table** | [**KbTable**](KbTable.md) |  |  [optional] |
| **chars** | **kotlin.Int** |  |  [optional] |
| **score** | [**java.math.BigDecimal**](java.math.BigDecimal.md) | The fused rank score (RRF) — only its order means anything. |  [optional] |
| **scores** | [**kotlin.collections.Map&lt;kotlin.String, java.math.BigDecimal&gt;**](java.math.BigDecimal.md) | Each lane&#39;s own score (&#x60;text&#x60;, &#x60;vector&#x60;, &#x60;rerank&#x60;), comparable within one query. |  [optional] |
| **rerank** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **lanes** | [**inline**](#kotlin.collections.List&lt;Lanes&gt;) |  |  [optional] |
| **via** | **kotlin.collections.List&lt;kotlin.String&gt;** | For a graph hit: the node(s) it was reached through. |  [optional] |
| **cite** | **kotlin.String** | As the model is told to write it: &#x60;[report.pdf p.12]&#x60;. |  [optional] |
| **tags** | **kotlin.collections.List&lt;kotlin.String&gt;** | Its document&#39;s. |  [optional] |
| **struck** | [**inline**](#Struck) | Words a law removes, printed &#x60;((like this))&#x60;, followed across the passages they were cut into: &#x60;all&#x60; — nothing in this one is in force (a search puts it after what is, an extraction does not read it); &#x60;start&#x60; — it begins inside a removal that ends within it. Absent otherwise. |  [optional] |
| **type** | **kotlin.String** | What it is from: a document&#39;s type, or &#x60;meeting&#x60;, &#x60;note&#x60;, &#x60;chat&#x60; in the Library. |  [optional] |
| **origin** | **kotlin.String** | Of one of the person&#39;s records, as a model is told it: &#x60;meeting, 2026-11-03&#x60;. |  [optional] |
| **date** | **kotlin.Long** | Of one of the person&#39;s records. |  [optional] |
| **status** | [**inline**](#Status) | A note&#39;s. |  [optional] |
| **same** | **kotlin.Int** | How many more passages of the same section say these very words (a caption on every sheet); only the first is returned. |  [optional] |
| **cites** | **kotlin.collections.List&lt;kotlin.String&gt;** | A note&#39;s passage ids. |  [optional] |


<a id="Kind"></a>
## Enum: kind
| Name | Value |
| ---- | ----- |
| kind | text, note |


<a id="Form"></a>
## Enum: form
| Name | Value |
| ---- | ----- |
| form | prose, list, table |


<a id="kotlin.collections.List<Lanes>"></a>
## Enum: lanes
| Name | Value |
| ---- | ----- |
| lanes | text, vector, graph, notes, rerank |


<a id="Struck"></a>
## Enum: struck
| Name | Value |
| ---- | ----- |
| struck | all, start |


<a id="Status"></a>
## Enum: status
| Name | Value |
| ---- | ----- |
| status | proposed, accepted |



