# HistoryApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**historyFacets**](HistoryApi.md#historyFacets) | **GET** /v1/history/facets | One meeting, chat or note&#39;s facets and its guide. |
| [**historyFacetsWithHttpInfo**](HistoryApi.md#historyFacetsWithHttpInfo) | **GET** /v1/history/facets | One meeting, chat or note&#39;s facets and its guide. |
| [**historyGet**](HistoryApi.md#historyGet) | **GET** /v1/history/get | One full warm record, optionally paged by characters. |
| [**historyGetWithHttpInfo**](HistoryApi.md#historyGetWithHttpInfo) | **GET** /v1/history/get | One full warm record, optionally paged by characters. |
| [**historyIndexSweep**](HistoryApi.md#historyIndexSweep) | **POST** /v1/index/sweep | Find (and with &#x60;apply&#x60;, remove) index entries whose source is gone. |
| [**historyIndexSweepWithHttpInfo**](HistoryApi.md#historyIndexSweepWithHttpInfo) | **POST** /v1/index/sweep | Find (and with &#x60;apply&#x60;, remove) index entries whose source is gone. |
| [**historyIngest**](HistoryApi.md#historyIngest) | **POST** /v1/history/ingest | Push flattened (lossy) records into the warm index. |
| [**historyIngestWithHttpInfo**](HistoryApi.md#historyIngestWithHttpInfo) | **POST** /v1/history/ingest | Push flattened (lossy) records into the warm index. |
| [**historyLinks**](HistoryApi.md#historyLinks) | **GET** /v1/history/links | Which records are about the same thing, and the named groups they make. |
| [**historyLinksWithHttpInfo**](HistoryApi.md#historyLinksWithHttpInfo) | **GET** /v1/history/links | Which records are about the same thing, and the named groups they make. |
| [**historyList**](HistoryApi.md#historyList) | **GET** /v1/history/list | A page of the warm index — metadata only, no bodies. |
| [**historyListWithHttpInfo**](HistoryApi.md#historyListWithHttpInfo) | **GET** /v1/history/list | A page of the warm index — metadata only, no bodies. |
| [**historyPutRecords**](HistoryApi.md#historyPutRecords) | **PUT** /v1/history/records | Push whole records; the gateway derives the searchable text itself. |
| [**historyPutRecordsWithHttpInfo**](HistoryApi.md#historyPutRecordsWithHttpInfo) | **PUT** /v1/history/records | Push whole records; the gateway derives the searchable text itself. |
| [**historyRecords**](HistoryApi.md#historyRecords) | **GET** /v1/history/records | WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included. |
| [**historyRecordsWithHttpInfo**](HistoryApi.md#historyRecordsWithHttpInfo) | **GET** /v1/history/records | WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included. |
| [**historyRelated**](HistoryApi.md#historyRelated) | **GET** /v1/history/related | The records about the same thing as one record, then leads. |
| [**historyRelatedWithHttpInfo**](HistoryApi.md#historyRelatedWithHttpInfo) | **GET** /v1/history/related | The records about the same thing as one record, then leads. |
| [**historyResearch**](HistoryApi.md#historyResearch) | **POST** /v1/research | A question about the person&#39;s own data, researched over the whole store. |
| [**historyResearchWithHttpInfo**](HistoryApi.md#historyResearchWithHttpInfo) | **POST** /v1/research | A question about the person&#39;s own data, researched over the whole store. |
| [**historySearch**](HistoryApi.md#historySearch) | **POST** /v1/history/search | One keyword query over the warm index. |
| [**historySearchWithHttpInfo**](HistoryApi.md#historySearchWithHttpInfo) | **POST** /v1/history/search | One keyword query over the warm index. |
| [**historySmartSearch**](HistoryApi.md#historySmartSearch) | **POST** /v1/history/smart-search | Several phrasings at once, rank-fused; briefs lead. |
| [**historySmartSearchWithHttpInfo**](HistoryApi.md#historySmartSearchWithHttpInfo) | **POST** /v1/history/smart-search | Several phrasings at once, rank-fused; briefs lead. |
| [**historyStatus**](HistoryApi.md#historyStatus) | **GET** /v1/history/status | Size and freshness of the warm index (and the lossless tier from 0.10.0). |
| [**historyStatusWithHttpInfo**](HistoryApi.md#historyStatusWithHttpInfo) | **GET** /v1/history/status | Size and freshness of the warm index (and the lossless tier from 0.10.0). |
| [**historyStream**](HistoryApi.md#historyStream) | **GET** /v1/history/stream | Live record changes — &#x60;hello&#x60; once, then a &#x60;records&#x60; event per change. |
| [**historyStreamWithHttpInfo**](HistoryApi.md#historyStreamWithHttpInfo) | **GET** /v1/history/stream | Live record changes — &#x60;hello&#x60; once, then a &#x60;records&#x60; event per change. |



## historyFacets

> HistoryFacets200Response historyFacets(id)

One meeting, chat or note&#39;s facets and its guide.

Read from the record itself, by rule (no model): who spoke and how much, what each line does (decides, takes on, asks, leaves unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern), what it carries, its topics — and the guide built from them: what was decided, what is owed by whom, what was disputed, the questions left open, who led each part, the longest back-and-forths, counted facets whose values select the record&#39;s lines. Every line names its unit indices. A personal read, gated as every history read is. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        String id = "id_example"; // String | 
        try {
            HistoryFacets200Response result = apiInstance.historyFacets(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyFacets");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | **String**|  | |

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

## historyFacetsWithHttpInfo

> ApiResponse<HistoryFacets200Response> historyFacetsWithHttpInfo(id)

One meeting, chat or note&#39;s facets and its guide.

Read from the record itself, by rule (no model): who spoke and how much, what each line does (decides, takes on, asks, leaves unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern), what it carries, its topics — and the guide built from them: what was decided, what is owed by whom, what was disputed, the questions left open, who led each part, the longest back-and-forths, counted facets whose values select the record&#39;s lines. Every line names its unit indices. A personal read, gated as every history read is. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        String id = "id_example"; // String | 
        try {
            ApiResponse<HistoryFacets200Response> response = apiInstance.historyFacetsWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyFacets");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | **String**|  | |

### Return type

ApiResponse<[**HistoryFacets200Response**](HistoryFacets200Response.md)>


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


## historyGet

> HistoryGet200Response historyGet(id, maxChars, offset)

One full warm record, optionally paged by characters.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        String id = "id_example"; // String | 
        Integer maxChars = 56; // Integer | Page a long transcript instead of pulling it all.
        Integer offset = 0; // Integer | 
        try {
            HistoryGet200Response result = apiInstance.historyGet(id, maxChars, offset);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyGet");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | **String**|  | |
| **maxChars** | **Integer**| Page a long transcript instead of pulling it all. | [optional] |
| **offset** | **Integer**|  | [optional] [default to 0] |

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

## historyGetWithHttpInfo

> ApiResponse<HistoryGet200Response> historyGetWithHttpInfo(id, maxChars, offset)

One full warm record, optionally paged by characters.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        String id = "id_example"; // String | 
        Integer maxChars = 56; // Integer | Page a long transcript instead of pulling it all.
        Integer offset = 0; // Integer | 
        try {
            ApiResponse<HistoryGet200Response> response = apiInstance.historyGetWithHttpInfo(id, maxChars, offset);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyGet");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | **String**|  | |
| **maxChars** | **Integer**| Page a long transcript instead of pulling it all. | [optional] |
| **offset** | **Integer**|  | [optional] [default to 0] |

### Return type

ApiResponse<[**HistoryGet200Response**](HistoryGet200Response.md)>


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


## historyIndexSweep

> HistoryIndexSweep200Response historyIndexSweep(historyIndexSweepRequest)

Find (and with &#x60;apply&#x60;, remove) index entries whose source is gone.

When a source is deleted (a chat, note, meeting or brief; a knowledge base or one of its documents), every index built from it goes with it. This sweep finds what an older build left behind, by the shared rule (events source-purge.js): a search entry, an earlier note version or a title kept for a record the library holds as a tombstone; a binder member that is a tombstone; a base&#39;s passages, vectors and proposed notes of a document it no longer holds; a base folder that is only the sync state of a bucket source no longer configured; the audio kept of a meeting that is a tombstone (0.238.0+, &#x60;kept-audio&#x60;). Entries whose source is merely not here (not synced yet, pushed to the flat index only) are counted under &#x60;ambiguous&#x60; and never removed. A dry run unless &#x60;apply&#x60; is true. Never removes a source and never reads a backup. Counts only — no id, title or text. The owner on this computer only. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure API key authorization: tokenHeader
        ApiKeyAuth tokenHeader = (ApiKeyAuth) defaultClient.getAuthentication("tokenHeader");
        tokenHeader.setApiKey("YOUR API KEY");
        // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
        //tokenHeader.setApiKeyPrefix("Token");

        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        HistoryIndexSweepRequest historyIndexSweepRequest = new HistoryIndexSweepRequest(); // HistoryIndexSweepRequest | 
        try {
            HistoryIndexSweep200Response result = apiInstance.historyIndexSweep(historyIndexSweepRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyIndexSweep");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **historyIndexSweepRequest** | [**HistoryIndexSweepRequest**](HistoryIndexSweepRequest.md)|  | [optional] |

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

## historyIndexSweepWithHttpInfo

> ApiResponse<HistoryIndexSweep200Response> historyIndexSweepWithHttpInfo(historyIndexSweepRequest)

Find (and with &#x60;apply&#x60;, remove) index entries whose source is gone.

When a source is deleted (a chat, note, meeting or brief; a knowledge base or one of its documents), every index built from it goes with it. This sweep finds what an older build left behind, by the shared rule (events source-purge.js): a search entry, an earlier note version or a title kept for a record the library holds as a tombstone; a binder member that is a tombstone; a base&#39;s passages, vectors and proposed notes of a document it no longer holds; a base folder that is only the sync state of a bucket source no longer configured; the audio kept of a meeting that is a tombstone (0.238.0+, &#x60;kept-audio&#x60;). Entries whose source is merely not here (not synced yet, pushed to the flat index only) are counted under &#x60;ambiguous&#x60; and never removed. A dry run unless &#x60;apply&#x60; is true. Never removes a source and never reads a backup. Counts only — no id, title or text. The owner on this computer only. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure API key authorization: tokenHeader
        ApiKeyAuth tokenHeader = (ApiKeyAuth) defaultClient.getAuthentication("tokenHeader");
        tokenHeader.setApiKey("YOUR API KEY");
        // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
        //tokenHeader.setApiKeyPrefix("Token");

        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        HistoryIndexSweepRequest historyIndexSweepRequest = new HistoryIndexSweepRequest(); // HistoryIndexSweepRequest | 
        try {
            ApiResponse<HistoryIndexSweep200Response> response = apiInstance.historyIndexSweepWithHttpInfo(historyIndexSweepRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyIndexSweep");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **historyIndexSweepRequest** | [**HistoryIndexSweepRequest**](HistoryIndexSweepRequest.md)|  | [optional] |

### Return type

ApiResponse<[**HistoryIndexSweep200Response**](HistoryIndexSweep200Response.md)>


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


## historyIngest

> HistoryIngest200Response historyIngest(ingestRequest)

Push flattened (lossy) records into the warm index.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure API key authorization: tokenHeader
        ApiKeyAuth tokenHeader = (ApiKeyAuth) defaultClient.getAuthentication("tokenHeader");
        tokenHeader.setApiKey("YOUR API KEY");
        // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
        //tokenHeader.setApiKeyPrefix("Token");

        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        IngestRequest ingestRequest = new IngestRequest(); // IngestRequest | 
        try {
            HistoryIngest200Response result = apiInstance.historyIngest(ingestRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyIngest");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **ingestRequest** | [**IngestRequest**](IngestRequest.md)|  | |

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

## historyIngestWithHttpInfo

> ApiResponse<HistoryIngest200Response> historyIngestWithHttpInfo(ingestRequest)

Push flattened (lossy) records into the warm index.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure API key authorization: tokenHeader
        ApiKeyAuth tokenHeader = (ApiKeyAuth) defaultClient.getAuthentication("tokenHeader");
        tokenHeader.setApiKey("YOUR API KEY");
        // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
        //tokenHeader.setApiKeyPrefix("Token");

        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        IngestRequest ingestRequest = new IngestRequest(); // IngestRequest | 
        try {
            ApiResponse<HistoryIngest200Response> response = apiInstance.historyIngestWithHttpInfo(ingestRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyIngest");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **ingestRequest** | [**IngestRequest**](IngestRequest.md)|  | |

### Return type

ApiResponse<[**HistoryIngest200Response**](HistoryIngest200Response.md)>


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


## historyLinks

> HistoryLinks200Response historyLinks(kind)

Which records are about the same thing, and the named groups they make.

The library&#39;s links, worked out here once for every client from the records themselves; nothing is sent anywhere. Each link once, with its strength; each group — three records or more, nearly all joined with each other — under a topic that fits every one of them (a group nothing names is left out: its records keep their links). Record ids and group names only, never a title or text. &#x60;ready: false&#x60; until the first run over the library has ended. A deleted record leaves no link and no place in a group. A personal read, gated as every history read is. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        String kind = "chat"; // String | Links and groups among records of one kind; all kinds when absent.
        try {
            HistoryLinks200Response result = apiInstance.historyLinks(kind);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyLinks");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **kind** | **String**| Links and groups among records of one kind; all kinds when absent. | [optional] [enum: chat, meeting, note] |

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

## historyLinksWithHttpInfo

> ApiResponse<HistoryLinks200Response> historyLinksWithHttpInfo(kind)

Which records are about the same thing, and the named groups they make.

The library&#39;s links, worked out here once for every client from the records themselves; nothing is sent anywhere. Each link once, with its strength; each group — three records or more, nearly all joined with each other — under a topic that fits every one of them (a group nothing names is left out: its records keep their links). Record ids and group names only, never a title or text. &#x60;ready: false&#x60; until the first run over the library has ended. A deleted record leaves no link and no place in a group. A personal read, gated as every history read is. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        String kind = "chat"; // String | Links and groups among records of one kind; all kinds when absent.
        try {
            ApiResponse<HistoryLinks200Response> response = apiInstance.historyLinksWithHttpInfo(kind);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyLinks");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **kind** | **String**| Links and groups among records of one kind; all kinds when absent. | [optional] [enum: chat, meeting, note] |

### Return type

ApiResponse<[**HistoryLinks200Response**](HistoryLinks200Response.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The links and the groups. |  -  |


## historyList

> HistoryPage historyList(limit, offset, type)

A page of the warm index — metadata only, no bodies.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        Integer limit = 50; // Integer | 
        Integer offset = 0; // Integer | 
        RecordType type = RecordType.fromValue("chat"); // RecordType | 
        try {
            HistoryPage result = apiInstance.historyList(limit, offset, type);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyList");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **limit** | **Integer**|  | [optional] [default to 50] |
| **offset** | **Integer**|  | [optional] [default to 0] |
| **type** | [**RecordType**](.md)|  | [optional] [enum: chat, note, meeting, brief] |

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

## historyListWithHttpInfo

> ApiResponse<HistoryPage> historyListWithHttpInfo(limit, offset, type)

A page of the warm index — metadata only, no bodies.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        Integer limit = 50; // Integer | 
        Integer offset = 0; // Integer | 
        RecordType type = RecordType.fromValue("chat"); // RecordType | 
        try {
            ApiResponse<HistoryPage> response = apiInstance.historyListWithHttpInfo(limit, offset, type);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyList");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **limit** | **Integer**|  | [optional] [default to 50] |
| **offset** | **Integer**|  | [optional] [default to 0] |
| **type** | [**RecordType**](.md)|  | [optional] [enum: chat, note, meeting, brief] |

### Return type

ApiResponse<[**HistoryPage**](HistoryPage.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The page. |  -  |


## historyPutRecords

> PutRecordsResponse historyPutRecords(putRecordsRequest)

Push whole records; the gateway derives the searchable text itself.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure API key authorization: tokenHeader
        ApiKeyAuth tokenHeader = (ApiKeyAuth) defaultClient.getAuthentication("tokenHeader");
        tokenHeader.setApiKey("YOUR API KEY");
        // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
        //tokenHeader.setApiKeyPrefix("Token");

        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        PutRecordsRequest putRecordsRequest = new PutRecordsRequest(); // PutRecordsRequest | 
        try {
            PutRecordsResponse result = apiInstance.historyPutRecords(putRecordsRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyPutRecords");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **putRecordsRequest** | [**PutRecordsRequest**](PutRecordsRequest.md)|  | |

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

## historyPutRecordsWithHttpInfo

> ApiResponse<PutRecordsResponse> historyPutRecordsWithHttpInfo(putRecordsRequest)

Push whole records; the gateway derives the searchable text itself.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure API key authorization: tokenHeader
        ApiKeyAuth tokenHeader = (ApiKeyAuth) defaultClient.getAuthentication("tokenHeader");
        tokenHeader.setApiKey("YOUR API KEY");
        // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
        //tokenHeader.setApiKeyPrefix("Token");

        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        PutRecordsRequest putRecordsRequest = new PutRecordsRequest(); // PutRecordsRequest | 
        try {
            ApiResponse<PutRecordsResponse> response = apiInstance.historyPutRecordsWithHttpInfo(putRecordsRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyPutRecords");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **putRecordsRequest** | [**PutRecordsRequest**](PutRecordsRequest.md)|  | |

### Return type

ApiResponse<[**PutRecordsResponse**](PutRecordsResponse.md)>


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


## historyRecords

> RecordsPage historyRecords(since, cursor, limit, kind, bytes, afterRev)

WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.

The lossless tier. A gateway without the SQLite store answers 501.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        Long since = 0L; // Long | A stamp (ms since epoch) from a previous page's `newest`.
        String cursor = "cursor_example"; // String | Opaque; from the previous page.
        Integer limit = 200; // Integer | 
        String kind = "kind_example"; // String | 
        Integer bytes = 0; // Integer | Caps the page by the records' stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 = no cap.
        Long afterRev = 56L; // Long | Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. `next` is then the last revision served, and `rev` the newest there is.
        try {
            RecordsPage result = apiInstance.historyRecords(since, cursor, limit, kind, bytes, afterRev);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyRecords");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **since** | **Long**| A stamp (ms since epoch) from a previous page&#39;s &#x60;newest&#x60;. | [optional] [default to 0] |
| **cursor** | **String**| Opaque; from the previous page. | [optional] |
| **limit** | **Integer**|  | [optional] [default to 200] |
| **kind** | **String**|  | [optional] |
| **bytes** | **Integer**| Caps the page by the records&#39; stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 &#x3D; no cap. | [optional] [default to 0] |
| **afterRev** | **Long**| Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. &#x60;next&#x60; is then the last revision served, and &#x60;rev&#x60; the newest there is. | [optional] |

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

## historyRecordsWithHttpInfo

> ApiResponse<RecordsPage> historyRecordsWithHttpInfo(since, cursor, limit, kind, bytes, afterRev)

WHOLE records changed after a stamp, oldest first, paged by cursor, tombstones included.

The lossless tier. A gateway without the SQLite store answers 501.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        Long since = 0L; // Long | A stamp (ms since epoch) from a previous page's `newest`.
        String cursor = "cursor_example"; // String | Opaque; from the previous page.
        Integer limit = 200; // Integer | 
        String kind = "kind_example"; // String | 
        Integer bytes = 0; // Integer | Caps the page by the records' stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 = no cap.
        Long afterRev = 56L; // Long | Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. `next` is then the last revision served, and `rev` the newest there is.
        try {
            ApiResponse<RecordsPage> response = apiInstance.historyRecordsWithHttpInfo(since, cursor, limit, kind, bytes, afterRev);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyRecords");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **since** | **Long**| A stamp (ms since epoch) from a previous page&#39;s &#x60;newest&#x60;. | [optional] [default to 0] |
| **cursor** | **String**| Opaque; from the previous page. | [optional] |
| **limit** | **Integer**|  | [optional] [default to 200] |
| **kind** | **String**|  | [optional] |
| **bytes** | **Integer**| Caps the page by the records&#39; stored size too (gateway 0.62.0+; an older one ignores it). The first record always comes, so a page is never empty. 0 &#x3D; no cap. | [optional] [default to 0] |
| **afterRev** | **Long**| Pages in REVISION order instead (gateway 0.63.0+): every write after this revision, the order the gateway took them in, no device clock involved. &#x60;next&#x60; is then the last revision served, and &#x60;rev&#x60; the newest there is. | [optional] |

### Return type

ApiResponse<[**RecordsPage**](RecordsPage.md)>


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


## historyRelated

> HistoryRelated200Response historyRelated(id, limit)

The records about the same thing as one record, then leads.

First the records the library&#39;s links join it to (&#x60;joined: true&#x60;, gateway 0.246.0) — judged over their words, their nearness in time and, with the on-device embedding model, their meaning. Then, up to &#x60;limit&#x60;, records that only share its words and may be another matter (&#x60;joined: false&#x60;). A list a person reads shows the joined ones. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        String id = "id_example"; // String | 
        Integer limit = 5; // Integer | 
        try {
            HistoryRelated200Response result = apiInstance.historyRelated(id, limit);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyRelated");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | **String**|  | |
| **limit** | **Integer**|  | [optional] [default to 5] |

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

## historyRelatedWithHttpInfo

> ApiResponse<HistoryRelated200Response> historyRelatedWithHttpInfo(id, limit)

The records about the same thing as one record, then leads.

First the records the library&#39;s links join it to (&#x60;joined: true&#x60;, gateway 0.246.0) — judged over their words, their nearness in time and, with the on-device embedding model, their meaning. Then, up to &#x60;limit&#x60;, records that only share its words and may be another matter (&#x60;joined: false&#x60;). A list a person reads shows the joined ones. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        String id = "id_example"; // String | 
        Integer limit = 5; // Integer | 
        try {
            ApiResponse<HistoryRelated200Response> response = apiInstance.historyRelatedWithHttpInfo(id, limit);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyRelated");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | **String**|  | |
| **limit** | **Integer**|  | [optional] [default to 5] |

### Return type

ApiResponse<[**HistoryRelated200Response**](HistoryRelated200Response.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Neighbours. |  -  |


## historyResearch

> ResearchResponse historyResearch(researchRequest)

A question about the person&#39;s own data, researched over the whole store.

The shared bounded loop over the warm store: the question is framed (kind of record, people named, dates, the latest or the first, a count, counts per person or per month/week/day), every matching record is queried — sorted by date when it asks for the last one, counted when it asks how many — the top records are read in full, and the result carries what was searched, found and read, plus &#x60;attachment&#x60;: one block to hand a model, with record ids to cite. Pass &#x60;next&#x60; back as &#x60;previous&#x60; to continue the question (\&quot;no, even later\&quot;, \&quot;what was it about\&quot;). Open like the other history reads; naming a &#x60;model&#x60; (to condense long records and check the evidence) runs a model on the caller&#39;s behalf and needs the gateway token. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        ResearchRequest researchRequest = new ResearchRequest(); // ResearchRequest | 
        try {
            ResearchResponse result = apiInstance.historyResearch(researchRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyResearch");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **researchRequest** | [**ResearchRequest**](ResearchRequest.md)|  | |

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

## historyResearchWithHttpInfo

> ApiResponse<ResearchResponse> historyResearchWithHttpInfo(researchRequest)

A question about the person&#39;s own data, researched over the whole store.

The shared bounded loop over the warm store: the question is framed (kind of record, people named, dates, the latest or the first, a count, counts per person or per month/week/day), every matching record is queried — sorted by date when it asks for the last one, counted when it asks how many — the top records are read in full, and the result carries what was searched, found and read, plus &#x60;attachment&#x60;: one block to hand a model, with record ids to cite. Pass &#x60;next&#x60; back as &#x60;previous&#x60; to continue the question (\&quot;no, even later\&quot;, \&quot;what was it about\&quot;). Open like the other history reads; naming a &#x60;model&#x60; (to condense long records and check the evidence) runs a model on the caller&#39;s behalf and needs the gateway token. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        ResearchRequest researchRequest = new ResearchRequest(); // ResearchRequest | 
        try {
            ApiResponse<ResearchResponse> response = apiInstance.historyResearchWithHttpInfo(researchRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyResearch");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **researchRequest** | [**ResearchRequest**](ResearchRequest.md)|  | |

### Return type

ApiResponse<[**ResearchResponse**](ResearchResponse.md)>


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


## historySearch

> SearchResponse historySearch(searchRequest)

One keyword query over the warm index.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        SearchRequest searchRequest = new SearchRequest(); // SearchRequest | 
        try {
            SearchResponse result = apiInstance.historySearch(searchRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historySearch");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **searchRequest** | [**SearchRequest**](SearchRequest.md)|  | |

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

## historySearchWithHttpInfo

> ApiResponse<SearchResponse> historySearchWithHttpInfo(searchRequest)

One keyword query over the warm index.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        SearchRequest searchRequest = new SearchRequest(); // SearchRequest | 
        try {
            ApiResponse<SearchResponse> response = apiInstance.historySearchWithHttpInfo(searchRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historySearch");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **searchRequest** | [**SearchRequest**](SearchRequest.md)|  | |

### Return type

ApiResponse<[**SearchResponse**](SearchResponse.md)>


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


## historySmartSearch

> SmartSearchResponse historySmartSearch(smartSearchRequest)

Several phrasings at once, rank-fused; briefs lead.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        SmartSearchRequest smartSearchRequest = new SmartSearchRequest(); // SmartSearchRequest | 
        try {
            SmartSearchResponse result = apiInstance.historySmartSearch(smartSearchRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historySmartSearch");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **smartSearchRequest** | [**SmartSearchRequest**](SmartSearchRequest.md)|  | |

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

## historySmartSearchWithHttpInfo

> ApiResponse<SmartSearchResponse> historySmartSearchWithHttpInfo(smartSearchRequest)

Several phrasings at once, rank-fused; briefs lead.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        SmartSearchRequest smartSearchRequest = new SmartSearchRequest(); // SmartSearchRequest | 
        try {
            ApiResponse<SmartSearchResponse> response = apiInstance.historySmartSearchWithHttpInfo(smartSearchRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historySmartSearch");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **smartSearchRequest** | [**SmartSearchRequest**](SmartSearchRequest.md)|  | |

### Return type

ApiResponse<[**SmartSearchResponse**](SmartSearchResponse.md)>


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


## historyStatus

> HistoryStatus historyStatus()

Size and freshness of the warm index (and the lossless tier from 0.10.0).

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        try {
            HistoryStatus result = apiInstance.historyStatus();
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyStatus");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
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

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Status. |  -  |

## historyStatusWithHttpInfo

> ApiResponse<HistoryStatus> historyStatusWithHttpInfo()

Size and freshness of the warm index (and the lossless tier from 0.10.0).

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        try {
            ApiResponse<HistoryStatus> response = apiInstance.historyStatusWithHttpInfo();
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyStatus");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

ApiResponse<[**HistoryStatus**](HistoryStatus.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Status. |  -  |


## historyStream

> String historyStream()

Live record changes — &#x60;hello&#x60; once, then a &#x60;records&#x60; event per change.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        try {
            String result = apiInstance.historyStream();
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyStream");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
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

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | &#x60;event: hello&#x60; &#x60;{ newest, size, version }&#x60;, then &#x60;event: records&#x60; &#x60;{ newest, size, ids, at }&#x60;; a comment ping every 25 s. |  -  |
| **501** | An error, in the gateway&#39;s words. |  -  |

## historyStreamWithHttpInfo

> ApiResponse<String> historyStreamWithHttpInfo()

Live record changes — &#x60;hello&#x60; once, then a &#x60;records&#x60; event per change.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.HistoryApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        HistoryApi apiInstance = new HistoryApi(defaultClient);
        try {
            ApiResponse<String> response = apiInstance.historyStreamWithHttpInfo();
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling HistoryApi#historyStream");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

ApiResponse<**String**>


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

