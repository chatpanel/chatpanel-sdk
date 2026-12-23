# HistoryAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**historyFacets**](HistoryAPI.md#historyfacets) | **GET** /v1/history/facets | One meeting, chat or note&#39;s facets and its guide.
[**historyGet**](HistoryAPI.md#historyget) | **GET** /v1/history/get | One full warm record, optionally paged by characters.
[**historyIndexSweep**](HistoryAPI.md#historyindexsweep) | **POST** /v1/index/sweep | Find (and with &#x60;apply&#x60;, remove) index entries whose source is gone.
[**historyIngest**](HistoryAPI.md#historyingest) | **POST** /v1/history/ingest | Push flattened (lossy) records into the warm index.
[**historyLinks**](HistoryAPI.md#historylinks) | **GET** /v1/history/links | Which records are about the same thing, and the named groups they make.
[**historyList**](HistoryAPI.md#historylist) | **GET** /v1/history/list | A page of the warm index — metadata only, no bodies.
[**historyPutRecords**](HistoryAPI.md#historyputrecords) | **PUT** /v1/history/records | Push whole records; the gateway derives the searchable text itself.
[**historyRecords**](HistoryAPI.md#historyrecords) | **GET** /v1/history/records | WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.
[**historyRelated**](HistoryAPI.md#historyrelated) | **GET** /v1/history/related | The records about the same thing as one record, then leads.
[**historyResearch**](HistoryAPI.md#historyresearch) | **POST** /v1/research | A question about the person&#39;s own data, researched over the whole store.
[**historySearch**](HistoryAPI.md#historysearch) | **POST** /v1/history/search | One keyword query over the warm index.
[**historySmartSearch**](HistoryAPI.md#historysmartsearch) | **POST** /v1/history/smart-search | Several phrasings at once, rank-fused; briefs lead.
[**historyStatus**](HistoryAPI.md#historystatus) | **GET** /v1/history/status | Size and freshness of the warm index (and the lossless tier from 0.10.0).
[**historyStream**](HistoryAPI.md#historystream) | **GET** /v1/history/stream | Live record changes — &#x60;hello&#x60; once, then a &#x60;records&#x60; event per change.


# **historyFacets**
```swift
    open class func historyFacets(id: String, completion: @escaping (_ data: HistoryFacets200Response?, _ error: Error?) -> Void)
```

One meeting, chat or note's facets and its guide.

Read from the record itself, by rule (no model): who spoke and how much, what each line does (decides, takes on, asks, leaves unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern), what it carries, its topics — and the guide built from them: what was decided, what is owed by whom, what was disputed, the questions left open, who led each part, the longest back-and-forths, counted facets whose values select the record's lines. Every line names its unit indices. A personal read, gated as every history read is. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | 

// One meeting, chat or note's facets and its guide.
HistoryAPI.historyFacets(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** |  | 

### Return type

[**HistoryFacets200Response**](HistoryFacets200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyGet**
```swift
    open class func historyGet(id: String, maxChars: Int? = nil, offset: Int? = nil, completion: @escaping (_ data: HistoryGet200Response?, _ error: Error?) -> Void)
```

One full warm record, optionally paged by characters.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | 
let maxChars = 987 // Int | Page a long transcript instead of pulling it all. (optional)
let offset = 987 // Int |  (optional) (default to 0)

// One full warm record, optionally paged by characters.
HistoryAPI.historyGet(id: id, maxChars: maxChars, offset: offset) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** |  | 
 **maxChars** | **Int** | Page a long transcript instead of pulling it all. | [optional] 
 **offset** | **Int** |  | [optional] [default to 0]

### Return type

[**HistoryGet200Response**](HistoryGet200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyIndexSweep**
```swift
    open class func historyIndexSweep(historyIndexSweepRequest: HistoryIndexSweepRequest? = nil, completion: @escaping (_ data: HistoryIndexSweep200Response?, _ error: Error?) -> Void)
```

Find (and with `apply`, remove) index entries whose source is gone.

When a source is deleted (a chat, note, meeting or brief; a knowledge base or one of its documents), every index built from it goes with it. This sweep finds what an older build left behind, by the shared rule (events source-purge.js): a search entry, an earlier note version or a title kept for a record the library holds as a tombstone; a binder member that is a tombstone; a base's passages, vectors and proposed notes of a document it no longer holds; a base folder that is only the sync state of a bucket source no longer configured; the audio kept of a meeting that is a tombstone (0.238.0+, `kept-audio`). Entries whose source is merely not here (not synced yet, pushed to the flat index only) are counted under `ambiguous` and never removed. A dry run unless `apply` is true. Never removes a source and never reads a backup. Counts only — no id, title or text. The owner on this computer only. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let historyIndexSweepRequest = history_indexSweep_request(apply: false) // HistoryIndexSweepRequest |  (optional)

// Find (and with `apply`, remove) index entries whose source is gone.
HistoryAPI.historyIndexSweep(historyIndexSweepRequest: historyIndexSweepRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **historyIndexSweepRequest** | [**HistoryIndexSweepRequest**](HistoryIndexSweepRequest.md) |  | [optional] 

### Return type

[**HistoryIndexSweep200Response**](HistoryIndexSweep200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyIngest**
```swift
    open class func historyIngest(ingestRequest: IngestRequest, completion: @escaping (_ data: HistoryIngest200Response?, _ error: Error?) -> Void)
```

Push flattened (lossy) records into the warm index.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let ingestRequest = IngestRequest(upserts: [IngestRequest_upserts_inner(id: "id_example", title: "title_example", type: RecordType(), date: 123, text: "text_example")], removes: ["removes_example"]) // IngestRequest | 

// Push flattened (lossy) records into the warm index.
HistoryAPI.historyIngest(ingestRequest: ingestRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ingestRequest** | [**IngestRequest**](IngestRequest.md) |  | 

### Return type

[**HistoryIngest200Response**](HistoryIngest200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyLinks**
```swift
    open class func historyLinks(kind: Kind_historyLinks? = nil, completion: @escaping (_ data: HistoryLinks200Response?, _ error: Error?) -> Void)
```

Which records are about the same thing, and the named groups they make.

The library's links, worked out here once for every client from the records themselves; nothing is sent anywhere. Each link once, with its strength; each group — three records or more, nearly all joined with each other — under a topic that fits every one of them (a group nothing names is left out: its records keep their links). Record ids and group names only, never a title or text. `ready: false` until the first run over the library has ended. A deleted record leaves no link and no place in a group. A personal read, gated as every history read is. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let kind = "kind_example" // String | Links and groups among records of one kind; all kinds when absent. (optional)

// Which records are about the same thing, and the named groups they make.
HistoryAPI.historyLinks(kind: kind) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kind** | **String** | Links and groups among records of one kind; all kinds when absent. | [optional] 

### Return type

[**HistoryLinks200Response**](HistoryLinks200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyList**
```swift
    open class func historyList(limit: Int? = nil, offset: Int? = nil, type: RecordType? = nil, completion: @escaping (_ data: HistoryPage?, _ error: Error?) -> Void)
```

A page of the warm index — metadata only, no bodies.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let limit = 987 // Int |  (optional) (default to 50)
let offset = 987 // Int |  (optional) (default to 0)
let type = RecordType() // RecordType |  (optional)

// A page of the warm index — metadata only, no bodies.
HistoryAPI.historyList(limit: limit, offset: offset, type: type) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **Int** |  | [optional] [default to 50]
 **offset** | **Int** |  | [optional] [default to 0]
 **type** | [**RecordType**](.md) |  | [optional] 

### Return type

[**HistoryPage**](HistoryPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyPutRecords**
```swift
    open class func historyPutRecords(putRecordsRequest: PutRecordsRequest, completion: @escaping (_ data: PutRecordsResponse?, _ error: Error?) -> Void)
```

Push whole records; the gateway derives the searchable text itself.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let putRecordsRequest = PutRecordsRequest(host: "host_example", at: 123, records: ["TODO"], entries: ["TODO"], merge: false) // PutRecordsRequest | 

// Push whole records; the gateway derives the searchable text itself.
HistoryAPI.historyPutRecords(putRecordsRequest: putRecordsRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **putRecordsRequest** | [**PutRecordsRequest**](PutRecordsRequest.md) |  | 

### Return type

[**PutRecordsResponse**](PutRecordsResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyRecords**
```swift
    open class func historyRecords(since: Int64? = nil, cursor: String? = nil, limit: Int? = nil, kind: String? = nil, bytes: Int? = nil, afterRev: Int64? = nil, completion: @escaping (_ data: RecordsPage?, _ error: Error?) -> Void)
```

WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.

The lossless tier. A gateway without the SQLite store answers 501.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let since = 987 // Int64 | A stamp (ms since epoch) from a previous page's `newest`. (optional) (default to 0)
let cursor = "cursor_example" // String | Opaque; from the previous page. (optional)
let limit = 987 // Int |  (optional) (default to 200)
let kind = "kind_example" // String |  (optional)
let bytes = 987 // Int | Caps the page by the records' stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 = no cap. (optional) (default to 0)
let afterRev = 987 // Int64 | Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. `next` is then the last revision served, and `rev` the newest there is. (optional)

// WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.
HistoryAPI.historyRecords(since: since, cursor: cursor, limit: limit, kind: kind, bytes: bytes, afterRev: afterRev) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **since** | **Int64** | A stamp (ms since epoch) from a previous page&#39;s &#x60;newest&#x60;. | [optional] [default to 0]
 **cursor** | **String** | Opaque; from the previous page. | [optional] 
 **limit** | **Int** |  | [optional] [default to 200]
 **kind** | **String** |  | [optional] 
 **bytes** | **Int** | Caps the page by the records&#39; stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 &#x3D; no cap. | [optional] [default to 0]
 **afterRev** | **Int64** | Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. &#x60;next&#x60; is then the last revision served, and &#x60;rev&#x60; the newest there is. | [optional] 

### Return type

[**RecordsPage**](RecordsPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyRelated**
```swift
    open class func historyRelated(id: String, limit: Int? = nil, completion: @escaping (_ data: HistoryRelated200Response?, _ error: Error?) -> Void)
```

The records about the same thing as one record, then leads.

First the records the library's links join it to (`joined: true`, gateway 0.246.0) — judged over their words, their nearness in time and, with the on-device embedding model, their meaning. Then, up to `limit`, records that only share its words and may be another matter (`joined: false`). A list a person reads shows the joined ones. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | 
let limit = 987 // Int |  (optional) (default to 5)

// The records about the same thing as one record, then leads.
HistoryAPI.historyRelated(id: id, limit: limit) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** |  | 
 **limit** | **Int** |  | [optional] [default to 5]

### Return type

[**HistoryRelated200Response**](HistoryRelated200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyResearch**
```swift
    open class func historyResearch(researchRequest: ResearchRequest, completion: @escaping (_ data: ResearchResponse?, _ error: Error?) -> Void)
```

A question about the person's own data, researched over the whole store.

The shared bounded loop over the warm store: the question is framed (kind of record, people named, dates, the latest or the first, a count, counts per person or per month/week/day), every matching record is queried — sorted by date when it asks for the last one, counted when it asks how many — the top records are read in full, and the result carries what was searched, found and read, plus `attachment`: one block to hand a model, with record ids to cite. Pass `next` back as `previous` to continue the question (\"no, even later\", \"what was it about\"). Open like the other history reads; naming a `model` (to condense long records and check the evidence) runs a model on the caller's behalf and needs the gateway token. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let researchRequest = ResearchRequest(question: "question_example", previous: ResearchFollowUp(plan: ResearchPlan(intent: "intent_example", kind: "kind_example", names: ["names_example"], terms: ["terms_example"], sort: "sort_example", limit: 123, since: 123, after: 123, before: 123, group: "group_example", readFull: false, followUp: false, target: "target_example"), top: "top_example", answer: "answer_example"), model: "model_example", excludeId: "excludeId_example", facets: ResearchRequest_facets(people: ["people_example"], _self: false, says: ["says_example"], owes: false, topics: ["topics_example"], contains: ["contains_example"], kind: "kind_example", terms: ["terms_example"], mode: "mode_example")) // ResearchRequest | 

// A question about the person's own data, researched over the whole store.
HistoryAPI.historyResearch(researchRequest: researchRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **researchRequest** | [**ResearchRequest**](ResearchRequest.md) |  | 

### Return type

[**ResearchResponse**](ResearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historySearch**
```swift
    open class func historySearch(searchRequest: SearchRequest, completion: @escaping (_ data: SearchResponse?, _ error: Error?) -> Void)
```

One keyword query over the warm index.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let searchRequest = SearchRequest(type: RecordType(), since: 123, before: 123, limit: 123, query: "query_example", offset: 123, facets: FacetConstraints(people: ["people_example"], _self: false, says: ["says_example"], owes: false, topics: ["topics_example"], contains: ["contains_example"], kind: "kind_example", terms: ["terms_example"], mode: "mode_example")) // SearchRequest | 

// One keyword query over the warm index.
HistoryAPI.historySearch(searchRequest: searchRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **searchRequest** | [**SearchRequest**](SearchRequest.md) |  | 

### Return type

[**SearchResponse**](SearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historySmartSearch**
```swift
    open class func historySmartSearch(smartSearchRequest: SmartSearchRequest, completion: @escaping (_ data: SmartSearchResponse?, _ error: Error?) -> Void)
```

Several phrasings at once, rank-fused; briefs lead.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let smartSearchRequest = SmartSearchRequest(type: RecordType(), since: 123, before: 123, limit: 123, question: "question_example", queries: ["queries_example"], maxQueries: 123, facets: SmartSearchRequest_allOf_facets(people: ["people_example"], _self: false, says: ["says_example"], owes: false, topics: ["topics_example"], contains: ["contains_example"], kind: "kind_example", terms: ["terms_example"], mode: "mode_example")) // SmartSearchRequest | 

// Several phrasings at once, rank-fused; briefs lead.
HistoryAPI.historySmartSearch(smartSearchRequest: smartSearchRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **smartSearchRequest** | [**SmartSearchRequest**](SmartSearchRequest.md) |  | 

### Return type

[**SmartSearchResponse**](SmartSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **historyStatus**
```swift
    open class func historyStatus(completion: @escaping (_ data: HistoryStatus?, _ error: Error?) -> Void)
```

Size and freshness of the warm index (and the lossless tier from 0.10.0).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// Size and freshness of the warm index (and the lossless tier from 0.10.0).
HistoryAPI.historyStatus() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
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
```swift
    open class func historyStream(completion: @escaping (_ data: String?, _ error: Error?) -> Void)
```

Live record changes — `hello` once, then a `records` event per change.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// Live record changes — `hello` once, then a `records` event per change.
HistoryAPI.historyStream() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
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

