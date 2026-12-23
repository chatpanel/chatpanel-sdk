# ChatPanel.Sdk.Model.WebSearchResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Results** | [**List&lt;WebSearchResult&gt;**](WebSearchResult.md) |  | 
**Provider** | **string** |  | 
**Ms** | **decimal** |  | 
**Answers** | **List&lt;string&gt;** | SearXNG&#39;s direct answers, when it had any. | [optional] 
**Suggestions** | **List&lt;string&gt;** |  | [optional] 
**Engines** | **List&lt;string&gt;** | What was actually asked. | [optional] 
**Unresponsive** | **List&lt;string&gt;** | SearXNG engines that did not answer. | [optional] 
**Redacted** | **bool** | Layer-1 redaction removed something from the query. | [optional] 
**Query** | **string** | The query as sent, when &#x60;redacted&#x60;. | [optional] 
**Trail** | [**SearchTrail**](SearchTrail.md) |  | [optional] 
**Fanout** | [**WebSearchResponseFanout**](WebSearchResponseFanout.md) |  | [optional] 
**Page** | [**WebSearchResponsePage**](WebSearchResponsePage.md) |  | [optional] 
**Lead** | **string** | A researched search (&#x60;deep&#x60;, gateway 0.245.0+): how many searches were run and pages read, and how the sources are to be treated — the gateway&#39;s own words, for a caller to put OUTSIDE whatever it marks as page text. | [optional] 
**Compare** | **string** | A researched search: one line per figure that more than one source states, and per figure that differs between sources, each with its source&#39;s rank. Absent when there is nothing to compare. Since gateway 0.245.0. | [optional] 
**Inquiry** | [**WebSearchInquiry**](WebSearchInquiry.md) | Present on a researched search (&#x60;deep&#x60;) only. Since gateway 0.245.0. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

