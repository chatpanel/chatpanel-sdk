# chatpanel.api.HistoryApi

## Load the API package
```dart
import 'package:chatpanel/api.dart';
```

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**historyFacets**](HistoryApi.md#historyfacets) | **GET** /v1/history/facets | One meeting, chat or note&#39;s facets and its guide.
[**historyGet**](HistoryApi.md#historyget) | **GET** /v1/history/get | One full warm record, optionally paged by characters.
[**historyIndexSweep**](HistoryApi.md#historyindexsweep) | **POST** /v1/index/sweep | Find (and with &#x60;apply&#x60;, remove) index entries whose source is gone.
[**historyIngest**](HistoryApi.md#historyingest) | **POST** /v1/history/ingest | Push flattened (lossy) records into the warm index.
[**historyLinks**](HistoryApi.md#historylinks) | **GET** /v1/history/links | Which records are about the same thing, and the named groups they make.
[**historyList**](HistoryApi.md#historylist) | **GET** /v1/history/list | A page of the warm index — metadata only, no bodies.
[**historyPutRecords**](HistoryApi.md#historyputrecords) | **PUT** /v1/history/records | Push whole records; the gateway derives the searchable text itself.
[**historyRecords**](HistoryApi.md#historyrecords) | **GET** /v1/history/records | WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.
[**historyRelated**](HistoryApi.md#historyrelated) | **GET** /v1/history/related | The records about the same thing as one record, then leads.
[**historyResearch**](HistoryApi.md#historyresearch) | **POST** /v1/research | A question about the person&#39;s own data, researched over the whole store.
[**historySearch**](HistoryApi.md#historysearch) | **POST** /v1/history/search | One keyword query over the warm index.
[**historySmartSearch**](HistoryApi.md#historysmartsearch) | **POST** /v1/history/smart-search | Several phrasings at once, rank-fused; briefs lead.
[**historyStatus**](HistoryApi.md#historystatus) | **GET** /v1/history/status | Size and freshness of the warm index (and the lossless tier from 0.10.0).
[**historyStream**](HistoryApi.md#historystream) | **GET** /v1/history/stream | Live record changes — &#x60;hello&#x60; once, then a &#x60;records&#x60; event per change.


# **historyFacets**
> HistoryFacets200Response historyFacets(id)

One meeting, chat or note's facets and its guide.

Read from the record itself, by rule (no model): who spoke and how much, what each line does (decides, takes on, asks, leaves unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern), what it carries, its topics — and the guide built from them: what was decided, what is owed by whom, what was disputed, the questions left open, who led each part, the longest back-and-forths, counted facets whose values select the record's lines. Every line names its unit indices. A personal read, gated as every history read is. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getHistoryApi();
final String id = id_example; // String | 

try {
    final response = api.historyFacets(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historyFacets: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**HistoryFacets200Response**](HistoryFacets200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyGet**
> HistoryGet200Response historyGet(id, maxChars, offset)

One full warm record, optionally paged by characters.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getHistoryApi();
final String id = id_example; // String | 
final int maxChars = 56; // int | Page a long transcript instead of pulling it all.
final int offset = 56; // int | 

try {
    final response = api.historyGet(id, maxChars, offset);
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historyGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **maxChars** | **int**| Page a long transcript instead of pulling it all. | [optional] 
 **offset** | **int**|  | [optional] [default to 0]

### Return type

[**HistoryGet200Response**](HistoryGet200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyIndexSweep**
> HistoryIndexSweep200Response historyIndexSweep(historyIndexSweepRequest)

Find (and with `apply`, remove) index entries whose source is gone.

When a source is deleted (a chat, note, meeting or brief; a knowledge base or one of its documents), every index built from it goes with it. This sweep finds what an older build left behind, by the shared rule (events source-purge.js): a search entry, an earlier note version or a title kept for a record the library holds as a tombstone; a binder member that is a tombstone; a base's passages, vectors and proposed notes of a document it no longer holds; a base folder that is only the sync state of a bucket source no longer configured; the audio kept of a meeting that is a tombstone (0.238.0+, `kept-audio`). Entries whose source is merely not here (not synced yet, pushed to the flat index only) are counted under `ambiguous` and never removed. A dry run unless `apply` is true. Never removes a source and never reads a backup. Counts only — no id, title or text. The owner on this computer only. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getHistoryApi();
final HistoryIndexSweepRequest historyIndexSweepRequest = ; // HistoryIndexSweepRequest | 

try {
    final response = api.historyIndexSweep(historyIndexSweepRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historyIndexSweep: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **historyIndexSweepRequest** | [**HistoryIndexSweepRequest**](HistoryIndexSweepRequest.md)|  | [optional] 

### Return type

[**HistoryIndexSweep200Response**](HistoryIndexSweep200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyIngest**
> HistoryIngest200Response historyIngest(ingestRequest)

Push flattened (lossy) records into the warm index.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getHistoryApi();
final IngestRequest ingestRequest = ; // IngestRequest | 

try {
    final response = api.historyIngest(ingestRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historyIngest: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ingestRequest** | [**IngestRequest**](IngestRequest.md)|  | 

### Return type

[**HistoryIngest200Response**](HistoryIngest200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyLinks**
> HistoryLinks200Response historyLinks(kind)

Which records are about the same thing, and the named groups they make.

The library's links, worked out here once for every client from the records themselves; nothing is sent anywhere. Each link once, with its strength; each group — three records or more, nearly all joined with each other — under a topic that fits every one of them (a group nothing names is left out: its records keep their links). Record ids and group names only, never a title or text. `ready: false` until the first run over the library has ended. A deleted record leaves no link and no place in a group. A personal read, gated as every history read is. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getHistoryApi();
final String kind = kind_example; // String | Links and groups among records of one kind; all kinds when absent.

try {
    final response = api.historyLinks(kind);
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historyLinks: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kind** | **String**| Links and groups among records of one kind; all kinds when absent. | [optional] 

### Return type

[**HistoryLinks200Response**](HistoryLinks200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyList**
> HistoryPage historyList(limit, offset, type)

A page of the warm index — metadata only, no bodies.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getHistoryApi();
final int limit = 56; // int | 
final int offset = 56; // int | 
final RecordType type = ; // RecordType | 

try {
    final response = api.historyList(limit, offset, type);
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historyList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**|  | [optional] [default to 50]
 **offset** | **int**|  | [optional] [default to 0]
 **type** | [**RecordType**](.md)|  | [optional] 

### Return type

[**HistoryPage**](HistoryPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyPutRecords**
> PutRecordsResponse historyPutRecords(putRecordsRequest)

Push whole records; the gateway derives the searchable text itself.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getHistoryApi();
final PutRecordsRequest putRecordsRequest = ; // PutRecordsRequest | 

try {
    final response = api.historyPutRecords(putRecordsRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historyPutRecords: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **putRecordsRequest** | [**PutRecordsRequest**](PutRecordsRequest.md)|  | 

### Return type

[**PutRecordsResponse**](PutRecordsResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyRecords**
> RecordsPage historyRecords(since, cursor, limit, kind, bytes, afterRev)

WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.

The lossless tier. A gateway without the SQLite store answers 501.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getHistoryApi();
final int since = 789; // int | A stamp (ms since epoch) from a previous page's `newest`.
final String cursor = cursor_example; // String | Opaque; from the previous page.
final int limit = 56; // int | 
final String kind = kind_example; // String | 
final int bytes = 56; // int | Caps the page by the records' stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 = no cap.
final int afterRev = 789; // int | Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. `next` is then the last revision served, and `rev` the newest there is.

try {
    final response = api.historyRecords(since, cursor, limit, kind, bytes, afterRev);
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historyRecords: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **since** | **int**| A stamp (ms since epoch) from a previous page's `newest`. | [optional] [default to 0]
 **cursor** | **String**| Opaque; from the previous page. | [optional] 
 **limit** | **int**|  | [optional] [default to 200]
 **kind** | **String**|  | [optional] 
 **bytes** | **int**| Caps the page by the records' stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 = no cap. | [optional] [default to 0]
 **afterRev** | **int**| Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. `next` is then the last revision served, and `rev` the newest there is. | [optional] 

### Return type

[**RecordsPage**](RecordsPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyRelated**
> HistoryRelated200Response historyRelated(id, limit)

The records about the same thing as one record, then leads.

First the records the library's links join it to (`joined: true`, gateway 0.246.0) — judged over their words, their nearness in time and, with the on-device embedding model, their meaning. Then, up to `limit`, records that only share its words and may be another matter (`joined: false`). A list a person reads shows the joined ones. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getHistoryApi();
final String id = id_example; // String | 
final int limit = 56; // int | 

try {
    final response = api.historyRelated(id, limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historyRelated: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **limit** | **int**|  | [optional] [default to 5]

### Return type

[**HistoryRelated200Response**](HistoryRelated200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyResearch**
> ResearchResponse historyResearch(researchRequest)

A question about the person's own data, researched over the whole store.

The shared bounded loop over the warm store: the question is framed (kind of record, people named, dates, the latest or the first, a count, counts per person or per month/week/day), every matching record is queried — sorted by date when it asks for the last one, counted when it asks how many — the top records are read in full, and the result carries what was searched, found and read, plus `attachment`: one block to hand a model, with record ids to cite. Pass `next` back as `previous` to continue the question (\"no, even later\", \"what was it about\"). Open like the other history reads; naming a `model` (to condense long records and check the evidence) runs a model on the caller's behalf and needs the gateway token. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getHistoryApi();
final ResearchRequest researchRequest = ; // ResearchRequest | 

try {
    final response = api.historyResearch(researchRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historyResearch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **researchRequest** | [**ResearchRequest**](ResearchRequest.md)|  | 

### Return type

[**ResearchResponse**](ResearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historySearch**
> SearchResponse historySearch(searchRequest)

One keyword query over the warm index.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getHistoryApi();
final SearchRequest searchRequest = ; // SearchRequest | 

try {
    final response = api.historySearch(searchRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historySearch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **searchRequest** | [**SearchRequest**](SearchRequest.md)|  | 

### Return type

[**SearchResponse**](SearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historySmartSearch**
> SmartSearchResponse historySmartSearch(smartSearchRequest)

Several phrasings at once, rank-fused; briefs lead.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getHistoryApi();
final SmartSearchRequest smartSearchRequest = ; // SmartSearchRequest | 

try {
    final response = api.historySmartSearch(smartSearchRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historySmartSearch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **smartSearchRequest** | [**SmartSearchRequest**](SmartSearchRequest.md)|  | 

### Return type

[**SmartSearchResponse**](SmartSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyStatus**
> HistoryStatus historyStatus()

Size and freshness of the warm index (and the lossless tier from 0.10.0).

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getHistoryApi();

try {
    final response = api.historyStatus();
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historyStatus: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**HistoryStatus**](HistoryStatus.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyStream**
> String historyStream()

Live record changes — `hello` once, then a `records` event per change.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getHistoryApi();

try {
    final response = api.historyStream();
    print(response);
} on DioException catch (e) {
    print('Exception when calling HistoryApi->historyStream: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**String**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/event-stream, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

