# \ContextAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ContextConfigureProviders**](ContextAPI.md#ContextConfigureProviders) | **Post** /v1/context/providers | Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.
[**ContextProfiles**](ContextAPI.md#ContextProfiles) | **Get** /v1/context/profiles | The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key.
[**ContextProviders**](ContextAPI.md#ContextProviders) | **Get** /v1/context/providers | The providers a context search can name — built in and configured — and how each is (never a key or a token).
[**ContextSearch**](ContextAPI.md#ContextSearch) | **Post** /v1/context | One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.
[**ContextSyncBucket**](ContextAPI.md#ContextSyncBucket) | **Post** /v1/context/providers/{id}/sync | Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.
[**ContextTestProvider**](ContextAPI.md#ContextTestProvider) | **Post** /v1/context/providers/{id}/test | One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word.
[**ContextUploadToBucket**](ContextAPI.md#ContextUploadToBucket) | **Post** /v1/context/providers/{id}/upload | Put a document into a team bucket under its prefix (then a builder indexes it).



## ContextConfigureProviders

> ContextProviderList ContextConfigureProviders(ctx).ContextProviderEdit(contextProviderEdit).Execute()

Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.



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
	contextProviderEdit := []openapiclient.ContextProviderEdit{*openapiclient.NewContextProviderEdit("Id_example")} // []ContextProviderEdit | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextAPI.ContextConfigureProviders(context.Background()).ContextProviderEdit(contextProviderEdit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextAPI.ContextConfigureProviders``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextConfigureProviders`: ContextProviderList
	fmt.Fprintf(os.Stdout, "Response from `ContextAPI.ContextConfigureProviders`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiContextConfigureProvidersRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextProviderEdit** | [**[]ContextProviderEdit**](ContextProviderEdit.md) |  | 

### Return type

[**ContextProviderList**](ContextProviderList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextProfiles

> CloudProfileList ContextProfiles(ctx).Execute()

The cloud profiles on the gateway's computer a source can sign with — names, never a key.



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
	resp, r, err := apiClient.ContextAPI.ContextProfiles(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextAPI.ContextProfiles``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextProfiles`: CloudProfileList
	fmt.Fprintf(os.Stdout, "Response from `ContextAPI.ContextProfiles`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiContextProfilesRequest struct via the builder pattern


### Return type

[**CloudProfileList**](CloudProfileList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextProviders

> ContextProviderList ContextProviders(ctx).Execute()

The providers a context search can name — built in and configured — and how each is (never a key or a token).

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
	resp, r, err := apiClient.ContextAPI.ContextProviders(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextAPI.ContextProviders``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextProviders`: ContextProviderList
	fmt.Fprintf(os.Stdout, "Response from `ContextAPI.ContextProviders`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiContextProvidersRequest struct via the builder pattern


### Return type

[**ContextProviderList**](ContextProviderList.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextSearch

> ContextResponse ContextSearch(ctx).ContextRequest(contextRequest).XChatPanelSources(xChatPanelSources).Execute()

One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.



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
	contextRequest := *openapiclient.NewContextRequest("Query_example") // ContextRequest | 
	xChatPanelSources := "xChatPanelSources_example" // string | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextAPI.ContextSearch(context.Background()).ContextRequest(contextRequest).XChatPanelSources(xChatPanelSources).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextAPI.ContextSearch``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextSearch`: ContextResponse
	fmt.Fprintf(os.Stdout, "Response from `ContextAPI.ContextSearch`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiContextSearchRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextRequest** | [**ContextRequest**](ContextRequest.md) |  | 
 **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | 

### Return type

[**ContextResponse**](ContextResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextSyncBucket

> map[string]interface{} ContextSyncBucket(ctx, id).Execute()

Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.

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
	id := "id_example" // string | The provider id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextAPI.ContextSyncBucket(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextAPI.ContextSyncBucket``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextSyncBucket`: map[string]interface{}
	fmt.Fprintf(os.Stdout, "Response from `ContextAPI.ContextSyncBucket`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The provider id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiContextSyncBucketRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

**map[string]interface{}**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextTestProvider

> ContextTestProvider200Response ContextTestProvider(ctx, id).Execute()

One cheap call to a configured provider — a page of a bucket's listing, a gateway's base list, a Retrieve — with its own error word for word.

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
	id := "id_example" // string | The provider id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextAPI.ContextTestProvider(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextAPI.ContextTestProvider``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextTestProvider`: ContextTestProvider200Response
	fmt.Fprintf(os.Stdout, "Response from `ContextAPI.ContextTestProvider`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The provider id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiContextTestProviderRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**ContextTestProvider200Response**](ContextTestProvider200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextUploadToBucket

> ContextUploadToBucket200Response ContextUploadToBucket(ctx, id).ContextUploadToBucketRequest(contextUploadToBucketRequest).Execute()

Put a document into a team bucket under its prefix (then a builder indexes it).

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
	id := "id_example" // string | The provider id.
	contextUploadToBucketRequest := *openapiclient.NewContextUploadToBucketRequest("Name_example", "Data_example") // ContextUploadToBucketRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextAPI.ContextUploadToBucket(context.Background(), id).ContextUploadToBucketRequest(contextUploadToBucketRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextAPI.ContextUploadToBucket``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextUploadToBucket`: ContextUploadToBucket200Response
	fmt.Fprintf(os.Stdout, "Response from `ContextAPI.ContextUploadToBucket`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The provider id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiContextUploadToBucketRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **contextUploadToBucketRequest** | [**ContextUploadToBucketRequest**](ContextUploadToBucketRequest.md) |  | 

### Return type

[**ContextUploadToBucket200Response**](ContextUploadToBucket200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

