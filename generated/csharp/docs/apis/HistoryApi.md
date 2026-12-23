# ChatPanel.Sdk.Api.HistoryApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**HistoryFacets**](HistoryApi.md#historyfacets) | **GET** /v1/history/facets | One meeting, chat or note&#39;s facets and its guide. |
| [**HistoryGet**](HistoryApi.md#historyget) | **GET** /v1/history/get | One full warm record, optionally paged by characters. |
| [**HistoryIndexSweep**](HistoryApi.md#historyindexsweep) | **POST** /v1/index/sweep | Find (and with &#x60;apply&#x60;, remove) index entries whose source is gone. |
| [**HistoryIngest**](HistoryApi.md#historyingest) | **POST** /v1/history/ingest | Push flattened (lossy) records into the warm index. |
| [**HistoryLinks**](HistoryApi.md#historylinks) | **GET** /v1/history/links | Which records are about the same thing, and the named groups they make. |
| [**HistoryList**](HistoryApi.md#historylist) | **GET** /v1/history/list | A page of the warm index — metadata only, no bodies. |
| [**HistoryPutRecords**](HistoryApi.md#historyputrecords) | **PUT** /v1/history/records | Push whole records; the gateway derives the searchable text itself. |
| [**HistoryRecords**](HistoryApi.md#historyrecords) | **GET** /v1/history/records | WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included. |
| [**HistoryRelated**](HistoryApi.md#historyrelated) | **GET** /v1/history/related | The records about the same thing as one record, then leads. |
| [**HistoryResearch**](HistoryApi.md#historyresearch) | **POST** /v1/research | A question about the person&#39;s own data, researched over the whole store. |
| [**HistorySearch**](HistoryApi.md#historysearch) | **POST** /v1/history/search | One keyword query over the warm index. |
| [**HistorySmartSearch**](HistoryApi.md#historysmartsearch) | **POST** /v1/history/smart-search | Several phrasings at once, rank-fused; briefs lead. |
| [**HistoryStatus**](HistoryApi.md#historystatus) | **GET** /v1/history/status | Size and freshness of the warm index (and the lossless tier from 0.10.0). |
| [**HistoryStream**](HistoryApi.md#historystream) | **GET** /v1/history/stream | Live record changes — &#x60;hello&#x60; once, then a &#x60;records&#x60; event per change. |

<a id="historyfacets"></a>
# **HistoryFacets**
> HistoryFacets200Response HistoryFacets (string id)

One meeting, chat or note's facets and its guide.

Read from the record itself, by rule (no model): who spoke and how much, what each line does (decides, takes on, asks, leaves unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern), what it carries, its topics — and the guide built from them: what was decided, what is owed by whom, what was disputed, the questions left open, who led each part, the longest back-and-forths, counted facets whose values select the record's lines. Every line names its unit indices. A personal read, gated as every history read is. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** |  |  |

### Return type

[**HistoryFacets200Response**](HistoryFacets200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The stored facets and the guide. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **501** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historyget"></a>
# **HistoryGet**
> HistoryGet200Response HistoryGet (string id, int maxChars = null, int offset = null)

One full warm record, optionally paged by characters.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** |  |  |
| **maxChars** | **int** | Page a long transcript instead of pulling it all. | [optional]  |
| **offset** | **int** |  | [optional] [default to 0] |

### Return type

[**HistoryGet200Response**](HistoryGet200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The record. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historyindexsweep"></a>
# **HistoryIndexSweep**
> HistoryIndexSweep200Response HistoryIndexSweep (HistoryIndexSweepRequest historyIndexSweepRequest = null)

Find (and with `apply`, remove) index entries whose source is gone.

When a source is deleted (a chat, note, meeting or brief; a knowledge base or one of its documents), every index built from it goes with it. This sweep finds what an older build left behind, by the shared rule (events source-purge.js): a search entry, an earlier note version or a title kept for a record the library holds as a tombstone; a binder member that is a tombstone; a base's passages, vectors and proposed notes of a document it no longer holds; a base folder that is only the sync state of a bucket source no longer configured; the audio kept of a meeting that is a tombstone (0.238.0+, `kept-audio`). Entries whose source is merely not here (not synced yet, pushed to the flat index only) are counted under `ambiguous` and never removed. A dry run unless `apply` is true. Never removes a source and never reads a backup. Counts only — no id, title or text. The owner on this computer only. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **historyIndexSweepRequest** | [**HistoryIndexSweepRequest**](HistoryIndexSweepRequest.md) |  | [optional]  |

### Return type

[**HistoryIndexSweep200Response**](HistoryIndexSweep200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Counts per index, and the stores that could not be read or cleared. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **500** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historyingest"></a>
# **HistoryIngest**
> HistoryIngest200Response HistoryIngest (IngestRequest ingestRequest)

Push flattened (lossy) records into the warm index.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **ingestRequest** | [**IngestRequest**](IngestRequest.md) |  |  |

### Return type

[**HistoryIngest200Response**](HistoryIngest200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The index size after the write. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historylinks"></a>
# **HistoryLinks**
> HistoryLinks200Response HistoryLinks (string kind = null)

Which records are about the same thing, and the named groups they make.

The library's links, worked out here once for every client from the records themselves; nothing is sent anywhere. Each link once, with its strength; each group — three records or more, nearly all joined with each other — under a topic that fits every one of them (a group nothing names is left out: its records keep their links). Record ids and group names only, never a title or text. `ready: false` until the first run over the library has ended. A deleted record leaves no link and no place in a group. A personal read, gated as every history read is. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **kind** | **string** | Links and groups among records of one kind; all kinds when absent. | [optional]  |

### Return type

[**HistoryLinks200Response**](HistoryLinks200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The links and the groups. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historylist"></a>
# **HistoryList**
> HistoryPage HistoryList (int limit = null, int offset = null, RecordType type = null)

A page of the warm index — metadata only, no bodies.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **limit** | **int** |  | [optional] [default to 50] |
| **offset** | **int** |  | [optional] [default to 0] |
| **type** | **RecordType** |  | [optional]  |

### Return type

[**HistoryPage**](HistoryPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The page. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historyputrecords"></a>
# **HistoryPutRecords**
> PutRecordsResponse HistoryPutRecords (PutRecordsRequest putRecordsRequest)

Push whole records; the gateway derives the searchable text itself.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **putRecordsRequest** | [**PutRecordsRequest**](PutRecordsRequest.md) |  |  |

### Return type

[**PutRecordsResponse**](PutRecordsResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What was written. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **501** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historyrecords"></a>
# **HistoryRecords**
> RecordsPage HistoryRecords (long since = null, string cursor = null, int limit = null, string kind = null, int bytes = null, long afterRev = null)

WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.

The lossless tier. A gateway without the SQLite store answers 501.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **since** | **long** | A stamp (ms since epoch) from a previous page&#39;s &#x60;newest&#x60;. | [optional] [default to 0] |
| **cursor** | **string** | Opaque; from the previous page. | [optional]  |
| **limit** | **int** |  | [optional] [default to 200] |
| **kind** | **string** |  | [optional]  |
| **bytes** | **int** | Caps the page by the records&#39; stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 &#x3D; no cap. | [optional] [default to 0] |
| **afterRev** | **long** | Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. &#x60;next&#x60; is then the last revision served, and &#x60;rev&#x60; the newest there is. | [optional]  |

### Return type

[**RecordsPage**](RecordsPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | A page of whole records. |  -  |
| **501** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historyrelated"></a>
# **HistoryRelated**
> HistoryRelated200Response HistoryRelated (string id, int limit = null)

The records about the same thing as one record, then leads.

First the records the library's links join it to (`joined: true`, gateway 0.246.0) — judged over their words, their nearness in time and, with the on-device embedding model, their meaning. Then, up to `limit`, records that only share its words and may be another matter (`joined: false`). A list a person reads shows the joined ones. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** |  |  |
| **limit** | **int** |  | [optional] [default to 5] |

### Return type

[**HistoryRelated200Response**](HistoryRelated200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Neighbours. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historyresearch"></a>
# **HistoryResearch**
> ResearchResponse HistoryResearch (ResearchRequest researchRequest)

A question about the person's own data, researched over the whole store.

The shared bounded loop over the warm store: the question is framed (kind of record, people named, dates, the latest or the first, a count, counts per person or per month/week/day), every matching record is queried — sorted by date when it asks for the last one, counted when it asks how many — the top records are read in full, and the result carries what was searched, found and read, plus `attachment`: one block to hand a model, with record ids to cite. Pass `next` back as `previous` to continue the question (\"no, even later\", \"what was it about\"). Open like the other history reads; naming a `model` (to condense long records and check the evidence) runs a model on the caller's behalf and needs the gateway token. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **researchRequest** | [**ResearchRequest**](ResearchRequest.md) |  |  |

### Return type

[**ResearchResponse**](ResearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What was searched, found and read, and the block for a model. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historysearch"></a>
# **HistorySearch**
> SearchResponse HistorySearch (SearchRequest searchRequest)

One keyword query over the warm index.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **searchRequest** | [**SearchRequest**](SearchRequest.md) |  |  |

### Return type

[**SearchResponse**](SearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Ranked snippets. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historysmartsearch"></a>
# **HistorySmartSearch**
> SmartSearchResponse HistorySmartSearch (SmartSearchRequest smartSearchRequest)

Several phrasings at once, rank-fused; briefs lead.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **smartSearchRequest** | [**SmartSearchRequest**](SmartSearchRequest.md) |  |  |

### Return type

[**SmartSearchResponse**](SmartSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Fused results and the queries that were run. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historystatus"></a>
# **HistoryStatus**
> HistoryStatus HistoryStatus ()

Size and freshness of the warm index (and the lossless tier from 0.10.0).


### Parameters
This endpoint does not need any parameter.
### Return type

[**HistoryStatus**](HistoryStatus.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Status. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="historystream"></a>
# **HistoryStream**
> string HistoryStream ()

Live record changes — `hello` once, then a `records` event per change.


### Parameters
This endpoint does not need any parameter.
### Return type

**string**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/event-stream, application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | &#x60;event: hello&#x60; &#x60;{ newest, size, version }&#x60;, then &#x60;event: records&#x60; &#x60;{ newest, size, ids, at }&#x60;; a comment ping every 25 s. |  -  |
| **501** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

