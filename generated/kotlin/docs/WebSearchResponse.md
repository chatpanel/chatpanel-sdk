
# WebSearchResponse

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **results** | [**kotlin.collections.List&lt;WebSearchResult&gt;**](WebSearchResult.md) |  |  |
| **provider** | **kotlin.String** |  |  |
| **ms** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  |
| **answers** | **kotlin.collections.List&lt;kotlin.String&gt;** | SearXNG&#39;s direct answers, when it had any. |  [optional] |
| **suggestions** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **engines** | **kotlin.collections.List&lt;kotlin.String&gt;** | What was actually asked. |  [optional] |
| **unresponsive** | **kotlin.collections.List&lt;kotlin.String&gt;** | SearXNG engines that did not answer. |  [optional] |
| **redacted** | **kotlin.Boolean** | Layer-1 redaction removed something from the query. |  [optional] |
| **query** | **kotlin.String** | The query as sent, when &#x60;redacted&#x60;. |  [optional] |
| **trail** | [**SearchTrail**](SearchTrail.md) |  |  [optional] |
| **fanout** | [**WebSearchResponseFanout**](WebSearchResponseFanout.md) |  |  [optional] |
| **page** | [**WebSearchResponsePage**](WebSearchResponsePage.md) |  |  [optional] |
| **lead** | **kotlin.String** | A researched search (&#x60;deep&#x60;, gateway 0.245.0+): how many searches were run and pages read, and how the sources are to be treated — the gateway&#39;s own words, for a caller to put OUTSIDE whatever it marks as page text. |  [optional] |
| **compare** | **kotlin.String** | A researched search: one line per figure that more than one source states, and per figure that differs between sources, each with its source&#39;s rank. Absent when there is nothing to compare. Since gateway 0.245.0. |  [optional] |
| **inquiry** | [**WebSearchInquiry**](WebSearchInquiry.md) | Present on a researched search (&#x60;deep&#x60;) only. Since gateway 0.245.0. |  [optional] |



