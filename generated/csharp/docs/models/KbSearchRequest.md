# ChatPanel.Sdk.Model.KbSearchRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Query** | **string** |  | 
**Limit** | **int** |  | [optional] [default to 10]
**Hops** | **int** | Graph expansion of the best hits; 0 &#x3D; off. | [optional] [default to 1]
**Docs** | **List&lt;string&gt;** | Only these documents. | [optional] 
**Queries** | **List&lt;string&gt;** | The caller&#39;s own phrasings, searched too (a gateway before 0.259.0 reads the first 6). | [optional] 
**About** | **List&lt;string&gt;** | Only passages that name one of these - a model, a plan, a part number - by itself, in a range (&#x60;C-4 through C-9&#x60;) or as its family. | [optional] 
**Rerank** | **bool** | &#x60;false&#x60;: skip the reranker. | [optional] [default to true]
**Tables** | **bool** | Give each table passage its &#x60;table&#x60;, cell by cell, to draw it. &#x60;GET …/passages/{pid}&#x60; always has it. | [optional] [default to false]
**Count** | **List&lt;string&gt;** | Words to count in every passage, not only the best. One with a capital or a figure is matched as written, any other in either case. | [optional] 
**BudgetMs** | **decimal** |  | [optional] 
**Filters** | [**KbFilters**](KbFilters.md) |  | [optional] 
**Prefer** | [**List&lt;KbPreferGroup&gt;**](KbPreferGroup.md) | The order of authority, over the base&#39;s own: each step down costs a passage a few places. | [optional] 
**Exclude** | **List&lt;string&gt;** | Record ids never to answer with (&#x60;chat:…&#x60;) — the conversation that is asking. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

