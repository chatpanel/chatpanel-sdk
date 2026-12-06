# \RuntimeAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**RuntimeAddPlugin**](RuntimeAPI.md#RuntimeAddPlugin) | **Post** /v1/runtime/plugins | Bring an engine — a manifest validated, then saved to ~/.chatpanel/engines (0600). The machine&#39;s owner only.
[**RuntimeEngine**](RuntimeAPI.md#RuntimeEngine) | **Post** /v1/runtime/engines/{name} | Start the container engine (Podman — creates and starts its machine where one is needed).
[**RuntimePlan**](RuntimeAPI.md#RuntimePlan) | **Get** /v1/runtime/plan | Will this local model run now? Weights + the KV cache for the context + 10% headroom, against what is free.
[**RuntimePlugins**](RuntimeAPI.md#RuntimePlugins) | **Get** /v1/runtime/plugins | Every engine — a brought one&#39;s manifest, a built-in&#39;s summary — and the manifests refused, with their reasons.
[**RuntimeRecipe**](RuntimeAPI.md#RuntimeRecipe) | **Get** /v1/runtime/recipe | What a GGUF repo runs as on this machine, before anything is downloaded.
[**RuntimeRemovePlugin**](RuntimeAPI.md#RuntimeRemovePlugin) | **Delete** /v1/runtime/plugins/{id} | Remove an engine brought as a manifest — stopped first. A shipped one cannot be removed, only replaced.
[**RuntimeService**](RuntimeAPI.md#RuntimeService) | **Post** /v1/runtime/services/{id} | Start or stop a catalogue service, or pick a capability container&#39;s model — each runs loopback-only and the gateway points at it.
[**RuntimeStatus**](RuntimeAPI.md#RuntimeStatus) | **Get** /v1/runtime | The runtime — the process sandbox, what is running now, the container engine, the services.



## RuntimeAddPlugin

> RuntimePlugins RuntimeAddPlugin(ctx).RuntimeAddPluginRequest(runtimeAddPluginRequest).Execute()

Bring an engine — a manifest validated, then saved to ~/.chatpanel/engines (0600). The machine's owner only.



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
	runtimeAddPluginRequest := *openapiclient.NewRuntimeAddPluginRequest(map[string]interface{}(123)) // RuntimeAddPluginRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RuntimeAPI.RuntimeAddPlugin(context.Background()).RuntimeAddPluginRequest(runtimeAddPluginRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RuntimeAPI.RuntimeAddPlugin``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RuntimeAddPlugin`: RuntimePlugins
	fmt.Fprintf(os.Stdout, "Response from `RuntimeAPI.RuntimeAddPlugin`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRuntimeAddPluginRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **runtimeAddPluginRequest** | [**RuntimeAddPluginRequest**](RuntimeAddPluginRequest.md) |  | 

### Return type

[**RuntimePlugins**](RuntimePlugins.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RuntimeEngine

> RuntimeActionResult RuntimeEngine(ctx, name).RuntimeEngineRequest(runtimeEngineRequest).Execute()

Start the container engine (Podman — creates and starts its machine where one is needed).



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
	name := "name_example" // string | 
	runtimeEngineRequest := *openapiclient.NewRuntimeEngineRequest() // RuntimeEngineRequest |  (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RuntimeAPI.RuntimeEngine(context.Background(), name).RuntimeEngineRequest(runtimeEngineRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RuntimeAPI.RuntimeEngine``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RuntimeEngine`: RuntimeActionResult
	fmt.Fprintf(os.Stdout, "Response from `RuntimeAPI.RuntimeEngine`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**name** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiRuntimeEngineRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **runtimeEngineRequest** | [**RuntimeEngineRequest**](RuntimeEngineRequest.md) |  | 

### Return type

[**RuntimeActionResult**](RuntimeActionResult.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RuntimePlan

> RuntimePlan RuntimePlan(ctx).Service(service).Model(model).ContextTokens(contextTokens).NeedMb(needMb).Execute()

Will this local model run now? Weights + the KV cache for the context + 10% headroom, against what is free.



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
	service := "service_example" // string |  (optional) (default to "mlx")
	model := "model_example" // string | A catalogue id or a Hugging Face owner/name; the service's current model when absent. (optional)
	contextTokens := int32(56) // int32 | The context in tokens; the service's own window when absent. (optional)
	needMb := int32(56) // int32 | The model's peak memory while serving, for a model the catalogue does not list. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RuntimeAPI.RuntimePlan(context.Background()).Service(service).Model(model).ContextTokens(contextTokens).NeedMb(needMb).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RuntimeAPI.RuntimePlan``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RuntimePlan`: RuntimePlan
	fmt.Fprintf(os.Stdout, "Response from `RuntimeAPI.RuntimePlan`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRuntimePlanRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **service** | **string** |  | [default to &quot;mlx&quot;]
 **model** | **string** | A catalogue id or a Hugging Face owner/name; the service&#39;s current model when absent. | 
 **contextTokens** | **int32** | The context in tokens; the service&#39;s own window when absent. | 
 **needMb** | **int32** | The model&#39;s peak memory while serving, for a model the catalogue does not list. | 

### Return type

[**RuntimePlan**](RuntimePlan.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RuntimePlugins

> RuntimePlugins RuntimePlugins(ctx).Execute()

Every engine — a brought one's manifest, a built-in's summary — and the manifests refused, with their reasons.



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
	resp, r, err := apiClient.RuntimeAPI.RuntimePlugins(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RuntimeAPI.RuntimePlugins``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RuntimePlugins`: RuntimePlugins
	fmt.Fprintf(os.Stdout, "Response from `RuntimeAPI.RuntimePlugins`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiRuntimePluginsRequest struct via the builder pattern


### Return type

[**RuntimePlugins**](RuntimePlugins.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RuntimeRecipe

> RuntimeRecipe RuntimeRecipe(ctx).Model(model).Service(service).Execute()

What a GGUF repo runs as on this machine, before anything is downloaded.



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
	model := "model_example" // string | A Hugging Face owner/name, or owner/name:QUANT.
	service := "service_example" // string |  (optional) (default to "llama")

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RuntimeAPI.RuntimeRecipe(context.Background()).Model(model).Service(service).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RuntimeAPI.RuntimeRecipe``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RuntimeRecipe`: RuntimeRecipe
	fmt.Fprintf(os.Stdout, "Response from `RuntimeAPI.RuntimeRecipe`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRuntimeRecipeRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **model** | **string** | A Hugging Face owner/name, or owner/name:QUANT. | 
 **service** | **string** |  | [default to &quot;llama&quot;]

### Return type

[**RuntimeRecipe**](RuntimeRecipe.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RuntimeRemovePlugin

> RuntimePlugins RuntimeRemovePlugin(ctx, id).Execute()

Remove an engine brought as a manifest — stopped first. A shipped one cannot be removed, only replaced.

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
	id := "id_example" // string | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RuntimeAPI.RuntimeRemovePlugin(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RuntimeAPI.RuntimeRemovePlugin``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RuntimeRemovePlugin`: RuntimePlugins
	fmt.Fprintf(os.Stdout, "Response from `RuntimeAPI.RuntimeRemovePlugin`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiRuntimeRemovePluginRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**RuntimePlugins**](RuntimePlugins.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RuntimeService

> RuntimeActionResult RuntimeService(ctx, id).RuntimeServiceRequest(runtimeServiceRequest).Execute()

Start or stop a catalogue service, or pick a capability container's model — each runs loopback-only and the gateway points at it.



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
	id := "id_example" // string | A service id from `GET /v1/runtime` — searxng, reranker, opendecision, llama, …
	runtimeServiceRequest := *openapiclient.NewRuntimeServiceRequest() // RuntimeServiceRequest |  (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RuntimeAPI.RuntimeService(context.Background(), id).RuntimeServiceRequest(runtimeServiceRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RuntimeAPI.RuntimeService``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RuntimeService`: RuntimeActionResult
	fmt.Fprintf(os.Stdout, "Response from `RuntimeAPI.RuntimeService`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | A service id from &#x60;GET /v1/runtime&#x60; — searxng, reranker, opendecision, llama, … | 

### Other Parameters

Other parameters are passed through a pointer to a apiRuntimeServiceRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **runtimeServiceRequest** | [**RuntimeServiceRequest**](RuntimeServiceRequest.md) |  | 

### Return type

[**RuntimeActionResult**](RuntimeActionResult.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RuntimeStatus

> RuntimeDocument RuntimeStatus(ctx).Execute()

The runtime — the process sandbox, what is running now, the container engine, the services.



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
	resp, r, err := apiClient.RuntimeAPI.RuntimeStatus(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RuntimeAPI.RuntimeStatus``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RuntimeStatus`: RuntimeDocument
	fmt.Fprintf(os.Stdout, "Response from `RuntimeAPI.RuntimeStatus`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiRuntimeStatusRequest struct via the builder pattern


### Return type

[**RuntimeDocument**](RuntimeDocument.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

