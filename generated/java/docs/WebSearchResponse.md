

# WebSearchResponse


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**results** | [**List&lt;WebSearchResult&gt;**](WebSearchResult.md) |  |  |
|**answers** | **List&lt;String&gt;** | SearXNG&#39;s direct answers, when it had any. |  [optional] |
|**suggestions** | **List&lt;String&gt;** |  |  [optional] |
|**engines** | **List&lt;String&gt;** | What was actually asked. |  [optional] |
|**unresponsive** | **List&lt;String&gt;** | SearXNG engines that did not answer. |  [optional] |
|**redacted** | **Boolean** | Layer-1 redaction removed something from the query. |  [optional] |
|**query** | **String** | The query as sent, when &#x60;redacted&#x60;. |  [optional] |
|**provider** | **String** |  |  |
|**ms** | **BigDecimal** |  |  |
|**trail** | [**SearchTrail**](SearchTrail.md) |  |  [optional] |
|**fanout** | [**WebSearchResponseFanout**](WebSearchResponseFanout.md) |  |  [optional] |
|**page** | [**WebSearchResponsePage**](WebSearchResponsePage.md) |  |  [optional] |
|**lead** | **String** | A researched search (&#x60;deep&#x60;, gateway 0.245.0+): how many searches were run and pages read, and how the sources are to be treated — the gateway&#39;s own words, for a caller to put OUTSIDE whatever it marks as page text. |  [optional] |
|**compare** | **String** | A researched search: one line per figure that more than one source states, and per figure that differs between sources, each with its source&#39;s rank. Absent when there is nothing to compare. Since gateway 0.245.0. |  [optional] |
|**inquiry** | [**WebSearchInquiry**](WebSearchInquiry.md) | Present on a researched search (&#x60;deep&#x60;) only. Since gateway 0.245.0. |  [optional] |



