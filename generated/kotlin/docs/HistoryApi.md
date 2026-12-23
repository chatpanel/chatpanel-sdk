# HistoryApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**historyFacets**](HistoryApi.md#historyFacets) | **GET** /v1/history/facets | One meeting, chat or note&#39;s facets and its guide. |
| [**historyGet**](HistoryApi.md#historyGet) | **GET** /v1/history/get | One full warm record, optionally paged by characters. |
| [**historyIndexSweep**](HistoryApi.md#historyIndexSweep) | **POST** /v1/index/sweep | Find (and with &#x60;apply&#x60;, remove) index entries whose source is gone. |
| [**historyIngest**](HistoryApi.md#historyIngest) | **POST** /v1/history/ingest | Push flattened (lossy) records into the warm index. |
| [**historyLinks**](HistoryApi.md#historyLinks) | **GET** /v1/history/links | Which records are about the same thing, and the named groups they make. |
| [**historyList**](HistoryApi.md#historyList) | **GET** /v1/history/list | A page of the warm index — metadata only, no bodies. |
| [**historyPutRecords**](HistoryApi.md#historyPutRecords) | **PUT** /v1/history/records | Push whole records; the gateway derives the searchable text itself. |
| [**historyRecords**](HistoryApi.md#historyRecords) | **GET** /v1/history/records | WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included. |
| [**historyRelated**](HistoryApi.md#historyRelated) | **GET** /v1/history/related | The records about the same thing as one record, then leads. |
| [**historyResearch**](HistoryApi.md#historyResearch) | **POST** /v1/research | A question about the person&#39;s own data, researched over the whole store. |
| [**historySearch**](HistoryApi.md#historySearch) | **POST** /v1/history/search | One keyword query over the warm index. |
| [**historySmartSearch**](HistoryApi.md#historySmartSearch) | **POST** /v1/history/smart-search | Several phrasings at once, rank-fused; briefs lead. |
| [**historyStatus**](HistoryApi.md#historyStatus) | **GET** /v1/history/status | Size and freshness of the warm index (and the lossless tier from 0.10.0). |
| [**historyStream**](HistoryApi.md#historyStream) | **GET** /v1/history/stream | Live record changes — &#x60;hello&#x60; once, then a &#x60;records&#x60; event per change. |


<a id="historyFacets"></a>
# **historyFacets**
> HistoryFacets200Response historyFacets(id)

One meeting, chat or note&#39;s facets and its guide.

Read from the record itself, by rule (no model): who spoke and how much, what each line does (decides, takes on, asks, leaves unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern), what it carries, its topics — and the guide built from them: what was decided, what is owed by whom, what was disputed, the questions left open, who led each part, the longest back-and-forths, counted facets whose values select the record&#39;s lines. Every line names its unit indices. A personal read, gated as every history read is. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
val id : kotlin.String = id_example // kotlin.String | 
try {
    val result : HistoryFacets200Response = apiInstance.historyFacets(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historyFacets")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historyFacets")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**|  | |

### Return type

[**HistoryFacets200Response**](HistoryFacets200Response.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="historyGet"></a>
# **historyGet**
> HistoryGet200Response historyGet(id, maxChars, offset)

One full warm record, optionally paged by characters.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
val id : kotlin.String = id_example // kotlin.String | 
val maxChars : kotlin.Int = 56 // kotlin.Int | Page a long transcript instead of pulling it all.
val offset : kotlin.Int = 56 // kotlin.Int | 
try {
    val result : HistoryGet200Response = apiInstance.historyGet(id, maxChars, offset)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historyGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historyGet")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**|  | |
| **maxChars** | **kotlin.Int**| Page a long transcript instead of pulling it all. | [optional] |
| **offset** | **kotlin.Int**|  | [optional] [default to 0] |

### Return type

[**HistoryGet200Response**](HistoryGet200Response.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="historyIndexSweep"></a>
# **historyIndexSweep**
> HistoryIndexSweep200Response historyIndexSweep(historyIndexSweepRequest)

Find (and with &#x60;apply&#x60;, remove) index entries whose source is gone.

When a source is deleted (a chat, note, meeting or brief; a knowledge base or one of its documents), every index built from it goes with it. This sweep finds what an older build left behind, by the shared rule (events source-purge.js): a search entry, an earlier note version or a title kept for a record the library holds as a tombstone; a binder member that is a tombstone; a base&#39;s passages, vectors and proposed notes of a document it no longer holds; a base folder that is only the sync state of a bucket source no longer configured; the audio kept of a meeting that is a tombstone (0.238.0+, &#x60;kept-audio&#x60;). Entries whose source is merely not here (not synced yet, pushed to the flat index only) are counted under &#x60;ambiguous&#x60; and never removed. A dry run unless &#x60;apply&#x60; is true. Never removes a source and never reads a backup. Counts only — no id, title or text. The owner on this computer only. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
val historyIndexSweepRequest : HistoryIndexSweepRequest =  // HistoryIndexSweepRequest | 
try {
    val result : HistoryIndexSweep200Response = apiInstance.historyIndexSweep(historyIndexSweepRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historyIndexSweep")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historyIndexSweep")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **historyIndexSweepRequest** | [**HistoryIndexSweepRequest**](HistoryIndexSweepRequest.md)|  | [optional] |

### Return type

[**HistoryIndexSweep200Response**](HistoryIndexSweep200Response.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="historyIngest"></a>
# **historyIngest**
> HistoryIngest200Response historyIngest(ingestRequest)

Push flattened (lossy) records into the warm index.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
val ingestRequest : IngestRequest =  // IngestRequest | 
try {
    val result : HistoryIngest200Response = apiInstance.historyIngest(ingestRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historyIngest")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historyIngest")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **ingestRequest** | [**IngestRequest**](IngestRequest.md)|  | |

### Return type

[**HistoryIngest200Response**](HistoryIngest200Response.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="historyLinks"></a>
# **historyLinks**
> HistoryLinks200Response historyLinks(kind)

Which records are about the same thing, and the named groups they make.

The library&#39;s links, worked out here once for every client from the records themselves; nothing is sent anywhere. Each link once, with its strength; each group — three records or more, nearly all joined with each other — under a topic that fits every one of them (a group nothing names is left out: its records keep their links). Record ids and group names only, never a title or text. &#x60;ready: false&#x60; until the first run over the library has ended. A deleted record leaves no link and no place in a group. A personal read, gated as every history read is. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
val kind : kotlin.String = kind_example // kotlin.String | Links and groups among records of one kind; all kinds when absent.
try {
    val result : HistoryLinks200Response = apiInstance.historyLinks(kind)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historyLinks")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historyLinks")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **kind** | **kotlin.String**| Links and groups among records of one kind; all kinds when absent. | [optional] [enum: chat, meeting, note] |

### Return type

[**HistoryLinks200Response**](HistoryLinks200Response.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="historyList"></a>
# **historyList**
> HistoryPage historyList(limit, offset, type)

A page of the warm index — metadata only, no bodies.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
val limit : kotlin.Int = 56 // kotlin.Int | 
val offset : kotlin.Int = 56 // kotlin.Int | 
val type : RecordType =  // RecordType | 
try {
    val result : HistoryPage = apiInstance.historyList(limit, offset, type)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historyList")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historyList")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **limit** | **kotlin.Int**|  | [optional] [default to 50] |
| **offset** | **kotlin.Int**|  | [optional] [default to 0] |
| **type** | [**RecordType**](.md)|  | [optional] [enum: chat, note, meeting, brief] |

### Return type

[**HistoryPage**](HistoryPage.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="historyPutRecords"></a>
# **historyPutRecords**
> PutRecordsResponse historyPutRecords(putRecordsRequest)

Push whole records; the gateway derives the searchable text itself.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
val putRecordsRequest : PutRecordsRequest =  // PutRecordsRequest | 
try {
    val result : PutRecordsResponse = apiInstance.historyPutRecords(putRecordsRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historyPutRecords")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historyPutRecords")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **putRecordsRequest** | [**PutRecordsRequest**](PutRecordsRequest.md)|  | |

### Return type

[**PutRecordsResponse**](PutRecordsResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="historyRecords"></a>
# **historyRecords**
> RecordsPage historyRecords(since, cursor, limit, kind, bytes, afterRev)

WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.

The lossless tier. A gateway without the SQLite store answers 501.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
val since : kotlin.Long = 789 // kotlin.Long | A stamp (ms since epoch) from a previous page's `newest`.
val cursor : kotlin.String = cursor_example // kotlin.String | Opaque; from the previous page.
val limit : kotlin.Int = 56 // kotlin.Int | 
val kind : kotlin.String = kind_example // kotlin.String | 
val bytes : kotlin.Int = 56 // kotlin.Int | Caps the page by the records' stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 = no cap.
val afterRev : kotlin.Long = 789 // kotlin.Long | Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. `next` is then the last revision served, and `rev` the newest there is.
try {
    val result : RecordsPage = apiInstance.historyRecords(since, cursor, limit, kind, bytes, afterRev)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historyRecords")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historyRecords")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **since** | **kotlin.Long**| A stamp (ms since epoch) from a previous page&#39;s &#x60;newest&#x60;. | [optional] [default to 0L] |
| **cursor** | **kotlin.String**| Opaque; from the previous page. | [optional] |
| **limit** | **kotlin.Int**|  | [optional] [default to 200] |
| **kind** | **kotlin.String**|  | [optional] |
| **bytes** | **kotlin.Int**| Caps the page by the records&#39; stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 &#x3D; no cap. | [optional] [default to 0] |
| **afterRev** | **kotlin.Long**| Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. &#x60;next&#x60; is then the last revision served, and &#x60;rev&#x60; the newest there is. | [optional] |

### Return type

[**RecordsPage**](RecordsPage.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="historyRelated"></a>
# **historyRelated**
> HistoryRelated200Response historyRelated(id, limit)

The records about the same thing as one record, then leads.

First the records the library&#39;s links join it to (&#x60;joined: true&#x60;, gateway 0.246.0) — judged over their words, their nearness in time and, with the on-device embedding model, their meaning. Then, up to &#x60;limit&#x60;, records that only share its words and may be another matter (&#x60;joined: false&#x60;). A list a person reads shows the joined ones. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
val id : kotlin.String = id_example // kotlin.String | 
val limit : kotlin.Int = 56 // kotlin.Int | 
try {
    val result : HistoryRelated200Response = apiInstance.historyRelated(id, limit)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historyRelated")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historyRelated")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**|  | |
| **limit** | **kotlin.Int**|  | [optional] [default to 5] |

### Return type

[**HistoryRelated200Response**](HistoryRelated200Response.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="historyResearch"></a>
# **historyResearch**
> ResearchResponse historyResearch(researchRequest)

A question about the person&#39;s own data, researched over the whole store.

The shared bounded loop over the warm store: the question is framed (kind of record, people named, dates, the latest or the first, a count, counts per person or per month/week/day), every matching record is queried — sorted by date when it asks for the last one, counted when it asks how many — the top records are read in full, and the result carries what was searched, found and read, plus &#x60;attachment&#x60;: one block to hand a model, with record ids to cite. Pass &#x60;next&#x60; back as &#x60;previous&#x60; to continue the question (\&quot;no, even later\&quot;, \&quot;what was it about\&quot;). Open like the other history reads; naming a &#x60;model&#x60; (to condense long records and check the evidence) runs a model on the caller&#39;s behalf and needs the gateway token. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
val researchRequest : ResearchRequest =  // ResearchRequest | 
try {
    val result : ResearchResponse = apiInstance.historyResearch(researchRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historyResearch")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historyResearch")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **researchRequest** | [**ResearchRequest**](ResearchRequest.md)|  | |

### Return type

[**ResearchResponse**](ResearchResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="historySearch"></a>
# **historySearch**
> SearchResponse historySearch(searchRequest)

One keyword query over the warm index.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
val searchRequest : SearchRequest =  // SearchRequest | 
try {
    val result : SearchResponse = apiInstance.historySearch(searchRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historySearch")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historySearch")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **searchRequest** | [**SearchRequest**](SearchRequest.md)|  | |

### Return type

[**SearchResponse**](SearchResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="historySmartSearch"></a>
# **historySmartSearch**
> SmartSearchResponse historySmartSearch(smartSearchRequest)

Several phrasings at once, rank-fused; briefs lead.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
val smartSearchRequest : SmartSearchRequest =  // SmartSearchRequest | 
try {
    val result : SmartSearchResponse = apiInstance.historySmartSearch(smartSearchRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historySmartSearch")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historySmartSearch")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **smartSearchRequest** | [**SmartSearchRequest**](SmartSearchRequest.md)|  | |

### Return type

[**SmartSearchResponse**](SmartSearchResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="historyStatus"></a>
# **historyStatus**
> HistoryStatus historyStatus()

Size and freshness of the warm index (and the lossless tier from 0.10.0).

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
try {
    val result : HistoryStatus = apiInstance.historyStatus()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historyStatus")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historyStatus")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**HistoryStatus**](HistoryStatus.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="historyStream"></a>
# **historyStream**
> kotlin.String historyStream()

Live record changes — &#x60;hello&#x60; once, then a &#x60;records&#x60; event per change.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = HistoryApi()
try {
    val result : kotlin.String = apiInstance.historyStream()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling HistoryApi#historyStream")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling HistoryApi#historyStream")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**kotlin.String**

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

