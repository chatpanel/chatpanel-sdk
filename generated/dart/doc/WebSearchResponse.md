# chatpanel.model.WebSearchResponse

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**results** | [**BuiltList&lt;WebSearchResult&gt;**](WebSearchResult.md) |  | 
**answers** | **BuiltList&lt;String&gt;** | SearXNG's direct answers, when it had any. | [optional] 
**suggestions** | **BuiltList&lt;String&gt;** |  | [optional] 
**engines** | **BuiltList&lt;String&gt;** | What was actually asked. | [optional] 
**unresponsive** | **BuiltList&lt;String&gt;** | SearXNG engines that did not answer. | [optional] 
**redacted** | **bool** | Layer-1 redaction removed something from the query. | [optional] 
**query** | **String** | The query as sent, when `redacted`. | [optional] 
**provider** | **String** |  | 
**ms** | **num** |  | 
**trail** | [**SearchTrail**](SearchTrail.md) |  | [optional] 
**fanout** | [**WebSearchResponseFanout**](WebSearchResponseFanout.md) |  | [optional] 
**page** | [**WebSearchResponsePage**](WebSearchResponsePage.md) |  | [optional] 
**lead** | **String** | A researched search (`deep`, gateway 0.245.0+): how many searches were run and pages read, and how the sources are to be treated — the gateway's own words, for a caller to put OUTSIDE whatever it marks as page text. | [optional] 
**compare** | **String** | A researched search: one line per figure that more than one source states, and per figure that differs between sources, each with its source's rank. Absent when there is nothing to compare. Since gateway 0.245.0. | [optional] 
**inquiry** | [**WebSearchInquiry**](WebSearchInquiry.md) | Present on a researched search (`deep`) only. Since gateway 0.245.0. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


