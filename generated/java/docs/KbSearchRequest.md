

# KbSearchRequest


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**query** | **String** |  |  |
|**limit** | **Integer** |  |  [optional] |
|**hops** | **Integer** | Graph expansion of the best hits; 0 &#x3D; off. |  [optional] |
|**docs** | **List&lt;String&gt;** | Only these documents. |  [optional] |
|**queries** | **List&lt;String&gt;** | The caller&#39;s own phrasings, searched too (a gateway before 0.259.0 reads the first 6). |  [optional] |
|**about** | **List&lt;String&gt;** | Only passages that name one of these - a model, a plan, a part number - by itself, in a range (&#x60;C-4 through C-9&#x60;) or as its family. |  [optional] |
|**rerank** | **Boolean** | &#x60;false&#x60;: skip the reranker. |  [optional] |
|**tables** | **Boolean** | Give each table passage its &#x60;table&#x60;, cell by cell, to draw it. &#x60;GET …/passages/{pid}&#x60; always has it. |  [optional] |
|**count** | **List&lt;String&gt;** | Words to count in every passage, not only the best. One with a capital or a figure is matched as written, any other in either case. |  [optional] |
|**budgetMs** | **BigDecimal** |  |  [optional] |
|**filters** | [**KbFilters**](KbFilters.md) |  |  [optional] |
|**prefer** | [**List&lt;KbPreferGroup&gt;**](KbPreferGroup.md) | The order of authority, over the base&#39;s own: each step down costs a passage a few places. |  [optional] |
|**exclude** | **List&lt;String&gt;** | Record ids never to answer with (&#x60;chat:…&#x60;) — the conversation that is asking. |  [optional] |



