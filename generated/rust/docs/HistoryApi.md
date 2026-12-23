# \HistoryApi

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**history_facets**](HistoryApi.md#history_facets) | **GET** /v1/history/facets | One meeting, chat or note's facets and its guide.
[**history_get**](HistoryApi.md#history_get) | **GET** /v1/history/get | One full warm record, optionally paged by characters.
[**history_index_sweep**](HistoryApi.md#history_index_sweep) | **POST** /v1/index/sweep | Find (and with `apply`, remove) index entries whose source is gone.
[**history_ingest**](HistoryApi.md#history_ingest) | **POST** /v1/history/ingest | Push flattened (lossy) records into the warm index.
[**history_links**](HistoryApi.md#history_links) | **GET** /v1/history/links | Which records are about the same thing, and the named groups they make.
[**history_list**](HistoryApi.md#history_list) | **GET** /v1/history/list | A page of the warm index — metadata only, no bodies.
[**history_put_records**](HistoryApi.md#history_put_records) | **PUT** /v1/history/records | Push whole records; the gateway derives the searchable text itself.
[**history_records**](HistoryApi.md#history_records) | **GET** /v1/history/records | WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.
[**history_related**](HistoryApi.md#history_related) | **GET** /v1/history/related | The records about the same thing as one record, then leads.
[**history_research**](HistoryApi.md#history_research) | **POST** /v1/research | A question about the person's own data, researched over the whole store.
[**history_search**](HistoryApi.md#history_search) | **POST** /v1/history/search | One keyword query over the warm index.
[**history_smart_search**](HistoryApi.md#history_smart_search) | **POST** /v1/history/smart-search | Several phrasings at once, rank-fused; briefs lead.
[**history_status**](HistoryApi.md#history_status) | **GET** /v1/history/status | Size and freshness of the warm index (and the lossless tier from 0.10.0).
[**history_stream**](HistoryApi.md#history_stream) | **GET** /v1/history/stream | Live record changes — `hello` once, then a `records` event per change.



## history_facets

> models::HistoryFacets200Response history_facets(id)
One meeting, chat or note's facets and its guide.

Read from the record itself, by rule (no model): who spoke and how much, what each line does (decides, takes on, asks, leaves unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern), what it carries, its topics — and the guide built from them: what was decided, what is owed by whom, what was disputed, the questions left open, who led each part, the longest back-and-forths, counted facets whose values select the record's lines. Every line names its unit indices. A personal read, gated as every history read is. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** |  | [required] |

### Return type

[**models::HistoryFacets200Response**](history_facets_200_response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_get

> models::HistoryGet200Response history_get(id, max_chars, offset)
One full warm record, optionally paged by characters.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** |  | [required] |
**max_chars** | Option<**i32**> | Page a long transcript instead of pulling it all. |  |
**offset** | Option<**i32**> |  |  |[default to 0]

### Return type

[**models::HistoryGet200Response**](history_get_200_response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_index_sweep

> models::HistoryIndexSweep200Response history_index_sweep(history_index_sweep_request)
Find (and with `apply`, remove) index entries whose source is gone.

When a source is deleted (a chat, note, meeting or brief; a knowledge base or one of its documents), every index built from it goes with it. This sweep finds what an older build left behind, by the shared rule (events source-purge.js): a search entry, an earlier note version or a title kept for a record the library holds as a tombstone; a binder member that is a tombstone; a base's passages, vectors and proposed notes of a document it no longer holds; a base folder that is only the sync state of a bucket source no longer configured; the audio kept of a meeting that is a tombstone (0.238.0+, `kept-audio`). Entries whose source is merely not here (not synced yet, pushed to the flat index only) are counted under `ambiguous` and never removed. A dry run unless `apply` is true. Never removes a source and never reads a backup. Counts only — no id, title or text. The owner on this computer only. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**history_index_sweep_request** | Option<[**HistoryIndexSweepRequest**](HistoryIndexSweepRequest.md)> |  |  |

### Return type

[**models::HistoryIndexSweep200Response**](history_indexSweep_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_ingest

> models::HistoryIngest200Response history_ingest(ingest_request)
Push flattened (lossy) records into the warm index.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**ingest_request** | [**IngestRequest**](IngestRequest.md) |  | [required] |

### Return type

[**models::HistoryIngest200Response**](history_ingest_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_links

> models::HistoryLinks200Response history_links(kind)
Which records are about the same thing, and the named groups they make.

The library's links, worked out here once for every client from the records themselves; nothing is sent anywhere. Each link once, with its strength; each group — three records or more, nearly all joined with each other — under a topic that fits every one of them (a group nothing names is left out: its records keep their links). Record ids and group names only, never a title or text. `ready: false` until the first run over the library has ended. A deleted record leaves no link and no place in a group. A personal read, gated as every history read is. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**kind** | Option<**String**> | Links and groups among records of one kind; all kinds when absent. |  |

### Return type

[**models::HistoryLinks200Response**](history_links_200_response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_list

> models::HistoryPage history_list(limit, offset, r#type)
A page of the warm index — metadata only, no bodies.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**limit** | Option<**i32**> |  |  |[default to 50]
**offset** | Option<**i32**> |  |  |[default to 0]
**r#type** | Option<[**RecordType**](RecordType.md)> |  |  |

### Return type

[**models::HistoryPage**](HistoryPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_put_records

> models::PutRecordsResponse history_put_records(put_records_request)
Push whole records; the gateway derives the searchable text itself.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**put_records_request** | [**PutRecordsRequest**](PutRecordsRequest.md) |  | [required] |

### Return type

[**models::PutRecordsResponse**](PutRecordsResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_records

> models::RecordsPage history_records(since, cursor, limit, kind, bytes, after_rev)
WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.

The lossless tier. A gateway without the SQLite store answers 501.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**since** | Option<**i64**> | A stamp (ms since epoch) from a previous page's `newest`. |  |[default to 0]
**cursor** | Option<**String**> | Opaque; from the previous page. |  |
**limit** | Option<**i32**> |  |  |[default to 200]
**kind** | Option<**String**> |  |  |
**bytes** | Option<**i32**> | Caps the page by the records' stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 = no cap. |  |[default to 0]
**after_rev** | Option<**i64**> | Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. `next` is then the last revision served, and `rev` the newest there is. |  |

### Return type

[**models::RecordsPage**](RecordsPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_related

> models::HistoryRelated200Response history_related(id, limit)
The records about the same thing as one record, then leads.

First the records the library's links join it to (`joined: true`, gateway 0.246.0) — judged over their words, their nearness in time and, with the on-device embedding model, their meaning. Then, up to `limit`, records that only share its words and may be another matter (`joined: false`). A list a person reads shows the joined ones. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** |  | [required] |
**limit** | Option<**i32**> |  |  |[default to 5]

### Return type

[**models::HistoryRelated200Response**](history_related_200_response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_research

> models::ResearchResponse history_research(research_request)
A question about the person's own data, researched over the whole store.

The shared bounded loop over the warm store: the question is framed (kind of record, people named, dates, the latest or the first, a count, counts per person or per month/week/day), every matching record is queried — sorted by date when it asks for the last one, counted when it asks how many — the top records are read in full, and the result carries what was searched, found and read, plus `attachment`: one block to hand a model, with record ids to cite. Pass `next` back as `previous` to continue the question (\"no, even later\", \"what was it about\"). Open like the other history reads; naming a `model` (to condense long records and check the evidence) runs a model on the caller's behalf and needs the gateway token. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**research_request** | [**ResearchRequest**](ResearchRequest.md) |  | [required] |

### Return type

[**models::ResearchResponse**](ResearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_search

> models::SearchResponse history_search(search_request)
One keyword query over the warm index.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**search_request** | [**SearchRequest**](SearchRequest.md) |  | [required] |

### Return type

[**models::SearchResponse**](SearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_smart_search

> models::SmartSearchResponse history_smart_search(smart_search_request)
Several phrasings at once, rank-fused; briefs lead.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**smart_search_request** | [**SmartSearchRequest**](SmartSearchRequest.md) |  | [required] |

### Return type

[**models::SmartSearchResponse**](SmartSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_status

> models::HistoryStatus history_status()
Size and freshness of the warm index (and the lossless tier from 0.10.0).

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::HistoryStatus**](HistoryStatus.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## history_stream

> String history_stream()
Live record changes — `hello` once, then a `records` event per change.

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

