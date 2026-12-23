# ChatPanelSdk\HistoryApi

The user&#39;s searchable history — chats, notes, meetings, briefs.

All URIs are relative to http://127.0.0.1:4320, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**historyFacets()**](HistoryApi.md#historyFacets) | **GET** /v1/history/facets | One meeting, chat or note&#39;s facets and its guide. |
| [**historyGet()**](HistoryApi.md#historyGet) | **GET** /v1/history/get | One full warm record, optionally paged by characters. |
| [**historyIndexSweep()**](HistoryApi.md#historyIndexSweep) | **POST** /v1/index/sweep | Find (and with &#x60;apply&#x60;, remove) index entries whose source is gone. |
| [**historyIngest()**](HistoryApi.md#historyIngest) | **POST** /v1/history/ingest | Push flattened (lossy) records into the warm index. |
| [**historyLinks()**](HistoryApi.md#historyLinks) | **GET** /v1/history/links | Which records are about the same thing, and the named groups they make. |
| [**historyList()**](HistoryApi.md#historyList) | **GET** /v1/history/list | A page of the warm index — metadata only, no bodies. |
| [**historyPutRecords()**](HistoryApi.md#historyPutRecords) | **PUT** /v1/history/records | Push whole records; the gateway derives the searchable text itself. |
| [**historyRecords()**](HistoryApi.md#historyRecords) | **GET** /v1/history/records | WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included. |
| [**historyRelated()**](HistoryApi.md#historyRelated) | **GET** /v1/history/related | The records about the same thing as one record, then leads. |
| [**historyResearch()**](HistoryApi.md#historyResearch) | **POST** /v1/research | A question about the person&#39;s own data, researched over the whole store. |
| [**historySearch()**](HistoryApi.md#historySearch) | **POST** /v1/history/search | One keyword query over the warm index. |
| [**historySmartSearch()**](HistoryApi.md#historySmartSearch) | **POST** /v1/history/smart-search | Several phrasings at once, rank-fused; briefs lead. |
| [**historyStatus()**](HistoryApi.md#historyStatus) | **GET** /v1/history/status | Size and freshness of the warm index (and the lossless tier from 0.10.0). |
| [**historyStream()**](HistoryApi.md#historyStream) | **GET** /v1/history/stream | Live record changes — &#x60;hello&#x60; once, then a &#x60;records&#x60; event per change. |


## `historyFacets()`

```php
historyFacets($id): \ChatPanelSdk\Model\HistoryFacets200Response
```

One meeting, chat or note's facets and its guide.

Read from the record itself, by rule (no model): who spoke and how much, what each line does (decides, takes on, asks, leaves unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern), what it carries, its topics — and the guide built from them: what was decided, what is owed by whom, what was disputed, the questions left open, who led each part, the longest back-and-forths, counted facets whose values select the record's lines. Every line names its unit indices. A personal read, gated as every history read is.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string

try {
    $result = $apiInstance->historyFacets($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historyFacets: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**|  | |

### Return type

[**\ChatPanelSdk\Model\HistoryFacets200Response**](../Model/HistoryFacets200Response.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historyGet()`

```php
historyGet($id, $max_chars, $offset): \ChatPanelSdk\Model\HistoryGet200Response
```

One full warm record, optionally paged by characters.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string
$max_chars = 56; // int | Page a long transcript instead of pulling it all.
$offset = 0; // int

try {
    $result = $apiInstance->historyGet($id, $max_chars, $offset);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historyGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**|  | |
| **max_chars** | **int**| Page a long transcript instead of pulling it all. | [optional] |
| **offset** | **int**|  | [optional] [default to 0] |

### Return type

[**\ChatPanelSdk\Model\HistoryGet200Response**](../Model/HistoryGet200Response.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historyIndexSweep()`

```php
historyIndexSweep($history_index_sweep_request): \ChatPanelSdk\Model\HistoryIndexSweep200Response
```

Find (and with `apply`, remove) index entries whose source is gone.

When a source is deleted (a chat, note, meeting or brief; a knowledge base or one of its documents), every index built from it goes with it. This sweep finds what an older build left behind, by the shared rule (events source-purge.js): a search entry, an earlier note version or a title kept for a record the library holds as a tombstone; a binder member that is a tombstone; a base's passages, vectors and proposed notes of a document it no longer holds; a base folder that is only the sync state of a bucket source no longer configured; the audio kept of a meeting that is a tombstone (0.238.0+, `kept-audio`). Entries whose source is merely not here (not synced yet, pushed to the flat index only) are counted under `ambiguous` and never removed. A dry run unless `apply` is true. Never removes a source and never reads a backup. Counts only — no id, title or text. The owner on this computer only.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: tokenHeader
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKey('X-ChatPanel-Token', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-ChatPanel-Token', 'Bearer');

// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$history_index_sweep_request = new \ChatPanelSdk\Model\HistoryIndexSweepRequest(); // \ChatPanelSdk\Model\HistoryIndexSweepRequest

try {
    $result = $apiInstance->historyIndexSweep($history_index_sweep_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historyIndexSweep: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **history_index_sweep_request** | [**\ChatPanelSdk\Model\HistoryIndexSweepRequest**](../Model/HistoryIndexSweepRequest.md)|  | [optional] |

### Return type

[**\ChatPanelSdk\Model\HistoryIndexSweep200Response**](../Model/HistoryIndexSweep200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historyIngest()`

```php
historyIngest($ingest_request): \ChatPanelSdk\Model\HistoryIngest200Response
```

Push flattened (lossy) records into the warm index.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: tokenHeader
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKey('X-ChatPanel-Token', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-ChatPanel-Token', 'Bearer');

// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$ingest_request = new \ChatPanelSdk\Model\IngestRequest(); // \ChatPanelSdk\Model\IngestRequest

try {
    $result = $apiInstance->historyIngest($ingest_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historyIngest: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **ingest_request** | [**\ChatPanelSdk\Model\IngestRequest**](../Model/IngestRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\HistoryIngest200Response**](../Model/HistoryIngest200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historyLinks()`

```php
historyLinks($kind): \ChatPanelSdk\Model\HistoryLinks200Response
```

Which records are about the same thing, and the named groups they make.

The library's links, worked out here once for every client from the records themselves; nothing is sent anywhere. Each link once, with its strength; each group — three records or more, nearly all joined with each other — under a topic that fits every one of them (a group nothing names is left out: its records keep their links). Record ids and group names only, never a title or text. `ready: false` until the first run over the library has ended. A deleted record leaves no link and no place in a group. A personal read, gated as every history read is.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$kind = 'kind_example'; // string | Links and groups among records of one kind; all kinds when absent.

try {
    $result = $apiInstance->historyLinks($kind);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historyLinks: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **kind** | **string**| Links and groups among records of one kind; all kinds when absent. | [optional] |

### Return type

[**\ChatPanelSdk\Model\HistoryLinks200Response**](../Model/HistoryLinks200Response.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historyList()`

```php
historyList($limit, $offset, $type): \ChatPanelSdk\Model\HistoryPage
```

A page of the warm index — metadata only, no bodies.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$limit = 50; // int
$offset = 0; // int
$type = new \ChatPanelSdk\Model\\ChatPanelSdk\Model\RecordType(); // \ChatPanelSdk\Model\RecordType

try {
    $result = $apiInstance->historyList($limit, $offset, $type);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historyList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **limit** | **int**|  | [optional] [default to 50] |
| **offset** | **int**|  | [optional] [default to 0] |
| **type** | [**\ChatPanelSdk\Model\RecordType**](../Model/.md)|  | [optional] |

### Return type

[**\ChatPanelSdk\Model\HistoryPage**](../Model/HistoryPage.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historyPutRecords()`

```php
historyPutRecords($put_records_request): \ChatPanelSdk\Model\PutRecordsResponse
```

Push whole records; the gateway derives the searchable text itself.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: tokenHeader
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKey('X-ChatPanel-Token', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-ChatPanel-Token', 'Bearer');

// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$put_records_request = new \ChatPanelSdk\Model\PutRecordsRequest(); // \ChatPanelSdk\Model\PutRecordsRequest

try {
    $result = $apiInstance->historyPutRecords($put_records_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historyPutRecords: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **put_records_request** | [**\ChatPanelSdk\Model\PutRecordsRequest**](../Model/PutRecordsRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\PutRecordsResponse**](../Model/PutRecordsResponse.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historyRecords()`

```php
historyRecords($since, $cursor, $limit, $kind, $bytes, $after_rev): \ChatPanelSdk\Model\RecordsPage
```

WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.

The lossless tier. A gateway without the SQLite store answers 501.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$since = 0; // int | A stamp (ms since epoch) from a previous page's `newest`.
$cursor = 'cursor_example'; // string | Opaque; from the previous page.
$limit = 200; // int
$kind = 'kind_example'; // string
$bytes = 0; // int | Caps the page by the records' stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 = no cap.
$after_rev = 56; // int | Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. `next` is then the last revision served, and `rev` the newest there is.

try {
    $result = $apiInstance->historyRecords($since, $cursor, $limit, $kind, $bytes, $after_rev);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historyRecords: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **since** | **int**| A stamp (ms since epoch) from a previous page&#39;s &#x60;newest&#x60;. | [optional] [default to 0] |
| **cursor** | **string**| Opaque; from the previous page. | [optional] |
| **limit** | **int**|  | [optional] [default to 200] |
| **kind** | **string**|  | [optional] |
| **bytes** | **int**| Caps the page by the records&#39; stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 &#x3D; no cap. | [optional] [default to 0] |
| **after_rev** | **int**| Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. &#x60;next&#x60; is then the last revision served, and &#x60;rev&#x60; the newest there is. | [optional] |

### Return type

[**\ChatPanelSdk\Model\RecordsPage**](../Model/RecordsPage.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historyRelated()`

```php
historyRelated($id, $limit): \ChatPanelSdk\Model\HistoryRelated200Response
```

The records about the same thing as one record, then leads.

First the records the library's links join it to (`joined: true`, gateway 0.246.0) — judged over their words, their nearness in time and, with the on-device embedding model, their meaning. Then, up to `limit`, records that only share its words and may be another matter (`joined: false`). A list a person reads shows the joined ones.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string
$limit = 5; // int

try {
    $result = $apiInstance->historyRelated($id, $limit);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historyRelated: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**|  | |
| **limit** | **int**|  | [optional] [default to 5] |

### Return type

[**\ChatPanelSdk\Model\HistoryRelated200Response**](../Model/HistoryRelated200Response.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historyResearch()`

```php
historyResearch($research_request): \ChatPanelSdk\Model\ResearchResponse
```

A question about the person's own data, researched over the whole store.

The shared bounded loop over the warm store: the question is framed (kind of record, people named, dates, the latest or the first, a count, counts per person or per month/week/day), every matching record is queried — sorted by date when it asks for the last one, counted when it asks how many — the top records are read in full, and the result carries what was searched, found and read, plus `attachment`: one block to hand a model, with record ids to cite. Pass `next` back as `previous` to continue the question (\"no, even later\", \"what was it about\"). Open like the other history reads; naming a `model` (to condense long records and check the evidence) runs a model on the caller's behalf and needs the gateway token.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$research_request = new \ChatPanelSdk\Model\ResearchRequest(); // \ChatPanelSdk\Model\ResearchRequest

try {
    $result = $apiInstance->historyResearch($research_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historyResearch: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **research_request** | [**\ChatPanelSdk\Model\ResearchRequest**](../Model/ResearchRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\ResearchResponse**](../Model/ResearchResponse.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historySearch()`

```php
historySearch($search_request): \ChatPanelSdk\Model\SearchResponse
```

One keyword query over the warm index.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$search_request = new \ChatPanelSdk\Model\SearchRequest(); // \ChatPanelSdk\Model\SearchRequest

try {
    $result = $apiInstance->historySearch($search_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historySearch: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **search_request** | [**\ChatPanelSdk\Model\SearchRequest**](../Model/SearchRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\SearchResponse**](../Model/SearchResponse.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historySmartSearch()`

```php
historySmartSearch($smart_search_request): \ChatPanelSdk\Model\SmartSearchResponse
```

Several phrasings at once, rank-fused; briefs lead.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$smart_search_request = new \ChatPanelSdk\Model\SmartSearchRequest(); // \ChatPanelSdk\Model\SmartSearchRequest

try {
    $result = $apiInstance->historySmartSearch($smart_search_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historySmartSearch: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **smart_search_request** | [**\ChatPanelSdk\Model\SmartSearchRequest**](../Model/SmartSearchRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\SmartSearchResponse**](../Model/SmartSearchResponse.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historyStatus()`

```php
historyStatus(): \ChatPanelSdk\Model\HistoryStatus
```

Size and freshness of the warm index (and the lossless tier from 0.10.0).

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->historyStatus();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historyStatus: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\ChatPanelSdk\Model\HistoryStatus**](../Model/HistoryStatus.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `historyStream()`

```php
historyStream(): string
```

Live record changes — `hello` once, then a `records` event per change.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\HistoryApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->historyStream();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling HistoryApi->historyStream: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

**string**

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `text/event-stream`, `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
