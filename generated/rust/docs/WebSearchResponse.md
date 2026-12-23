# WebSearchResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**results** | [**Vec<models::WebSearchResult>**](WebSearchResult.md) |  | 
**answers** | Option<**Vec<String>**> | SearXNG's direct answers, when it had any. | [optional]
**suggestions** | Option<**Vec<String>**> |  | [optional]
**engines** | Option<**Vec<String>**> | What was actually asked. | [optional]
**unresponsive** | Option<**Vec<String>**> | SearXNG engines that did not answer. | [optional]
**redacted** | Option<**bool**> | Layer-1 redaction removed something from the query. | [optional]
**query** | Option<**String**> | The query as sent, when `redacted`. | [optional]
**provider** | **String** |  | 
**ms** | **f64** |  | 
**trail** | Option<[**models::SearchTrail**](SearchTrail.md)> |  | [optional]
**fanout** | Option<[**models::WebSearchResponseFanout**](WebSearchResponseFanout.md)> |  | [optional]
**page** | Option<[**models::WebSearchResponsePage**](WebSearchResponsePage.md)> |  | [optional]
**lead** | Option<**String**> | A researched search (`deep`, gateway 0.245.0+): how many searches were run and pages read, and how the sources are to be treated — the gateway's own words, for a caller to put OUTSIDE whatever it marks as page text. | [optional]
**compare** | Option<**String**> | A researched search: one line per figure that more than one source states, and per figure that differs between sources, each with its source's rank. Absent when there is nothing to compare. Since gateway 0.245.0. | [optional]
**inquiry** | Option<[**models::WebSearchInquiry**](WebSearchInquiry.md)> | Present on a researched search (`deep`) only. Since gateway 0.245.0. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


