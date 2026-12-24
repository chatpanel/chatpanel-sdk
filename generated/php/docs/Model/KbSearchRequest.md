# KbSearchRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**query** | **string** |  |
**limit** | **int** |  | [optional] [default to 10]
**hops** | **int** | Graph expansion of the best hits; 0 &#x3D; off. | [optional] [default to 1]
**docs** | **string[]** | Only these documents. | [optional]
**queries** | **string[]** | The caller&#39;s own phrasings, searched too (a gateway before 0.259.0 reads the first 6). | [optional]
**about** | **string[]** | Only passages that name one of these - a model, a plan, a part number - by itself, in a range (&#x60;C-4 through C-9&#x60;) or as its family. | [optional]
**rerank** | **bool** | &#x60;false&#x60;: skip the reranker. | [optional] [default to true]
**tables** | **bool** | Give each table passage its &#x60;table&#x60;, cell by cell, to draw it. &#x60;GET …/passages/{pid}&#x60; always has it. | [optional] [default to false]
**count** | **string[]** | Words to count in every passage, not only the best. One with a capital or a figure is matched as written, any other in either case. | [optional]
**budget_ms** | **float** |  | [optional]
**filters** | [**\ChatPanelSdk\Model\KbFilters**](KbFilters.md) |  | [optional]
**prefer** | [**\ChatPanelSdk\Model\KbPreferGroup[]**](KbPreferGroup.md) | The order of authority, over the base&#39;s own: each step down costs a passage a few places. | [optional]
**exclude** | **string[]** | Record ids never to answer with (&#x60;chat:…&#x60;) — the conversation that is asking. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
