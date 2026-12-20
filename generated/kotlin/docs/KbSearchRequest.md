
# KbSearchRequest

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **query** | **kotlin.String** |  |  |
| **limit** | **kotlin.Int** |  |  [optional] |
| **hops** | **kotlin.Int** | Graph expansion of the best hits; 0 &#x3D; off. |  [optional] |
| **docs** | **kotlin.collections.List&lt;kotlin.String&gt;** | Only these documents. |  [optional] |
| **queries** | **kotlin.collections.List&lt;kotlin.String&gt;** | The caller&#39;s own phrasings, searched too. |  [optional] |
| **rerank** | **kotlin.Boolean** | &#x60;false&#x60;: skip the reranker. |  [optional] |
| **tables** | **kotlin.Boolean** | Give each table passage its &#x60;table&#x60;, cell by cell, to draw it. &#x60;GET …/passages/{pid}&#x60; always has it. |  [optional] |
| **count** | **kotlin.collections.List&lt;kotlin.String&gt;** | Words to count in every passage, not only the best. One with a capital or a figure is matched as written, any other in either case. |  [optional] |
| **budgetMs** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **filters** | [**KbFilters**](KbFilters.md) |  |  [optional] |
| **prefer** | [**kotlin.collections.List&lt;KbPreferGroup&gt;**](KbPreferGroup.md) | The order of authority, over the base&#39;s own: each step down costs a passage a few places. |  [optional] |
| **exclude** | **kotlin.collections.List&lt;kotlin.String&gt;** | Record ids never to answer with (&#x60;chat:…&#x60;) — the conversation that is asking. |  [optional] |



