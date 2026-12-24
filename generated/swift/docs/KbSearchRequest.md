# KbSearchRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**query** | **String** |  | 
**limit** | **Int** |  | [optional] [default to 10]
**hops** | **Int** | Graph expansion of the best hits; 0 &#x3D; off. | [optional] [default to 1]
**docs** | **[String]** | Only these documents. | [optional] 
**queries** | **[String]** | The caller&#39;s own phrasings, searched too (a gateway before 0.259.0 reads the first 6). | [optional] 
**about** | **[String]** | Only passages that name one of these - a model, a plan, a part number - by itself, in a range (&#x60;C-4 through C-9&#x60;) or as its family. | [optional] 
**rerank** | **Bool** | &#x60;false&#x60;: skip the reranker. | [optional] [default to true]
**tables** | **Bool** | Give each table passage its &#x60;table&#x60;, cell by cell, to draw it. &#x60;GET …/passages/{pid}&#x60; always has it. | [optional] [default to false]
**count** | **[String]** | Words to count in every passage, not only the best. One with a capital or a figure is matched as written, any other in either case. | [optional] 
**budgetMs** | **Double** |  | [optional] 
**filters** | [**KbFilters**](KbFilters.md) |  | [optional] 
**prefer** | [KbPreferGroup] | The order of authority, over the base&#39;s own: each step down costs a passage a few places. | [optional] 
**exclude** | **[String]** | Record ids never to answer with (&#x60;chat:…&#x60;) — the conversation that is asking. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


