# \DestinationsAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**DestinationsAdd**](DestinationsAPI.md#DestinationsAdd) | **Post** /v1/destinations | Add one destination. A name already in use is refused (409), never overwritten.
[**DestinationsDelete**](DestinationsAPI.md#DestinationsDelete) | **Delete** /v1/destinations/{id} | Remove one destination.
[**DestinationsGet**](DestinationsAPI.md#DestinationsGet) | **Get** /v1/destinations/{id} | One destination. Never a key.
[**DestinationsList**](DestinationsAPI.md#DestinationsList) | **Get** /v1/destinations | The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key.
[**DestinationsUpdate**](DestinationsAPI.md#DestinationsUpdate) | **Put** /v1/destinations/{id} | Change one destination; an &#x60;id&#x60; in the body different from the path renames it.



## DestinationsAdd

> DestinationSaved DestinationsAdd(ctx).DestinationInput(destinationInput).Execute()

Add one destination. A name already in use is refused (409), never overwritten.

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
	destinationInput := *openapiclient.NewDestinationInput("Id_example") // DestinationInput | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.DestinationsAPI.DestinationsAdd(context.Background()).DestinationInput(destinationInput).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `DestinationsAPI.DestinationsAdd``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `DestinationsAdd`: DestinationSaved
	fmt.Fprintf(os.Stdout, "Response from `DestinationsAPI.DestinationsAdd`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiDestinationsAddRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **destinationInput** | [**DestinationInput**](DestinationInput.md) |  | 

### Return type

[**DestinationSaved**](DestinationSaved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## DestinationsDelete

> DestinationsDelete200Response DestinationsDelete(ctx, id).Execute()

Remove one destination.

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
	id := "id_example" // string | The destination's name, URL-encoded (\"Example%20AI\").

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.DestinationsAPI.DestinationsDelete(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `DestinationsAPI.DestinationsDelete``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `DestinationsDelete`: DestinationsDelete200Response
	fmt.Fprintf(os.Stdout, "Response from `DestinationsAPI.DestinationsDelete`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | 

### Other Parameters

Other parameters are passed through a pointer to a apiDestinationsDeleteRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**DestinationsDelete200Response**](DestinationsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## DestinationsGet

> DestinationsGet200Response DestinationsGet(ctx, id).Execute()

One destination. Never a key.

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
	id := "id_example" // string | The destination's name, URL-encoded (\"Example%20AI\").

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.DestinationsAPI.DestinationsGet(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `DestinationsAPI.DestinationsGet``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `DestinationsGet`: DestinationsGet200Response
	fmt.Fprintf(os.Stdout, "Response from `DestinationsAPI.DestinationsGet`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | 

### Other Parameters

Other parameters are passed through a pointer to a apiDestinationsGetRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**DestinationsGet200Response**](DestinationsGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## DestinationsList

> DestinationList DestinationsList(ctx).Execute()

The gateway's own models — every API provider and local agent it can route a turn to. Never a key.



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
	resp, r, err := apiClient.DestinationsAPI.DestinationsList(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `DestinationsAPI.DestinationsList``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `DestinationsList`: DestinationList
	fmt.Fprintf(os.Stdout, "Response from `DestinationsAPI.DestinationsList`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiDestinationsListRequest struct via the builder pattern


### Return type

[**DestinationList**](DestinationList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## DestinationsUpdate

> DestinationSaved DestinationsUpdate(ctx, id).DestinationInput(destinationInput).Execute()

Change one destination; an `id` in the body different from the path renames it.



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
	id := "id_example" // string | The destination's name, URL-encoded (\"Example%20AI\").
	destinationInput := *openapiclient.NewDestinationInput("Id_example") // DestinationInput | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.DestinationsAPI.DestinationsUpdate(context.Background(), id).DestinationInput(destinationInput).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `DestinationsAPI.DestinationsUpdate``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `DestinationsUpdate`: DestinationSaved
	fmt.Fprintf(os.Stdout, "Response from `DestinationsAPI.DestinationsUpdate`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | 

### Other Parameters

Other parameters are passed through a pointer to a apiDestinationsUpdateRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **destinationInput** | [**DestinationInput**](DestinationInput.md) |  | 

### Return type

[**DestinationSaved**](DestinationSaved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

