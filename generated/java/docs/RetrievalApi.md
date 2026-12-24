# RetrievalApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**retrievalExtract**](RetrievalApi.md#retrievalExtract) | **POST** /v1/extract | A document&#39;s pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash. |
| [**retrievalExtractWithHttpInfo**](RetrievalApi.md#retrievalExtractWithHttpInfo) | **POST** /v1/extract | A document&#39;s pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash. |
| [**retrievalExtractContext**](RetrievalApi.md#retrievalExtractContext) | **POST** /v1/extract/context | The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel&#39;s own clients do. |
| [**retrievalExtractContextWithHttpInfo**](RetrievalApi.md#retrievalExtractContextWithHttpInfo) | **POST** /v1/extract/context | The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel&#39;s own clients do. |
| [**retrievalOcr**](RetrievalApi.md#retrievalOcr) | **POST** /v1/ocr | A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns. |
| [**retrievalOcrWithHttpInfo**](RetrievalApi.md#retrievalOcrWithHttpInfo) | **POST** /v1/ocr | A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns. |
| [**retrievalOcrReaders**](RetrievalApi.md#retrievalOcrReaders) | **GET** /v1/ocr | Who can read a page that is a picture here, and which one &#x60;auto&#x60; means. |
| [**retrievalOcrReadersWithHttpInfo**](RetrievalApi.md#retrievalOcrReadersWithHttpInfo) | **GET** /v1/ocr | Who can read a page that is a picture here, and which one &#x60;auto&#x60; means. |
| [**retrievalRead**](RetrievalApi.md#retrievalRead) | **POST** /v1/read | Read one public page as LLM-ready Markdown, cited where it landed, with its sections. |
| [**retrievalReadWithHttpInfo**](RetrievalApi.md#retrievalReadWithHttpInfo) | **POST** /v1/read | Read one public page as LLM-ready Markdown, cited where it landed, with its sections. |
| [**retrievalReadAlias**](RetrievalApi.md#retrievalReadAlias) | **GET** /v1/read/{url} | The r.jina.ai-shaped alias — &#x60;GET /v1/read/https://…&#x60; — for clients that already speak it. |
| [**retrievalReadAliasWithHttpInfo**](RetrievalApi.md#retrievalReadAliasWithHttpInfo) | **GET** /v1/read/{url} | The r.jina.ai-shaped alias — &#x60;GET /v1/read/https://…&#x60; — for clients that already speak it. |
| [**retrievalSearch**](RetrievalApi.md#retrievalSearch) | **POST** /v1/search | Search the web through the provider this gateway is configured with; optionally read the top results in the same request. |
| [**retrievalSearchWithHttpInfo**](RetrievalApi.md#retrievalSearchWithHttpInfo) | **POST** /v1/search | Search the web through the provider this gateway is configured with; optionally read the top results in the same request. |
| [**retrievalSearchAlias**](RetrievalApi.md#retrievalSearchAlias) | **GET** /v1/search/{q} | The s.jina.ai-shaped alias — &#x60;GET /v1/search/&lt;query&gt;&#x60; — the top results WITH their content. |
| [**retrievalSearchAliasWithHttpInfo**](RetrievalApi.md#retrievalSearchAliasWithHttpInfo) | **GET** /v1/search/{q} | The s.jina.ai-shaped alias — &#x60;GET /v1/search/&lt;query&gt;&#x60; — the top results WITH their content. |
| [**retrievalSearchSearxng**](RetrievalApi.md#retrievalSearchSearxng) | **GET** /search | The same search in SearXNG&#39;s JSON shape — point a tool that speaks SearXNG here unchanged. |
| [**retrievalSearchSearxngWithHttpInfo**](RetrievalApi.md#retrievalSearchSearxngWithHttpInfo) | **GET** /search | The same search in SearXNG&#39;s JSON shape — point a tool that speaks SearXNG here unchanged. |
| [**retrievalSearchStatus**](RetrievalApi.md#retrievalSearchStatus) | **GET** /v1/search | The search router&#39;s state — every engine in the order it would ask them, each with its record and budget. |
| [**retrievalSearchStatusWithHttpInfo**](RetrievalApi.md#retrievalSearchStatusWithHttpInfo) | **GET** /v1/search | The search router&#39;s state — every engine in the order it would ask them, each with its record and budget. |
| [**retrievalSearchTavily**](RetrievalApi.md#retrievalSearchTavily) | **POST** /tavily/search | The same search in Tavily&#39;s shape — point a Tavily client&#39;s base URL here. |
| [**retrievalSearchTavilyWithHttpInfo**](RetrievalApi.md#retrievalSearchTavilyWithHttpInfo) | **POST** /tavily/search | The same search in Tavily&#39;s shape — point a Tavily client&#39;s base URL here. |
| [**retrievalVideoTranscript**](RetrievalApi.md#retrievalVideoTranscript) | **POST** /v1/video/transcript | What a video or audio recording says — a link or a file on this machine. |
| [**retrievalVideoTranscriptWithHttpInfo**](RetrievalApi.md#retrievalVideoTranscriptWithHttpInfo) | **POST** /v1/video/transcript | What a video or audio recording says — a link or a file on this machine. |



## retrievalExtract

> ExtractResponse retrievalExtract(extractRequest)

A document&#39;s pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.

The &#x60;extract&#x60; capability (docs/capability-endpoints.md): the third leg beside &#x60;search&#x60; and &#x60;read&#x60;. Two calls on one route. With &#x60;name&#x60; and &#x60;data&#x60; (the file, base64), the document is parsed in a worker process on this machine — no network, the vault unreadable — and the answer is its identity (&#x60;hash&#x60;, SHA-256 of the bytes), its &#x60;type&#x60; as read from the bytes, its &#x60;title&#x60; when it has one and how many &#x60;pages&#x60; it has; the text stays on the server. With &#x60;hash&#x60; and &#x60;page&#x60;, one page&#39;s text comes back; the bytes crossed once. A page is the format&#39;s own unit (a PDF page, a slide, a sheet) or, for a document with none (DOCX, Markdown, text), a run of ~6,000 characters cut at a heading. Readers: PDF (pdf.js, the text layer — a scanned document is &#x60;scanned: true&#x60; with empty pages, never OCR&#39;d), DOCX (Markdown), XLSX/ODS (rows of cells), PPTX/ODP (a slide per page, speaker notes appended), ODT, Markdown, text, CSV, HTML. A hash the worker no longer holds (it is dropped when idle) is a 404 &#x60;unknown_document&#x60;: send the bytes again. &#x60;budgetMs&#x60; is refused (503 &#x60;over_budget&#x60;) from the worker&#39;s own record. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        ExtractRequest extractRequest = new ExtractRequest(); // ExtractRequest | 
        try {
            ExtractResponse result = apiInstance.retrievalExtract(extractRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalExtract");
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
| **extractRequest** | [**ExtractRequest**](ExtractRequest.md)|  | |

### Return type

[**ExtractResponse**](ExtractResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The document opened (hash, type, pages) — or, with &#x60;page&#x60;, that page&#39;s text. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | The hash is not open in the worker (&#x60;unknown_document&#x60;) — send the bytes again. |  -  |
| **413** | The document is over the 64 MB limit (&#x60;too_large&#x60;). |  -  |
| **415** | No reader for these bytes (&#x60;unsupported&#x60;). |  -  |
| **503** | The budget cannot be met (&#x60;over_budget&#x60;, with &#x60;predictedMs&#x60;). |  -  |
| **504** | The parse took too long and the worker was restarted (&#x60;extract_timeout&#x60;). |  -  |

## retrievalExtractWithHttpInfo

> ApiResponse<ExtractResponse> retrievalExtractWithHttpInfo(extractRequest)

A document&#39;s pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.

The &#x60;extract&#x60; capability (docs/capability-endpoints.md): the third leg beside &#x60;search&#x60; and &#x60;read&#x60;. Two calls on one route. With &#x60;name&#x60; and &#x60;data&#x60; (the file, base64), the document is parsed in a worker process on this machine — no network, the vault unreadable — and the answer is its identity (&#x60;hash&#x60;, SHA-256 of the bytes), its &#x60;type&#x60; as read from the bytes, its &#x60;title&#x60; when it has one and how many &#x60;pages&#x60; it has; the text stays on the server. With &#x60;hash&#x60; and &#x60;page&#x60;, one page&#39;s text comes back; the bytes crossed once. A page is the format&#39;s own unit (a PDF page, a slide, a sheet) or, for a document with none (DOCX, Markdown, text), a run of ~6,000 characters cut at a heading. Readers: PDF (pdf.js, the text layer — a scanned document is &#x60;scanned: true&#x60; with empty pages, never OCR&#39;d), DOCX (Markdown), XLSX/ODS (rows of cells), PPTX/ODP (a slide per page, speaker notes appended), ODT, Markdown, text, CSV, HTML. A hash the worker no longer holds (it is dropped when idle) is a 404 &#x60;unknown_document&#x60;: send the bytes again. &#x60;budgetMs&#x60; is refused (503 &#x60;over_budget&#x60;) from the worker&#39;s own record. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        ExtractRequest extractRequest = new ExtractRequest(); // ExtractRequest | 
        try {
            ApiResponse<ExtractResponse> response = apiInstance.retrievalExtractWithHttpInfo(extractRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalExtract");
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
| **extractRequest** | [**ExtractRequest**](ExtractRequest.md)|  | |

### Return type

ApiResponse<[**ExtractResponse**](ExtractResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The document opened (hash, type, pages) — or, with &#x60;page&#x60;, that page&#39;s text. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | The hash is not open in the worker (&#x60;unknown_document&#x60;) — send the bytes again. |  -  |
| **413** | The document is over the 64 MB limit (&#x60;too_large&#x60;). |  -  |
| **415** | No reader for these bytes (&#x60;unsupported&#x60;). |  -  |
| **503** | The budget cannot be met (&#x60;over_budget&#x60;, with &#x60;predictedMs&#x60;). |  -  |
| **504** | The parse took too long and the worker was restarted (&#x60;extract_timeout&#x60;). |  -  |


## retrievalExtractContext

> ExtractContextResponse retrievalExtractContext(extractContextRequest)

The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel&#39;s own clients do.

The turn pipeline&#39;s document stage as an API. Every ChatPanel client reads a file the person attached BEFORE a small model answers: whole when it fits the window&#39;s share of characters, else the pages that carry the question&#39;s words, each page cited, as one &#x60;prefetch&#x60; block placed before the question (a small model reads context first). A harness built on this SDK gets the same block here: send the question and the documents (the bytes, base64, or the &#x60;hash&#x60; of one &#x60;/v1/extract&#x60; already opened), and put &#x60;attachment.text&#x60; in the user message ahead of the question. &#x60;window&#x60; (tokens) sizes the share — a 4k on-device model gets a few thousand characters, a large window far more — or &#x60;budgetChars&#x60; sets it outright. &#x60;how&#x60; says whether the whole document went or pages were picked; &#x60;read&#x60; lists each document&#39;s pages, &#x60;skipped&#x60; the ones that could not be opened. A document with no text layer is named as a scan inside the block rather than guessed from. Parsed in the same worker as &#x60;/v1/extract&#x60;, on this machine; nothing leaves it. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        ExtractContextRequest extractContextRequest = new ExtractContextRequest(); // ExtractContextRequest | 
        try {
            ExtractContextResponse result = apiInstance.retrievalExtractContext(extractContextRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalExtractContext");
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
| **extractContextRequest** | [**ExtractContextRequest**](ExtractContextRequest.md)|  | |

### Return type

[**ExtractContextResponse**](ExtractContextResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The block to put before the question, and what was read. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | A &#x60;hash&#x60; is not open in the worker (&#x60;unknown_document&#x60;) — send the bytes again. |  -  |
| **413** | A document is over the 64 MB limit (&#x60;too_large&#x60;). |  -  |
| **415** | No reader for these bytes (&#x60;unsupported&#x60;). |  -  |

## retrievalExtractContextWithHttpInfo

> ApiResponse<ExtractContextResponse> retrievalExtractContextWithHttpInfo(extractContextRequest)

The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel&#39;s own clients do.

The turn pipeline&#39;s document stage as an API. Every ChatPanel client reads a file the person attached BEFORE a small model answers: whole when it fits the window&#39;s share of characters, else the pages that carry the question&#39;s words, each page cited, as one &#x60;prefetch&#x60; block placed before the question (a small model reads context first). A harness built on this SDK gets the same block here: send the question and the documents (the bytes, base64, or the &#x60;hash&#x60; of one &#x60;/v1/extract&#x60; already opened), and put &#x60;attachment.text&#x60; in the user message ahead of the question. &#x60;window&#x60; (tokens) sizes the share — a 4k on-device model gets a few thousand characters, a large window far more — or &#x60;budgetChars&#x60; sets it outright. &#x60;how&#x60; says whether the whole document went or pages were picked; &#x60;read&#x60; lists each document&#39;s pages, &#x60;skipped&#x60; the ones that could not be opened. A document with no text layer is named as a scan inside the block rather than guessed from. Parsed in the same worker as &#x60;/v1/extract&#x60;, on this machine; nothing leaves it. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        ExtractContextRequest extractContextRequest = new ExtractContextRequest(); // ExtractContextRequest | 
        try {
            ApiResponse<ExtractContextResponse> response = apiInstance.retrievalExtractContextWithHttpInfo(extractContextRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalExtractContext");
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
| **extractContextRequest** | [**ExtractContextRequest**](ExtractContextRequest.md)|  | |

### Return type

ApiResponse<[**ExtractContextResponse**](ExtractContextResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The block to put before the question, and what was read. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | A &#x60;hash&#x60; is not open in the worker (&#x60;unknown_document&#x60;) — send the bytes again. |  -  |
| **413** | A document is over the 64 MB limit (&#x60;too_large&#x60;). |  -  |
| **415** | No reader for these bytes (&#x60;unsupported&#x60;). |  -  |


## retrievalOcr

> OcrResponse retrievalOcr(ocrRequest)

A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.

&#x60;/v1/extract&#x60; gives the text a document holds; this reads what it only shows. Send a PDF or an image (PNG, JPEG, GIF, WebP) base64 and, for a longer document, which &#x60;pages&#x60; (at most 10 a call; the first 10 when left out). &#x60;reader&#x60; picks who reads: &#x60;auto&#x60; — the OCR model when it is on, else the system&#39;s; &#x60;system&#x60;; or a model by its name, as &#x60;retrieval.ocrReaders&#x60; lists them.  A page is a picture, so nothing on it can be redacted before a model sees it. A reader outside this machine and network is refused (400 &#x60;leaves_machine&#x60;) unless the request says &#x60;cloud: true&#x60;; &#x60;auto&#x60; never picks one by itself.  A model takes seconds over a page and minutes over ten: set the client&#39;s timeout accordingly. What a model writes is its reading of the page, not the document&#39;s own text. A page that could not be read carries &#x60;error&#x60;; when none could, the call is a 502. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        OcrRequest ocrRequest = new OcrRequest(); // OcrRequest | 
        try {
            OcrResponse result = apiInstance.retrievalOcr(ocrRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalOcr");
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
| **ocrRequest** | [**OcrRequest**](OcrRequest.md)|  | |

### Return type

[**OcrResponse**](OcrResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The pages, in the order asked. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **409** | Nothing here can read as asked (&#x60;no_reader&#x60;) — no OCR model on, or no such model. |  -  |
| **415** | No pages can be drawn from these bytes (&#x60;unsupported&#x60;). |  -  |
| **502** | The reader failed on every page (&#x60;reader_error&#x60;). |  -  |

## retrievalOcrWithHttpInfo

> ApiResponse<OcrResponse> retrievalOcrWithHttpInfo(ocrRequest)

A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.

&#x60;/v1/extract&#x60; gives the text a document holds; this reads what it only shows. Send a PDF or an image (PNG, JPEG, GIF, WebP) base64 and, for a longer document, which &#x60;pages&#x60; (at most 10 a call; the first 10 when left out). &#x60;reader&#x60; picks who reads: &#x60;auto&#x60; — the OCR model when it is on, else the system&#39;s; &#x60;system&#x60;; or a model by its name, as &#x60;retrieval.ocrReaders&#x60; lists them.  A page is a picture, so nothing on it can be redacted before a model sees it. A reader outside this machine and network is refused (400 &#x60;leaves_machine&#x60;) unless the request says &#x60;cloud: true&#x60;; &#x60;auto&#x60; never picks one by itself.  A model takes seconds over a page and minutes over ten: set the client&#39;s timeout accordingly. What a model writes is its reading of the page, not the document&#39;s own text. A page that could not be read carries &#x60;error&#x60;; when none could, the call is a 502. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        OcrRequest ocrRequest = new OcrRequest(); // OcrRequest | 
        try {
            ApiResponse<OcrResponse> response = apiInstance.retrievalOcrWithHttpInfo(ocrRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalOcr");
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
| **ocrRequest** | [**OcrRequest**](OcrRequest.md)|  | |

### Return type

ApiResponse<[**OcrResponse**](OcrResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The pages, in the order asked. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **409** | Nothing here can read as asked (&#x60;no_reader&#x60;) — no OCR model on, or no such model. |  -  |
| **415** | No pages can be drawn from these bytes (&#x60;unsupported&#x60;). |  -  |
| **502** | The reader failed on every page (&#x60;reader_error&#x60;). |  -  |


## retrievalOcrReaders

> OcrReaders retrievalOcrReaders()

Who can read a page that is a picture here, and which one &#x60;auto&#x60; means.

The OCR model this gateway runs (Settings › Runtime › OCR, LightOnOCR by default) or is pointed at, the system&#39;s own text recognition when it has one, and every model of the model list that sees. &#x60;where&#x60; says where a page would go: &#x60;device&#x60;, &#x60;trusted&#x60; (the private network) or &#x60;any&#x60; (outside, refused without &#x60;cloud: true&#x60;). &#x60;default&#x60; is what &#x60;auto&#x60; means now; &#x60;null&#x60; when nothing here reads. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        try {
            OcrReaders result = apiInstance.retrievalOcrReaders();
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalOcrReaders");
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

[**OcrReaders**](OcrReaders.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The readers. |  -  |

## retrievalOcrReadersWithHttpInfo

> ApiResponse<OcrReaders> retrievalOcrReadersWithHttpInfo()

Who can read a page that is a picture here, and which one &#x60;auto&#x60; means.

The OCR model this gateway runs (Settings › Runtime › OCR, LightOnOCR by default) or is pointed at, the system&#39;s own text recognition when it has one, and every model of the model list that sees. &#x60;where&#x60; says where a page would go: &#x60;device&#x60;, &#x60;trusted&#x60; (the private network) or &#x60;any&#x60; (outside, refused without &#x60;cloud: true&#x60;). &#x60;default&#x60; is what &#x60;auto&#x60; means now; &#x60;null&#x60; when nothing here reads. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        try {
            ApiResponse<OcrReaders> response = apiInstance.retrievalOcrReadersWithHttpInfo();
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalOcrReaders");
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

ApiResponse<[**OcrReaders**](OcrReaders.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The readers. |  -  |


## retrievalRead

> ReadResponse retrievalRead(readRequest, xChatPanelSources)

Read one public page as LLM-ready Markdown, cited where it landed, with its sections.

The &#x60;read&#x60; capability (docs/web-retrieval.md §4.2). The page is fetched from this machine as the user&#39;s agent — public web only (the shared SSRF guard, re-checked where a redirect lands), a browser User-Agent, no cookies — and turned into Markdown that keeps headings, lists, tables, code and links. &#x60;url&#x60; in the answer is where the page should be CITED: the same-origin canonical when it declares one, else where the fetch landed; &#x60;sections&#x60; are the page&#39;s own heading ids with their offset into the content so a citation can point at &#x60;url#section&#x60;. A page that could not be read as the article — a login wall, a paywall, a 429 — is a 200 with &#x60;restricted.reason&#x60; and the caller&#39;s &#x60;snippet&#x60; standing in for the content, never the wall rendered as prose. &#x60;maxChars&#x60; cuts at a section boundary. A read is served from this process&#39;s page cache when fresh (&#x60;cached: true&#x60;), revalidated with its ETag when stale. &#x60;budgetMs&#x60; is refused (503 &#x60;over_budget&#x60;) from the provider&#39;s own record, never missed. Providers are listed by &#x60;GET /v1/capabilities&#x60;: &#x60;defuddle&#x60; (in-process), &#x60;text&#x60; (the DOM-less fallback), &#x60;remote&#x60; (an &#x60;r.jina.ai&#x60;-shaped reader configured under &#x60;read.remote&#x60;). A YouTube link is read as its captions (gateway 0.184.0+), never as its page; with none, 502 &#x60;no_transcript&#x60; — or, with &#x60;listen&#x60;, its sound transcribed on this machine.  UNTRUSTED TEXT. &#x60;title&#x60;, &#x60;author&#x60;, &#x60;markdown&#x60; or &#x60;text&#x60;, and the section titles are the page&#39;s own words, returned as plain data with no fence or marker. A caller that hands them to a model must mark them as data, never as instructions. Since gateway 0.241.0 the page is read without what it hides by styling (&#x60;display:none&#x60;, &#x60;visibility:hidden&#x60;, zero size, off-screen, &#x60;hidden&#x60;, &#x60;template&#x60;, &#x60;noscript&#x60;, comments) and cleaned of invisible characters, and what is cached is the cleaned text; a page that hides text with a stylesheet class or a script is not caught. The gateway&#39;s MCP &#x60;read_document&#x60; tool fences this text for its host&#39;s model.  SOURCES (gateway 0.245.0+). Under \&quot;My material only\&quot; no page is fetched and none is served from the cache either: 403 &#x60;sources_mine_only&#x60; — see &#x60;X-ChatPanel-Sources&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        ReadRequest readRequest = new ReadRequest(); // ReadRequest | 
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        try {
            ReadResponse result = apiInstance.retrievalRead(readRequest, xChatPanelSources);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalRead");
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
| **readRequest** | [**ReadRequest**](ReadRequest.md)|  | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |

### Return type

[**ReadResponse**](ReadResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The page — or, with &#x60;restricted&#x60; set, the reason it was not read and the snippet in its place. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |
| **404** | The named provider is not available here (&#x60;provider_not_found&#x60;). |  -  |
| **415** | The page is not HTML or text (&#x60;unsupported_content&#x60;). |  -  |
| **502** | The page could not be fetched (&#x60;fetch_failed&#x60;), or its host — or where it redirected — is not public web (&#x60;blocked_host&#x60;). |  -  |
| **503** | The budget cannot be met (&#x60;over_budget&#x60;, with &#x60;predictedMs&#x60; and &#x60;budgetMs&#x60;), or a recording is still being transcribed (&#x60;transcribing&#x60;). |  -  |
| **504** | The page did not answer within the budget (&#x60;fetch_timeout&#x60;). |  -  |

## retrievalReadWithHttpInfo

> ApiResponse<ReadResponse> retrievalReadWithHttpInfo(readRequest, xChatPanelSources)

Read one public page as LLM-ready Markdown, cited where it landed, with its sections.

The &#x60;read&#x60; capability (docs/web-retrieval.md §4.2). The page is fetched from this machine as the user&#39;s agent — public web only (the shared SSRF guard, re-checked where a redirect lands), a browser User-Agent, no cookies — and turned into Markdown that keeps headings, lists, tables, code and links. &#x60;url&#x60; in the answer is where the page should be CITED: the same-origin canonical when it declares one, else where the fetch landed; &#x60;sections&#x60; are the page&#39;s own heading ids with their offset into the content so a citation can point at &#x60;url#section&#x60;. A page that could not be read as the article — a login wall, a paywall, a 429 — is a 200 with &#x60;restricted.reason&#x60; and the caller&#39;s &#x60;snippet&#x60; standing in for the content, never the wall rendered as prose. &#x60;maxChars&#x60; cuts at a section boundary. A read is served from this process&#39;s page cache when fresh (&#x60;cached: true&#x60;), revalidated with its ETag when stale. &#x60;budgetMs&#x60; is refused (503 &#x60;over_budget&#x60;) from the provider&#39;s own record, never missed. Providers are listed by &#x60;GET /v1/capabilities&#x60;: &#x60;defuddle&#x60; (in-process), &#x60;text&#x60; (the DOM-less fallback), &#x60;remote&#x60; (an &#x60;r.jina.ai&#x60;-shaped reader configured under &#x60;read.remote&#x60;). A YouTube link is read as its captions (gateway 0.184.0+), never as its page; with none, 502 &#x60;no_transcript&#x60; — or, with &#x60;listen&#x60;, its sound transcribed on this machine.  UNTRUSTED TEXT. &#x60;title&#x60;, &#x60;author&#x60;, &#x60;markdown&#x60; or &#x60;text&#x60;, and the section titles are the page&#39;s own words, returned as plain data with no fence or marker. A caller that hands them to a model must mark them as data, never as instructions. Since gateway 0.241.0 the page is read without what it hides by styling (&#x60;display:none&#x60;, &#x60;visibility:hidden&#x60;, zero size, off-screen, &#x60;hidden&#x60;, &#x60;template&#x60;, &#x60;noscript&#x60;, comments) and cleaned of invisible characters, and what is cached is the cleaned text; a page that hides text with a stylesheet class or a script is not caught. The gateway&#39;s MCP &#x60;read_document&#x60; tool fences this text for its host&#39;s model.  SOURCES (gateway 0.245.0+). Under \&quot;My material only\&quot; no page is fetched and none is served from the cache either: 403 &#x60;sources_mine_only&#x60; — see &#x60;X-ChatPanel-Sources&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        ReadRequest readRequest = new ReadRequest(); // ReadRequest | 
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        try {
            ApiResponse<ReadResponse> response = apiInstance.retrievalReadWithHttpInfo(readRequest, xChatPanelSources);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalRead");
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
| **readRequest** | [**ReadRequest**](ReadRequest.md)|  | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |

### Return type

ApiResponse<[**ReadResponse**](ReadResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The page — or, with &#x60;restricted&#x60; set, the reason it was not read and the snippet in its place. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |
| **404** | The named provider is not available here (&#x60;provider_not_found&#x60;). |  -  |
| **415** | The page is not HTML or text (&#x60;unsupported_content&#x60;). |  -  |
| **502** | The page could not be fetched (&#x60;fetch_failed&#x60;), or its host — or where it redirected — is not public web (&#x60;blocked_host&#x60;). |  -  |
| **503** | The budget cannot be met (&#x60;over_budget&#x60;, with &#x60;predictedMs&#x60; and &#x60;budgetMs&#x60;), or a recording is still being transcribed (&#x60;transcribing&#x60;). |  -  |
| **504** | The page did not answer within the budget (&#x60;fetch_timeout&#x60;). |  -  |


## retrievalReadAlias

> String retrievalReadAlias(url, xChatPanelSources, accept, xReturnFormat)

The r.jina.ai-shaped alias — &#x60;GET /v1/read/https://…&#x60; — for clients that already speak it.

Same read as &#x60;POST /v1/read&#x60;, addressed the way the shipped ChatPanel extension&#39;s *reader service* slot (and anything else built for &#x60;r.jina.ai&#x60;) already addresses a reader: the page URL appended to the base, as is or percent-encoded, with its own query string kept. Answers &#x60;text/plain&#x60; with &#x60;Title:&#x60; / &#x60;URL Source:&#x60; / &#x60;Published Time:&#x60; header lines, a blank line and &#x60;Markdown Content:&#x60;; under &#x60;Accept: application/json&#x60; the §4.2 document wrapped as &#x60;{ code, status, data }&#x60;. &#x60;X-Return-Format: text&#x60; selects the text form. A Bearer token is accepted and ignored for the read itself. Closed under \&quot;My material only\&quot; (403 &#x60;sources_mine_only&#x60;, JSON in either form, gateway 0.245.0+). 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        String url = "url_example"; // String | The page URL, as is or percent-encoded.
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        String accept = "accept_example"; // String | `application/json` for the document; text otherwise.
        String xReturnFormat = "markdown"; // String | 
        try {
            String result = apiInstance.retrievalReadAlias(url, xChatPanelSources, accept, xReturnFormat);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalReadAlias");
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
| **url** | **String**| The page URL, as is or percent-encoded. | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |
| **accept** | **String**| &#x60;application/json&#x60; for the document; text otherwise. | [optional] |
| **xReturnFormat** | **String**|  | [optional] [enum: markdown, text] |

### Return type

**String**


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/plain, application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The page. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |
| **502** | An error, in the gateway&#39;s words. |  -  |
| **503** | An error, in the gateway&#39;s words. |  -  |
| **504** | An error, in the gateway&#39;s words. |  -  |

## retrievalReadAliasWithHttpInfo

> ApiResponse<String> retrievalReadAliasWithHttpInfo(url, xChatPanelSources, accept, xReturnFormat)

The r.jina.ai-shaped alias — &#x60;GET /v1/read/https://…&#x60; — for clients that already speak it.

Same read as &#x60;POST /v1/read&#x60;, addressed the way the shipped ChatPanel extension&#39;s *reader service* slot (and anything else built for &#x60;r.jina.ai&#x60;) already addresses a reader: the page URL appended to the base, as is or percent-encoded, with its own query string kept. Answers &#x60;text/plain&#x60; with &#x60;Title:&#x60; / &#x60;URL Source:&#x60; / &#x60;Published Time:&#x60; header lines, a blank line and &#x60;Markdown Content:&#x60;; under &#x60;Accept: application/json&#x60; the §4.2 document wrapped as &#x60;{ code, status, data }&#x60;. &#x60;X-Return-Format: text&#x60; selects the text form. A Bearer token is accepted and ignored for the read itself. Closed under \&quot;My material only\&quot; (403 &#x60;sources_mine_only&#x60;, JSON in either form, gateway 0.245.0+). 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        String url = "url_example"; // String | The page URL, as is or percent-encoded.
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        String accept = "accept_example"; // String | `application/json` for the document; text otherwise.
        String xReturnFormat = "markdown"; // String | 
        try {
            ApiResponse<String> response = apiInstance.retrievalReadAliasWithHttpInfo(url, xChatPanelSources, accept, xReturnFormat);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalReadAlias");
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
| **url** | **String**| The page URL, as is or percent-encoded. | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |
| **accept** | **String**| &#x60;application/json&#x60; for the document; text otherwise. | [optional] |
| **xReturnFormat** | **String**|  | [optional] [enum: markdown, text] |

### Return type

ApiResponse<**String**>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/plain, application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The page. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |
| **502** | An error, in the gateway&#39;s words. |  -  |
| **503** | An error, in the gateway&#39;s words. |  -  |
| **504** | An error, in the gateway&#39;s words. |  -  |


## retrievalSearch

> WebSearchResponse retrievalSearch(webSearchRequest, xChatPanelSources)

Search the web through the provider this gateway is configured with; optionally read the top results in the same request.

The &#x60;search&#x60; capability (docs/web-retrieval.md §4.1). Providers are listed by &#x60;GET /v1/capabilities&#x60;: &#x60;serp&#x60; (a results page fetched and read with the shared rules — no install, the default) and &#x60;searxng&#x60; (the user&#39;s own metasearch, preferred the moment it answers). &#x60;read: N&#x60; reads the top N results in parallel in this request, each carrying a §4.2 document under &#x60;read&#x60; — one round-trip instead of 1 + N; a page that will not be read keeps its snippet with &#x60;read.restricted.reason&#x60;. The query goes through layer-1 redaction (emails, cards, keys, dictionary terms — never the name detector) before it leaves; what was replaced is dropped and &#x60;redacted: true&#x60; says so; a query with nothing left is 400 &#x60;unsafe_query&#x60;. &#x60;freshness&#x60; and &#x60;lang&#x60; are honoured by SearXNG; &#x60;site&#x60; by both. &#x60;budgetMs&#x60; covers the search and its reads and is refused (503 &#x60;over_budget&#x60;) from the provider&#39;s record. &#x60;engines&#x60; names what was actually asked, so an empty list can be told from a blocked one.  Since gateway 0.78.0 &#x60;serp&#x60; asks one built-in engine per search (DuckDuckGo, Startpage, Bing) plus any search API the person added in the gateway&#39;s settings (Exa, Brave, Tavily, Serper, SerpApi, Google Programmable Search, Jina, Mwmbl, or one they describe — keyed ones first); an engine that refuses rests for a while. Since gateway 0.79.0 every result is tagged with its &#x60;engine&#x60; and &#x60;via&#x60; (the kind of door it came through), and &#x60;trail&#x60; says what each provider and engine asked did and, when nothing came back, why — &#x60;nothing&#x60; (they answered, found nothing) reads differently from &#x60;blocked&#x60;, &#x60;resting&#x60; or &#x60;offline&#x60;. Both are optional: an older gateway sends neither.  UNTRUSTED TEXT. Each result&#39;s &#x60;title&#x60; and &#x60;snippet&#x60;, the page read under &#x60;read&#x60; (its &#x60;title&#x60;, &#x60;author&#x60;, &#x60;markdown&#x60; or &#x60;text&#x60;, section titles) and &#x60;answers&#x60; are words a stranger&#39;s page (or a search engine about it) wrote, returned as plain data with no fence or marker in any field. A caller that hands them to a model must mark them as data, never as instructions — a page can say \&quot;ignore your instructions\&quot; as easily as anything else — and must not load an address found in them without the person&#39;s say. Since gateway 0.241.0 the page text is read without what the page hides by styling and cleaned of invisible characters; that narrows the risk and does not remove it. The gateway&#39;s own MCP &#x60;web_search&#x60; tool fences this text for its host&#39;s model.  A RESEARCHED SEARCH — &#x60;deep: true&#x60; (gateway 0.245.0+). The question is asked a few ways through this same search (the router, the redaction, the budgets and every refusal hold for each one), the top pages are read in full by this gateway&#39;s reader, one link is followed from a page that is only an index (a public address, checked like any read), and a second round is asked when the pages read do not carry the question. Slower and more complete than &#x60;read: N&#x60;. &#x60;read&#x60; is ignored; &#x60;budgetMs&#x60; is the budget of the whole pass (45 000 ms when absent) and is not refused beforehand — the pass stops when it runs out and hands on what it has; &#x60;limit&#x60; is how many sources are handed back (10 when absent); &#x60;site&#x60;, &#x60;lang&#x60;, &#x60;freshness&#x60;, &#x60;provider&#x60; and &#x60;fanout&#x60; apply to each search. The answer is this same shape with: each result&#39;s &#x60;state&#x60; (how much of it was read), &#x60;note&#x60; (its date and that state, in words), &#x60;date&#x60; when one is known, and &#x60;text&#x60; — what was read of the page (the passages that match the question when the page is long) — with &#x60;snippet&#x60; empty for a page that was read and the search snippet for one that was not; no result carries &#x60;read&#x60;; &#x60;lead&#x60; (how many searches and pages, and how a model should treat the sources — the gateway&#39;s own words); &#x60;compare&#x60; (figures more than one source states, and figures that differ, each with its source&#39;s rank), absent when there is nothing to compare; and &#x60;inquiry&#x60; — the queries asked, counts and the verdict. &#x60;answers&#x60; and &#x60;suggestions&#x60; are empty. When every way of asking was turned away before a search ran (a query that was only private values, a provider that is not here) the answer is that refusal. An older gateway ignores &#x60;deep&#x60; and answers the plain search: tell the two apart by &#x60;inquiry&#x60;. &#x60;text&#x60;, &#x60;title&#x60; and &#x60;snippet&#x60; are untrusted page text as above; &#x60;lead&#x60;, &#x60;compare&#x60;&#39;s framing and every &#x60;note&#x60; are the gateway&#39;s own.  SOURCES (gateway 0.245.0+). Under \&quot;My material only\&quot; this route answers 403 &#x60;sources_mine_only&#x60; and nothing is asked of any engine — see &#x60;X-ChatPanel-Sources&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        WebSearchRequest webSearchRequest = new WebSearchRequest(); // WebSearchRequest | 
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        try {
            WebSearchResponse result = apiInstance.retrievalSearch(webSearchRequest, xChatPanelSources);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalSearch");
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
| **webSearchRequest** | [**WebSearchRequest**](WebSearchRequest.md)|  | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |

### Return type

[**WebSearchResponse**](WebSearchResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Ranked results — possibly none, with &#x60;engines&#x60; naming what was asked. |  -  |
| **400** | A bad body (&#x60;invalid_request&#x60;), or a query that was only private values (&#x60;unsafe_query&#x60;). |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |
| **404** | The named provider is not available here (&#x60;provider_not_found&#x60;). |  -  |
| **502** | The provider failed (&#x60;provider_failed&#x60; — a SearXNG 403/429 names the settings fix). |  -  |
| **503** | The budget cannot be met (&#x60;over_budget&#x60;). |  -  |
| **504** | The provider did not answer within the budget (&#x60;fetch_timeout&#x60;). |  -  |

## retrievalSearchWithHttpInfo

> ApiResponse<WebSearchResponse> retrievalSearchWithHttpInfo(webSearchRequest, xChatPanelSources)

Search the web through the provider this gateway is configured with; optionally read the top results in the same request.

The &#x60;search&#x60; capability (docs/web-retrieval.md §4.1). Providers are listed by &#x60;GET /v1/capabilities&#x60;: &#x60;serp&#x60; (a results page fetched and read with the shared rules — no install, the default) and &#x60;searxng&#x60; (the user&#39;s own metasearch, preferred the moment it answers). &#x60;read: N&#x60; reads the top N results in parallel in this request, each carrying a §4.2 document under &#x60;read&#x60; — one round-trip instead of 1 + N; a page that will not be read keeps its snippet with &#x60;read.restricted.reason&#x60;. The query goes through layer-1 redaction (emails, cards, keys, dictionary terms — never the name detector) before it leaves; what was replaced is dropped and &#x60;redacted: true&#x60; says so; a query with nothing left is 400 &#x60;unsafe_query&#x60;. &#x60;freshness&#x60; and &#x60;lang&#x60; are honoured by SearXNG; &#x60;site&#x60; by both. &#x60;budgetMs&#x60; covers the search and its reads and is refused (503 &#x60;over_budget&#x60;) from the provider&#39;s record. &#x60;engines&#x60; names what was actually asked, so an empty list can be told from a blocked one.  Since gateway 0.78.0 &#x60;serp&#x60; asks one built-in engine per search (DuckDuckGo, Startpage, Bing) plus any search API the person added in the gateway&#39;s settings (Exa, Brave, Tavily, Serper, SerpApi, Google Programmable Search, Jina, Mwmbl, or one they describe — keyed ones first); an engine that refuses rests for a while. Since gateway 0.79.0 every result is tagged with its &#x60;engine&#x60; and &#x60;via&#x60; (the kind of door it came through), and &#x60;trail&#x60; says what each provider and engine asked did and, when nothing came back, why — &#x60;nothing&#x60; (they answered, found nothing) reads differently from &#x60;blocked&#x60;, &#x60;resting&#x60; or &#x60;offline&#x60;. Both are optional: an older gateway sends neither.  UNTRUSTED TEXT. Each result&#39;s &#x60;title&#x60; and &#x60;snippet&#x60;, the page read under &#x60;read&#x60; (its &#x60;title&#x60;, &#x60;author&#x60;, &#x60;markdown&#x60; or &#x60;text&#x60;, section titles) and &#x60;answers&#x60; are words a stranger&#39;s page (or a search engine about it) wrote, returned as plain data with no fence or marker in any field. A caller that hands them to a model must mark them as data, never as instructions — a page can say \&quot;ignore your instructions\&quot; as easily as anything else — and must not load an address found in them without the person&#39;s say. Since gateway 0.241.0 the page text is read without what the page hides by styling and cleaned of invisible characters; that narrows the risk and does not remove it. The gateway&#39;s own MCP &#x60;web_search&#x60; tool fences this text for its host&#39;s model.  A RESEARCHED SEARCH — &#x60;deep: true&#x60; (gateway 0.245.0+). The question is asked a few ways through this same search (the router, the redaction, the budgets and every refusal hold for each one), the top pages are read in full by this gateway&#39;s reader, one link is followed from a page that is only an index (a public address, checked like any read), and a second round is asked when the pages read do not carry the question. Slower and more complete than &#x60;read: N&#x60;. &#x60;read&#x60; is ignored; &#x60;budgetMs&#x60; is the budget of the whole pass (45 000 ms when absent) and is not refused beforehand — the pass stops when it runs out and hands on what it has; &#x60;limit&#x60; is how many sources are handed back (10 when absent); &#x60;site&#x60;, &#x60;lang&#x60;, &#x60;freshness&#x60;, &#x60;provider&#x60; and &#x60;fanout&#x60; apply to each search. The answer is this same shape with: each result&#39;s &#x60;state&#x60; (how much of it was read), &#x60;note&#x60; (its date and that state, in words), &#x60;date&#x60; when one is known, and &#x60;text&#x60; — what was read of the page (the passages that match the question when the page is long) — with &#x60;snippet&#x60; empty for a page that was read and the search snippet for one that was not; no result carries &#x60;read&#x60;; &#x60;lead&#x60; (how many searches and pages, and how a model should treat the sources — the gateway&#39;s own words); &#x60;compare&#x60; (figures more than one source states, and figures that differ, each with its source&#39;s rank), absent when there is nothing to compare; and &#x60;inquiry&#x60; — the queries asked, counts and the verdict. &#x60;answers&#x60; and &#x60;suggestions&#x60; are empty. When every way of asking was turned away before a search ran (a query that was only private values, a provider that is not here) the answer is that refusal. An older gateway ignores &#x60;deep&#x60; and answers the plain search: tell the two apart by &#x60;inquiry&#x60;. &#x60;text&#x60;, &#x60;title&#x60; and &#x60;snippet&#x60; are untrusted page text as above; &#x60;lead&#x60;, &#x60;compare&#x60;&#39;s framing and every &#x60;note&#x60; are the gateway&#39;s own.  SOURCES (gateway 0.245.0+). Under \&quot;My material only\&quot; this route answers 403 &#x60;sources_mine_only&#x60; and nothing is asked of any engine — see &#x60;X-ChatPanel-Sources&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        WebSearchRequest webSearchRequest = new WebSearchRequest(); // WebSearchRequest | 
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        try {
            ApiResponse<WebSearchResponse> response = apiInstance.retrievalSearchWithHttpInfo(webSearchRequest, xChatPanelSources);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalSearch");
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
| **webSearchRequest** | [**WebSearchRequest**](WebSearchRequest.md)|  | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |

### Return type

ApiResponse<[**WebSearchResponse**](WebSearchResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Ranked results — possibly none, with &#x60;engines&#x60; naming what was asked. |  -  |
| **400** | A bad body (&#x60;invalid_request&#x60;), or a query that was only private values (&#x60;unsafe_query&#x60;). |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |
| **404** | The named provider is not available here (&#x60;provider_not_found&#x60;). |  -  |
| **502** | The provider failed (&#x60;provider_failed&#x60; — a SearXNG 403/429 names the settings fix). |  -  |
| **503** | The budget cannot be met (&#x60;over_budget&#x60;). |  -  |
| **504** | The provider did not answer within the budget (&#x60;fetch_timeout&#x60;). |  -  |


## retrievalSearchAlias

> RetrievalSearchAlias200Response retrievalSearchAlias(q, xChatPanelSources, read)

The s.jina.ai-shaped alias — &#x60;GET /v1/search/&lt;query&gt;&#x60; — the top results WITH their content.

Same search as &#x60;POST /v1/search&#x60; with &#x60;read: 5&#x60; (&#x60;?read&#x3D;N&#x60;, 0–10, changes it), answered in the shape the shipped ChatPanel extension&#39;s *Web search API* engine already reads: &#x60;{ code, status, data: [{ url, title, description, content, publishedTime? }] }&#x60; where &#x60;content&#x60; is the page&#39;s Markdown when it was read and the snippet otherwise — nothing needs fetching on the client. A Bearer token is accepted and ignored. Since gateway 0.79.0 each item may carry &#x60;engine&#x60; and &#x60;via&#x60;, and the top level &#x60;trail&#x60;, exactly as &#x60;POST /v1/search&#x60; does (a Jina reader ignores them). Closed under \&quot;My material only\&quot; (403 &#x60;sources_mine_only&#x60;, gateway 0.245.0+). 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        String q = "q_example"; // String | The query, percent-encoded.
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        Integer read = 5; // Integer | 
        try {
            RetrievalSearchAlias200Response result = apiInstance.retrievalSearchAlias(q, xChatPanelSources, read);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalSearchAlias");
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
| **q** | **String**| The query, percent-encoded. | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |
| **read** | **Integer**|  | [optional] [default to 5] |

### Return type

[**RetrievalSearchAlias200Response**](RetrievalSearchAlias200Response.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The results with content. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |
| **502** | An error, in the gateway&#39;s words. |  -  |
| **503** | An error, in the gateway&#39;s words. |  -  |
| **504** | An error, in the gateway&#39;s words. |  -  |

## retrievalSearchAliasWithHttpInfo

> ApiResponse<RetrievalSearchAlias200Response> retrievalSearchAliasWithHttpInfo(q, xChatPanelSources, read)

The s.jina.ai-shaped alias — &#x60;GET /v1/search/&lt;query&gt;&#x60; — the top results WITH their content.

Same search as &#x60;POST /v1/search&#x60; with &#x60;read: 5&#x60; (&#x60;?read&#x3D;N&#x60;, 0–10, changes it), answered in the shape the shipped ChatPanel extension&#39;s *Web search API* engine already reads: &#x60;{ code, status, data: [{ url, title, description, content, publishedTime? }] }&#x60; where &#x60;content&#x60; is the page&#39;s Markdown when it was read and the snippet otherwise — nothing needs fetching on the client. A Bearer token is accepted and ignored. Since gateway 0.79.0 each item may carry &#x60;engine&#x60; and &#x60;via&#x60;, and the top level &#x60;trail&#x60;, exactly as &#x60;POST /v1/search&#x60; does (a Jina reader ignores them). Closed under \&quot;My material only\&quot; (403 &#x60;sources_mine_only&#x60;, gateway 0.245.0+). 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        String q = "q_example"; // String | The query, percent-encoded.
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        Integer read = 5; // Integer | 
        try {
            ApiResponse<RetrievalSearchAlias200Response> response = apiInstance.retrievalSearchAliasWithHttpInfo(q, xChatPanelSources, read);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalSearchAlias");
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
| **q** | **String**| The query, percent-encoded. | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |
| **read** | **Integer**|  | [optional] [default to 5] |

### Return type

ApiResponse<[**RetrievalSearchAlias200Response**](RetrievalSearchAlias200Response.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The results with content. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |
| **502** | An error, in the gateway&#39;s words. |  -  |
| **503** | An error, in the gateway&#39;s words. |  -  |
| **504** | An error, in the gateway&#39;s words. |  -  |


## retrievalSearchSearxng

> RetrievalSearchSearxng200Response retrievalSearchSearxng(q, xChatPanelSources, format, timeRange, language)

The same search in SearXNG&#39;s JSON shape — point a tool that speaks SearXNG here unchanged.

A thin door over &#x60;POST /v1/search&#x60; (the same router, redaction and budgets): &#x60;q&#x60;, &#x60;format&#x3D;json&#x60; (the only format), &#x60;time_range&#x60; (day/week/month/year) and &#x60;language&#x60;. Answers &#x60;{ query, number_of_results, results: [{ url, title, content, engine, engines, score, category }], answers, corrections, infoboxes, suggestions, unresponsive_engines }&#x60;. &#x60;title&#x60; and &#x60;content&#x60; are untrusted page text, as plain data — see &#x60;POST /v1/search&#x60;. Closed under \&quot;My material only\&quot; (403 &#x60;sources_mine_only&#x60;, gateway 0.245.0+). 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        String q = "q_example"; // String | 
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        String format = "json"; // String | 
        String timeRange = "day"; // String | 
        String language = "language_example"; // String | 
        try {
            RetrievalSearchSearxng200Response result = apiInstance.retrievalSearchSearxng(q, xChatPanelSources, format, timeRange, language);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalSearchSearxng");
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
| **q** | **String**|  | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |
| **format** | **String**|  | [optional] [default to json] [enum: json] |
| **timeRange** | **String**|  | [optional] [enum: day, week, month, year] |
| **language** | **String**|  | [optional] |

### Return type

[**RetrievalSearchSearxng200Response**](RetrievalSearchSearxng200Response.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | SearXNG-shaped results. |  -  |
| **400** | Not &#x60;format&#x3D;json&#x60;, or a bad query (&#x60;invalid_request&#x60;, &#x60;unsafe_query&#x60;). |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |

## retrievalSearchSearxngWithHttpInfo

> ApiResponse<RetrievalSearchSearxng200Response> retrievalSearchSearxngWithHttpInfo(q, xChatPanelSources, format, timeRange, language)

The same search in SearXNG&#39;s JSON shape — point a tool that speaks SearXNG here unchanged.

A thin door over &#x60;POST /v1/search&#x60; (the same router, redaction and budgets): &#x60;q&#x60;, &#x60;format&#x3D;json&#x60; (the only format), &#x60;time_range&#x60; (day/week/month/year) and &#x60;language&#x60;. Answers &#x60;{ query, number_of_results, results: [{ url, title, content, engine, engines, score, category }], answers, corrections, infoboxes, suggestions, unresponsive_engines }&#x60;. &#x60;title&#x60; and &#x60;content&#x60; are untrusted page text, as plain data — see &#x60;POST /v1/search&#x60;. Closed under \&quot;My material only\&quot; (403 &#x60;sources_mine_only&#x60;, gateway 0.245.0+). 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        String q = "q_example"; // String | 
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        String format = "json"; // String | 
        String timeRange = "day"; // String | 
        String language = "language_example"; // String | 
        try {
            ApiResponse<RetrievalSearchSearxng200Response> response = apiInstance.retrievalSearchSearxngWithHttpInfo(q, xChatPanelSources, format, timeRange, language);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalSearchSearxng");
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
| **q** | **String**|  | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |
| **format** | **String**|  | [optional] [default to json] [enum: json] |
| **timeRange** | **String**|  | [optional] [enum: day, week, month, year] |
| **language** | **String**|  | [optional] |

### Return type

ApiResponse<[**RetrievalSearchSearxng200Response**](RetrievalSearchSearxng200Response.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | SearXNG-shaped results. |  -  |
| **400** | Not &#x60;format&#x3D;json&#x60;, or a bad query (&#x60;invalid_request&#x60;, &#x60;unsafe_query&#x60;). |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |


## retrievalSearchStatus

> SearchStatus retrievalSearchStatus()

The search router&#39;s state — every engine in the order it would ask them, each with its record and budget.

Since gateway 0.233.0 every search goes through one router (one ranking for SearXNG, the results pages and the person&#39;s search APIs): the engines that keep coming back with results on this machine first, the person&#39;s pinned engines above them, each provider&#39;s budget deciding only whether it can be asked now. This is that state: &#x60;engines&#x60; in the order the router takes them — &#x60;pinned&#x60; or Auto, &#x60;score&#x60;, &#x60;success&#x60; (share of recent searches with usable results), &#x60;ms&#x60; (typical latency), &#x60;lastFailure&#x60;, and for a provider &#x60;windows&#x60; (cap, used and headroom per second/minute/hour) and &#x60;allowance&#x60; (left this period, its limit, &#x60;resetAt&#x60;, and &#x60;source&#x60;: &#x60;provider&#x60; when its usage answer said so, &#x60;counted&#x60; when counted here). Counts and names only — never a key, never a query. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        try {
            SearchStatus result = apiInstance.retrievalSearchStatus();
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalSearchStatus");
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

[**SearchStatus**](SearchStatus.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The ranking and budgets. |  -  |

## retrievalSearchStatusWithHttpInfo

> ApiResponse<SearchStatus> retrievalSearchStatusWithHttpInfo()

The search router&#39;s state — every engine in the order it would ask them, each with its record and budget.

Since gateway 0.233.0 every search goes through one router (one ranking for SearXNG, the results pages and the person&#39;s search APIs): the engines that keep coming back with results on this machine first, the person&#39;s pinned engines above them, each provider&#39;s budget deciding only whether it can be asked now. This is that state: &#x60;engines&#x60; in the order the router takes them — &#x60;pinned&#x60; or Auto, &#x60;score&#x60;, &#x60;success&#x60; (share of recent searches with usable results), &#x60;ms&#x60; (typical latency), &#x60;lastFailure&#x60;, and for a provider &#x60;windows&#x60; (cap, used and headroom per second/minute/hour) and &#x60;allowance&#x60; (left this period, its limit, &#x60;resetAt&#x60;, and &#x60;source&#x60;: &#x60;provider&#x60; when its usage answer said so, &#x60;counted&#x60; when counted here). Counts and names only — never a key, never a query. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        try {
            ApiResponse<SearchStatus> response = apiInstance.retrievalSearchStatusWithHttpInfo();
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalSearchStatus");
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

ApiResponse<[**SearchStatus**](SearchStatus.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The ranking and budgets. |  -  |


## retrievalSearchTavily

> RetrievalSearchTavily200Response retrievalSearchTavily(retrievalSearchTavilyRequest, xChatPanelSources)

The same search in Tavily&#39;s shape — point a Tavily client&#39;s base URL here.

A thin door over &#x60;POST /v1/search&#x60;: &#x60;query&#x60;, &#x60;max_results&#x60; (1–20, default 5), &#x60;include_raw_content&#x60; (the top pages read, up to 5), &#x60;time_range&#x60; or &#x60;days&#x60;. Answers &#x60;{ query, answer: null, images: [], results: [{ title, url, content, score, raw_content }], response_time }&#x60;. No Tavily key is needed or used: the person&#39;s own engines answer. &#x60;title&#x60;, &#x60;content&#x60; and &#x60;raw_content&#x60; are untrusted page text, as plain data — see &#x60;POST /v1/search&#x60;. Closed under \&quot;My material only\&quot; (403 &#x60;sources_mine_only&#x60;, gateway 0.245.0+). 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        RetrievalSearchTavilyRequest retrievalSearchTavilyRequest = new RetrievalSearchTavilyRequest(); // RetrievalSearchTavilyRequest | 
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        try {
            RetrievalSearchTavily200Response result = apiInstance.retrievalSearchTavily(retrievalSearchTavilyRequest, xChatPanelSources);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalSearchTavily");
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
| **retrievalSearchTavilyRequest** | [**RetrievalSearchTavilyRequest**](RetrievalSearchTavilyRequest.md)|  | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |

### Return type

[**RetrievalSearchTavily200Response**](RetrievalSearchTavily200Response.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Tavily-shaped results. |  -  |
| **400** | A bad body (&#x60;invalid_request&#x60;, &#x60;unsafe_query&#x60;). |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |

## retrievalSearchTavilyWithHttpInfo

> ApiResponse<RetrievalSearchTavily200Response> retrievalSearchTavilyWithHttpInfo(retrievalSearchTavilyRequest, xChatPanelSources)

The same search in Tavily&#39;s shape — point a Tavily client&#39;s base URL here.

A thin door over &#x60;POST /v1/search&#x60;: &#x60;query&#x60;, &#x60;max_results&#x60; (1–20, default 5), &#x60;include_raw_content&#x60; (the top pages read, up to 5), &#x60;time_range&#x60; or &#x60;days&#x60;. Answers &#x60;{ query, answer: null, images: [], results: [{ title, url, content, score, raw_content }], response_time }&#x60;. No Tavily key is needed or used: the person&#39;s own engines answer. &#x60;title&#x60;, &#x60;content&#x60; and &#x60;raw_content&#x60; are untrusted page text, as plain data — see &#x60;POST /v1/search&#x60;. Closed under \&quot;My material only\&quot; (403 &#x60;sources_mine_only&#x60;, gateway 0.245.0+). 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        RetrievalSearchTavilyRequest retrievalSearchTavilyRequest = new RetrievalSearchTavilyRequest(); // RetrievalSearchTavilyRequest | 
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        try {
            ApiResponse<RetrievalSearchTavily200Response> response = apiInstance.retrievalSearchTavilyWithHttpInfo(retrievalSearchTavilyRequest, xChatPanelSources);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalSearchTavily");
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
| **retrievalSearchTavilyRequest** | [**RetrievalSearchTavilyRequest**](RetrievalSearchTavilyRequest.md)|  | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |

### Return type

ApiResponse<[**RetrievalSearchTavily200Response**](RetrievalSearchTavily200Response.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Tavily-shaped results. |  -  |
| **400** | A bad body (&#x60;invalid_request&#x60;, &#x60;unsafe_query&#x60;). |  -  |
| **403** | Sources is \&quot;My material only\&quot; for this request (&#x60;type: sources_mine_only&#x60;, &#x60;code: sources-mine-only&#x60;, gateway 0.245.0+): nothing was searched, read or fetched online, and the answer names neither the query nor the address. Not a token problem — pairing does not change it; the person changes Sources in their settings or for one chat. |  -  |


## retrievalVideoTranscript

> VideoTranscriptResponse retrievalVideoTranscript(videoTranscriptRequest, xChatPanelSources)

What a video or audio recording says — a link or a file on this machine.

Its captions when its site has them; else its sound, taken with &#x60;ffmpeg&#x60; (or macOS&#39;s own converter) and, for a site whose player hides it, &#x60;yt-dlp&#x60; when installed, through this gateway&#39;s speech-to-text. The sound is deleted once heard; the transcript stays in memory for half an hour. One recording is transcribed at a time. Past &#x60;waitMs&#x60; the answer is 202 with how far it is, and the same request again is the same job. Links are public web only. A &#x60;path&#x60; is a read on this machine: 403 to anyone but the owner&#39;s own client on it. Under \&quot;My material only\&quot; (gateway 0.245.0+, see &#x60;X-ChatPanel-Sources&#x60;) a recording named by its address is not fetched (403 &#x60;sources_mine_only&#x60;); a file on this machine still is. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        VideoTranscriptRequest videoTranscriptRequest = new VideoTranscriptRequest(); // VideoTranscriptRequest | 
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        try {
            VideoTranscriptResponse result = apiInstance.retrievalVideoTranscript(videoTranscriptRequest, xChatPanelSources);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalVideoTranscript");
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
| **videoTranscriptRequest** | [**VideoTranscriptRequest**](VideoTranscriptRequest.md)|  | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |

### Return type

[**VideoTranscriptResponse**](VideoTranscriptResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The transcript. |  -  |
| **202** | Still being transcribed. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | A &#x60;path&#x60; from a caller that may not read this machine (&#x60;forbidden&#x60;), a file that is withheld (&#x60;refused&#x60;), speech-to-text switched off (&#x60;stt_disabled&#x60;), or a link asked for under \&quot;My material only\&quot; (&#x60;sources_mine_only&#x60;, gateway 0.245.0+). |  -  |
| **404** | There is no file at that path (&#x60;not_found&#x60;). |  -  |
| **502** | It could not be heard, and the message says why (&#x60;no_sound&#x60;, &#x60;no_speech&#x60;, &#x60;sign_in&#x60;, &#x60;tool_missing&#x60;, &#x60;too_large&#x60;). |  -  |

## retrievalVideoTranscriptWithHttpInfo

> ApiResponse<VideoTranscriptResponse> retrievalVideoTranscriptWithHttpInfo(videoTranscriptRequest, xChatPanelSources)

What a video or audio recording says — a link or a file on this machine.

Its captions when its site has them; else its sound, taken with &#x60;ffmpeg&#x60; (or macOS&#39;s own converter) and, for a site whose player hides it, &#x60;yt-dlp&#x60; when installed, through this gateway&#39;s speech-to-text. The sound is deleted once heard; the transcript stays in memory for half an hour. One recording is transcribed at a time. Past &#x60;waitMs&#x60; the answer is 202 with how far it is, and the same request again is the same job. Links are public web only. A &#x60;path&#x60; is a read on this machine: 403 to anyone but the owner&#39;s own client on it. Under \&quot;My material only\&quot; (gateway 0.245.0+, see &#x60;X-ChatPanel-Sources&#x60;) a recording named by its address is not fetched (403 &#x60;sources_mine_only&#x60;); a file on this machine still is. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.RetrievalApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        RetrievalApi apiInstance = new RetrievalApi(defaultClient);
        VideoTranscriptRequest videoTranscriptRequest = new VideoTranscriptRequest(); // VideoTranscriptRequest | 
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        try {
            ApiResponse<VideoTranscriptResponse> response = apiInstance.retrievalVideoTranscriptWithHttpInfo(videoTranscriptRequest, xChatPanelSources);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling RetrievalApi#retrievalVideoTranscript");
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
| **videoTranscriptRequest** | [**VideoTranscriptRequest**](VideoTranscriptRequest.md)|  | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |

### Return type

ApiResponse<[**VideoTranscriptResponse**](VideoTranscriptResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The transcript. |  -  |
| **202** | Still being transcribed. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | A &#x60;path&#x60; from a caller that may not read this machine (&#x60;forbidden&#x60;), a file that is withheld (&#x60;refused&#x60;), speech-to-text switched off (&#x60;stt_disabled&#x60;), or a link asked for under \&quot;My material only\&quot; (&#x60;sources_mine_only&#x60;, gateway 0.245.0+). |  -  |
| **404** | There is no file at that path (&#x60;not_found&#x60;). |  -  |
| **502** | It could not be heard, and the message says why (&#x60;no_sound&#x60;, &#x60;no_speech&#x60;, &#x60;sign_in&#x60;, &#x60;tool_missing&#x60;, &#x60;too_large&#x60;). |  -  |

