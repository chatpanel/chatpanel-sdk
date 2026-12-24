# \RetrievalAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**RetrievalExtract**](RetrievalAPI.md#RetrievalExtract) | **Post** /v1/extract | A document&#39;s pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.
[**RetrievalExtractContext**](RetrievalAPI.md#RetrievalExtractContext) | **Post** /v1/extract/context | The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel&#39;s own clients do.
[**RetrievalOcr**](RetrievalAPI.md#RetrievalOcr) | **Post** /v1/ocr | A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.
[**RetrievalOcrReaders**](RetrievalAPI.md#RetrievalOcrReaders) | **Get** /v1/ocr | Who can read a page that is a picture here, and which one &#x60;auto&#x60; means.
[**RetrievalRead**](RetrievalAPI.md#RetrievalRead) | **Post** /v1/read | Read one public page as LLM-ready Markdown, cited where it landed, with its sections.
[**RetrievalReadAlias**](RetrievalAPI.md#RetrievalReadAlias) | **Get** /v1/read/{url} | The r.jina.ai-shaped alias — &#x60;GET /v1/read/https://…&#x60; — for clients that already speak it.
[**RetrievalSearch**](RetrievalAPI.md#RetrievalSearch) | **Post** /v1/search | Search the web through the provider this gateway is configured with; optionally read the top results in the same request.
[**RetrievalSearchAlias**](RetrievalAPI.md#RetrievalSearchAlias) | **Get** /v1/search/{q} | The s.jina.ai-shaped alias — &#x60;GET /v1/search/&lt;query&gt;&#x60; — the top results WITH their content.
[**RetrievalSearchSearxng**](RetrievalAPI.md#RetrievalSearchSearxng) | **Get** /search | The same search in SearXNG&#39;s JSON shape — point a tool that speaks SearXNG here unchanged.
[**RetrievalSearchStatus**](RetrievalAPI.md#RetrievalSearchStatus) | **Get** /v1/search | The search router&#39;s state — every engine in the order it would ask them, each with its record and budget.
[**RetrievalSearchTavily**](RetrievalAPI.md#RetrievalSearchTavily) | **Post** /tavily/search | The same search in Tavily&#39;s shape — point a Tavily client&#39;s base URL here.
[**RetrievalVideoTranscript**](RetrievalAPI.md#RetrievalVideoTranscript) | **Post** /v1/video/transcript | What a video or audio recording says — a link or a file on this machine.



## RetrievalExtract

> ExtractResponse RetrievalExtract(ctx).ExtractRequest(extractRequest).Execute()

A document's pages from its bytes — a PDF, a Word file, a sheet, a deck — parsed once, paged by hash.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	extractRequest := *openapiclient.NewExtractRequest() // ExtractRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RetrievalAPI.RetrievalExtract(context.Background()).ExtractRequest(extractRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RetrievalAPI.RetrievalExtract``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RetrievalExtract`: ExtractResponse
	fmt.Fprintf(os.Stdout, "Response from `RetrievalAPI.RetrievalExtract`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRetrievalExtractRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **extractRequest** | [**ExtractRequest**](ExtractRequest.md) |  | 

### Return type

[**ExtractResponse**](ExtractResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RetrievalExtractContext

> ExtractContextResponse RetrievalExtractContext(ctx).ExtractContextRequest(extractContextRequest).Execute()

The attached document(s) read FOR a question — one cited block to put before the question, as ChatPanel's own clients do.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	extractContextRequest := *openapiclient.NewExtractContextRequest("Question_example", []openapiclient.ExtractContextRequestDocumentsInner{*openapiclient.NewExtractContextRequestDocumentsInner()}) // ExtractContextRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RetrievalAPI.RetrievalExtractContext(context.Background()).ExtractContextRequest(extractContextRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RetrievalAPI.RetrievalExtractContext``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RetrievalExtractContext`: ExtractContextResponse
	fmt.Fprintf(os.Stdout, "Response from `RetrievalAPI.RetrievalExtractContext`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRetrievalExtractContextRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **extractContextRequest** | [**ExtractContextRequest**](ExtractContextRequest.md) |  | 

### Return type

[**ExtractContextResponse**](ExtractContextResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RetrievalOcr

> OcrResponse RetrievalOcr(ctx).OcrRequest(ocrRequest).Execute()

A scan, a photographed page or an image, written out — its text as Markdown and its tables as rows and columns.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	ocrRequest := *openapiclient.NewOcrRequest(string(123)) // OcrRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RetrievalAPI.RetrievalOcr(context.Background()).OcrRequest(ocrRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RetrievalAPI.RetrievalOcr``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RetrievalOcr`: OcrResponse
	fmt.Fprintf(os.Stdout, "Response from `RetrievalAPI.RetrievalOcr`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRetrievalOcrRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ocrRequest** | [**OcrRequest**](OcrRequest.md) |  | 

### Return type

[**OcrResponse**](OcrResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RetrievalOcrReaders

> OcrReaders RetrievalOcrReaders(ctx).Execute()

Who can read a page that is a picture here, and which one `auto` means.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RetrievalAPI.RetrievalOcrReaders(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RetrievalAPI.RetrievalOcrReaders``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RetrievalOcrReaders`: OcrReaders
	fmt.Fprintf(os.Stdout, "Response from `RetrievalAPI.RetrievalOcrReaders`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiRetrievalOcrReadersRequest struct via the builder pattern


### Return type

[**OcrReaders**](OcrReaders.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RetrievalRead

> ReadResponse RetrievalRead(ctx).ReadRequest(readRequest).XChatPanelSources(xChatPanelSources).Execute()

Read one public page as LLM-ready Markdown, cited where it landed, with its sections.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	readRequest := *openapiclient.NewReadRequest("Url_example") // ReadRequest | 
	xChatPanelSources := "xChatPanelSources_example" // string | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RetrievalAPI.RetrievalRead(context.Background()).ReadRequest(readRequest).XChatPanelSources(xChatPanelSources).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RetrievalAPI.RetrievalRead``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RetrievalRead`: ReadResponse
	fmt.Fprintf(os.Stdout, "Response from `RetrievalAPI.RetrievalRead`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRetrievalReadRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **readRequest** | [**ReadRequest**](ReadRequest.md) |  | 
 **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | 

### Return type

[**ReadResponse**](ReadResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RetrievalReadAlias

> string RetrievalReadAlias(ctx, url).XChatPanelSources(xChatPanelSources).Accept(accept).XReturnFormat(xReturnFormat).Execute()

The r.jina.ai-shaped alias — `GET /v1/read/https://…` — for clients that already speak it.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	url := "url_example" // string | The page URL, as is or percent-encoded.
	xChatPanelSources := "xChatPanelSources_example" // string | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)
	accept := "accept_example" // string | `application/json` for the document; text otherwise. (optional)
	xReturnFormat := "xReturnFormat_example" // string |  (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RetrievalAPI.RetrievalReadAlias(context.Background(), url).XChatPanelSources(xChatPanelSources).Accept(accept).XReturnFormat(xReturnFormat).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RetrievalAPI.RetrievalReadAlias``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RetrievalReadAlias`: string
	fmt.Fprintf(os.Stdout, "Response from `RetrievalAPI.RetrievalReadAlias`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**url** | **string** | The page URL, as is or percent-encoded. | 

### Other Parameters

Other parameters are passed through a pointer to a apiRetrievalReadAliasRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | 
 **accept** | **string** | &#x60;application/json&#x60; for the document; text otherwise. | 
 **xReturnFormat** | **string** |  | 

### Return type

**string**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/plain, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RetrievalSearch

> WebSearchResponse RetrievalSearch(ctx).WebSearchRequest(webSearchRequest).XChatPanelSources(xChatPanelSources).Execute()

Search the web through the provider this gateway is configured with; optionally read the top results in the same request.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	webSearchRequest := *openapiclient.NewWebSearchRequest("Q_example") // WebSearchRequest | 
	xChatPanelSources := "xChatPanelSources_example" // string | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RetrievalAPI.RetrievalSearch(context.Background()).WebSearchRequest(webSearchRequest).XChatPanelSources(xChatPanelSources).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RetrievalAPI.RetrievalSearch``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RetrievalSearch`: WebSearchResponse
	fmt.Fprintf(os.Stdout, "Response from `RetrievalAPI.RetrievalSearch`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRetrievalSearchRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webSearchRequest** | [**WebSearchRequest**](WebSearchRequest.md) |  | 
 **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | 

### Return type

[**WebSearchResponse**](WebSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RetrievalSearchAlias

> RetrievalSearchAlias200Response RetrievalSearchAlias(ctx, q).XChatPanelSources(xChatPanelSources).Read(read).Execute()

The s.jina.ai-shaped alias — `GET /v1/search/<query>` — the top results WITH their content.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	q := "q_example" // string | The query, percent-encoded.
	xChatPanelSources := "xChatPanelSources_example" // string | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)
	read := int32(56) // int32 |  (optional) (default to 5)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RetrievalAPI.RetrievalSearchAlias(context.Background(), q).XChatPanelSources(xChatPanelSources).Read(read).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RetrievalAPI.RetrievalSearchAlias``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RetrievalSearchAlias`: RetrievalSearchAlias200Response
	fmt.Fprintf(os.Stdout, "Response from `RetrievalAPI.RetrievalSearchAlias`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**q** | **string** | The query, percent-encoded. | 

### Other Parameters

Other parameters are passed through a pointer to a apiRetrievalSearchAliasRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | 
 **read** | **int32** |  | [default to 5]

### Return type

[**RetrievalSearchAlias200Response**](RetrievalSearchAlias200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RetrievalSearchSearxng

> RetrievalSearchSearxng200Response RetrievalSearchSearxng(ctx).Q(q).XChatPanelSources(xChatPanelSources).Format(format).TimeRange(timeRange).Language(language).Execute()

The same search in SearXNG's JSON shape — point a tool that speaks SearXNG here unchanged.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	q := "q_example" // string | 
	xChatPanelSources := "xChatPanelSources_example" // string | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)
	format := "format_example" // string |  (optional) (default to "json")
	timeRange := "timeRange_example" // string |  (optional)
	language := "language_example" // string |  (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RetrievalAPI.RetrievalSearchSearxng(context.Background()).Q(q).XChatPanelSources(xChatPanelSources).Format(format).TimeRange(timeRange).Language(language).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RetrievalAPI.RetrievalSearchSearxng``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RetrievalSearchSearxng`: RetrievalSearchSearxng200Response
	fmt.Fprintf(os.Stdout, "Response from `RetrievalAPI.RetrievalSearchSearxng`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRetrievalSearchSearxngRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **string** |  | 
 **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | 
 **format** | **string** |  | [default to &quot;json&quot;]
 **timeRange** | **string** |  | 
 **language** | **string** |  | 

### Return type

[**RetrievalSearchSearxng200Response**](RetrievalSearchSearxng200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RetrievalSearchStatus

> SearchStatus RetrievalSearchStatus(ctx).Execute()

The search router's state — every engine in the order it would ask them, each with its record and budget.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RetrievalAPI.RetrievalSearchStatus(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RetrievalAPI.RetrievalSearchStatus``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RetrievalSearchStatus`: SearchStatus
	fmt.Fprintf(os.Stdout, "Response from `RetrievalAPI.RetrievalSearchStatus`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiRetrievalSearchStatusRequest struct via the builder pattern


### Return type

[**SearchStatus**](SearchStatus.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RetrievalSearchTavily

> RetrievalSearchTavily200Response RetrievalSearchTavily(ctx).RetrievalSearchTavilyRequest(retrievalSearchTavilyRequest).XChatPanelSources(xChatPanelSources).Execute()

The same search in Tavily's shape — point a Tavily client's base URL here.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	retrievalSearchTavilyRequest := *openapiclient.NewRetrievalSearchTavilyRequest("Query_example") // RetrievalSearchTavilyRequest | 
	xChatPanelSources := "xChatPanelSources_example" // string | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RetrievalAPI.RetrievalSearchTavily(context.Background()).RetrievalSearchTavilyRequest(retrievalSearchTavilyRequest).XChatPanelSources(xChatPanelSources).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RetrievalAPI.RetrievalSearchTavily``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RetrievalSearchTavily`: RetrievalSearchTavily200Response
	fmt.Fprintf(os.Stdout, "Response from `RetrievalAPI.RetrievalSearchTavily`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRetrievalSearchTavilyRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **retrievalSearchTavilyRequest** | [**RetrievalSearchTavilyRequest**](RetrievalSearchTavilyRequest.md) |  | 
 **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | 

### Return type

[**RetrievalSearchTavily200Response**](RetrievalSearchTavily200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RetrievalVideoTranscript

> VideoTranscriptResponse RetrievalVideoTranscript(ctx).VideoTranscriptRequest(videoTranscriptRequest).XChatPanelSources(xChatPanelSources).Execute()

What a video or audio recording says — a link or a file on this machine.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	videoTranscriptRequest := *openapiclient.NewVideoTranscriptRequest() // VideoTranscriptRequest | 
	xChatPanelSources := "xChatPanelSources_example" // string | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RetrievalAPI.RetrievalVideoTranscript(context.Background()).VideoTranscriptRequest(videoTranscriptRequest).XChatPanelSources(xChatPanelSources).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RetrievalAPI.RetrievalVideoTranscript``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RetrievalVideoTranscript`: VideoTranscriptResponse
	fmt.Fprintf(os.Stdout, "Response from `RetrievalAPI.RetrievalVideoTranscript`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRetrievalVideoTranscriptRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **videoTranscriptRequest** | [**VideoTranscriptRequest**](VideoTranscriptRequest.md) |  | 
 **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | 

### Return type

[**VideoTranscriptResponse**](VideoTranscriptResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

