# WebSearchResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**results** | [**\ChatPanelSdk\Model\WebSearchResult[]**](WebSearchResult.md) |  |
**answers** | **string[]** | SearXNG&#39;s direct answers, when it had any. | [optional]
**suggestions** | **string[]** |  | [optional]
**engines** | **string[]** | What was actually asked. | [optional]
**unresponsive** | **string[]** | SearXNG engines that did not answer. | [optional]
**redacted** | **bool** | Layer-1 redaction removed something from the query. | [optional]
**query** | **string** | The query as sent, when &#x60;redacted&#x60;. | [optional]
**provider** | **string** |  |
**ms** | **float** |  |
**trail** | [**\ChatPanelSdk\Model\SearchTrail**](SearchTrail.md) |  | [optional]
**fanout** | [**\ChatPanelSdk\Model\WebSearchResponseFanout**](WebSearchResponseFanout.md) |  | [optional]
**page** | [**\ChatPanelSdk\Model\WebSearchResponsePage**](WebSearchResponsePage.md) |  | [optional]
**lead** | **string** | A researched search (&#x60;deep&#x60;, gateway 0.245.0+): how many searches were run and pages read, and how the sources are to be treated — the gateway&#39;s own words, for a caller to put OUTSIDE whatever it marks as page text. | [optional]
**compare** | **string** | A researched search: one line per figure that more than one source states, and per figure that differs between sources, each with its source&#39;s rank. Absent when there is nothing to compare. Since gateway 0.245.0. | [optional]
**inquiry** | [**\ChatPanelSdk\Model\WebSearchInquiry**](WebSearchInquiry.md) | Present on a researched search (&#x60;deep&#x60;) only. Since gateway 0.245.0. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
