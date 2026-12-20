

# KbPassage


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | &#x60;&lt;doc&gt;#&lt;n&gt;&#x60;, or &#x60;note:&lt;id&gt;&#x60;. |  |
|**doc** | **String** |  |  [optional] |
|**title** | **String** |  |  [optional] |
|**kind** | [**KindEnum**](#KindEnum) |  |  [optional] |
|**page** | **Integer** |  |  [optional] |
|**pageEnd** | **Integer** | Past &#x60;page&#x60; when one sentence crosses a page break — the passage is the sentence whole. |  [optional] |
|**label** | **String** | The page number printed on &#x60;page&#x60; (&#x60;&#39;iv&#39;&#x60;, &#x60;&#39;17&#39;&#x60;) — what a reader of the document calls it. Absent when none is printed. |  [optional] |
|**labelEnd** | **String** | The printed number of &#x60;pageEnd&#x60;, when the passage crosses a page break. |  [optional] |
|**section** | **String** | The heading path, &#x60; › &#x60;-joined. |  [optional] |
|**form** | [**FormEnum**](#FormEnum) | What the passage is: running prose, mostly list items, or a table (a passage of its own, Markdown rows, cut only between rows with the header row repeated). Absent on a note. |  [optional] |
|**text** | **String** |  |  |
|**table** | [**KbTable**](KbTable.md) |  |  [optional] |
|**chars** | **Integer** |  |  [optional] |
|**score** | **BigDecimal** | The fused rank score (RRF) — only its order means anything. |  [optional] |
|**scores** | **Map&lt;String, BigDecimal&gt;** | Each lane&#39;s own score (&#x60;text&#x60;, &#x60;vector&#x60;, &#x60;rerank&#x60;), comparable within one query. |  [optional] |
|**rerank** | **BigDecimal** |  |  [optional] |
|**lanes** | [**List&lt;LanesEnum&gt;**](#List&lt;LanesEnum&gt;) |  |  [optional] |
|**via** | **List&lt;String&gt;** | For a graph hit: the node(s) it was reached through. |  [optional] |
|**cite** | **String** | As the model is told to write it: &#x60;[report.pdf p.12]&#x60;. |  [optional] |
|**tags** | **List&lt;String&gt;** | Its document&#39;s. |  [optional] |
|**struck** | [**StruckEnum**](#StruckEnum) | Words a law removes, printed &#x60;((like this))&#x60;, followed across the passages they were cut into: &#x60;all&#x60; — nothing in this one is in force (a search puts it after what is, an extraction does not read it); &#x60;start&#x60; — it begins inside a removal that ends within it. Absent otherwise. |  [optional] |
|**type** | **String** | What it is from: a document&#39;s type, or &#x60;meeting&#x60;, &#x60;note&#x60;, &#x60;chat&#x60; in the Library. |  [optional] |
|**origin** | **String** | Of one of the person&#39;s records, as a model is told it: &#x60;meeting, 2026-11-03&#x60;. |  [optional] |
|**date** | **Long** | Of one of the person&#39;s records. |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) | A note&#39;s. |  [optional] |
|**same** | **Integer** | How many more passages of the same section say these very words (a caption on every sheet); only the first is returned. |  [optional] |
|**cites** | **List&lt;String&gt;** | A note&#39;s passage ids. |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| TEXT | &quot;text&quot; |
| NOTE | &quot;note&quot; |



## Enum: FormEnum

| Name | Value |
|---- | -----|
| PROSE | &quot;prose&quot; |
| LIST | &quot;list&quot; |
| TABLE | &quot;table&quot; |



## Enum: List&lt;LanesEnum&gt;

| Name | Value |
|---- | -----|
| TEXT | &quot;text&quot; |
| VECTOR | &quot;vector&quot; |
| GRAPH | &quot;graph&quot; |
| NOTES | &quot;notes&quot; |
| RERANK | &quot;rerank&quot; |



## Enum: StruckEnum

| Name | Value |
|---- | -----|
| ALL | &quot;all&quot; |
| START | &quot;start&quot; |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| PROPOSED | &quot;proposed&quot; |
| ACCEPTED | &quot;accepted&quot; |



