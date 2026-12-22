# \ContextsAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ContextsCreate**](ContextsAPI.md#ContextsCreate) | **Post** /v1/contexts | Make a context.
[**ContextsEdit**](ContextsAPI.md#ContextsEdit) | **Patch** /v1/contexts/{contextId} | Rename a context, or change its colour, what it is about or its keywords.
[**ContextsGet**](ContextsAPI.md#ContextsGet) | **Get** /v1/contexts/{contextId} | A context and what it holds — each item by id, kind and title, never its body.
[**ContextsItems**](ContextsAPI.md#ContextsItems) | **Post** /v1/contexts/{contextId}/items | Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.
[**ContextsList**](ContextsAPI.md#ContextsList) | **Get** /v1/contexts | The person&#39;s contexts — what their chats, notes and meetings are about — with what each holds.
[**ContextsPeople**](ContextsAPI.md#ContextsPeople) | **Post** /v1/contexts/{contextId}/people | Share a context with people or groups by role, or take them off (null). Needs the manage role.
[**ContextsRemove**](ContextsAPI.md#ContextsRemove) | **Delete** /v1/contexts/{contextId} | Delete a context. Its chats, notes and meetings stay.
[**ContextsResources**](ContextsAPI.md#ContextsResources) | **Post** /v1/contexts/{contextId}/resources | Add or take out members and refs in one typed list — the industry&#39;s &#x60;resources&#x60; (a Copilot Space&#39;s, an Anthropic session&#39;s).
[**ContextsScope**](ContextsAPI.md#ContextsScope) | **Get** /v1/contexts/{contextId}/scope | What a turn inside a context searches (its item ids) and the one line it is told.
[**ContextsSuggest**](ContextsAPI.md#ContextsSuggest) | **Post** /v1/contexts/suggest | Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.
[**ContextsTurn**](ContextsAPI.md#ContextsTurn) | **Get** /v1/contexts/turn | What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders&#39; instructions, the knowledge bases its refs bring, the tools it narrows to.



## ContextsCreate

> InlineObject ContextsCreate(ctx).ContextEdit(contextEdit).Execute()

Make a context.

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
	contextEdit := *openapiclient.NewContextEdit() // ContextEdit | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextsAPI.ContextsCreate(context.Background()).ContextEdit(contextEdit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextsAPI.ContextsCreate``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextsCreate`: InlineObject
	fmt.Fprintf(os.Stdout, "Response from `ContextsAPI.ContextsCreate`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiContextsCreateRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextEdit** | [**ContextEdit**](ContextEdit.md) |  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextsEdit

> InlineObject ContextsEdit(ctx, contextId).ContextEdit(contextEdit).Execute()

Rename a context, or change its colour, what it is about or its keywords.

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
	contextId := "contextId_example" // string | 
	contextEdit := *openapiclient.NewContextEdit() // ContextEdit | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextsAPI.ContextsEdit(context.Background(), contextId).ContextEdit(contextEdit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextsAPI.ContextsEdit``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextsEdit`: InlineObject
	fmt.Fprintf(os.Stdout, "Response from `ContextsAPI.ContextsEdit`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**contextId** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiContextsEditRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **contextEdit** | [**ContextEdit**](ContextEdit.md) |  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextsGet

> ContextsGet200Response ContextsGet(ctx, contextId).Execute()

A context and what it holds — each item by id, kind and title, never its body.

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
	contextId := "contextId_example" // string | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextsAPI.ContextsGet(context.Background(), contextId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextsAPI.ContextsGet``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextsGet`: ContextsGet200Response
	fmt.Fprintf(os.Stdout, "Response from `ContextsAPI.ContextsGet`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**contextId** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiContextsGetRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**ContextsGet200Response**](ContextsGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextsItems

> InlineObject ContextsItems(ctx, contextId).ContextsItemsRequest(contextsItemsRequest).Execute()

Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.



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
	contextId := "contextId_example" // string | 
	contextsItemsRequest := *openapiclient.NewContextsItemsRequest() // ContextsItemsRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextsAPI.ContextsItems(context.Background(), contextId).ContextsItemsRequest(contextsItemsRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextsAPI.ContextsItems``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextsItems`: InlineObject
	fmt.Fprintf(os.Stdout, "Response from `ContextsAPI.ContextsItems`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**contextId** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiContextsItemsRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **contextsItemsRequest** | [**ContextsItemsRequest**](ContextsItemsRequest.md) |  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextsList

> ContextsList200Response ContextsList(ctx).Execute()

The person's contexts — what their chats, notes and meetings are about — with what each holds.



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
	resp, r, err := apiClient.ContextsAPI.ContextsList(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextsAPI.ContextsList``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextsList`: ContextsList200Response
	fmt.Fprintf(os.Stdout, "Response from `ContextsAPI.ContextsList`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiContextsListRequest struct via the builder pattern


### Return type

[**ContextsList200Response**](ContextsList200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextsPeople

> InlineObject ContextsPeople(ctx, contextId).RequestBody(requestBody).Execute()

Share a context with people or groups by role, or take them off (null). Needs the manage role.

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
	contextId := "contextId_example" // string | 
	requestBody := map[string]*string{"key": "Inner_example"} // map[string]*string | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextsAPI.ContextsPeople(context.Background(), contextId).RequestBody(requestBody).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextsAPI.ContextsPeople``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextsPeople`: InlineObject
	fmt.Fprintf(os.Stdout, "Response from `ContextsAPI.ContextsPeople`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**contextId** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiContextsPeopleRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **requestBody** | **map[string]string** |  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextsRemove

> ContextsRemove200Response ContextsRemove(ctx, contextId).Execute()

Delete a context. Its chats, notes and meetings stay.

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
	contextId := "contextId_example" // string | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextsAPI.ContextsRemove(context.Background(), contextId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextsAPI.ContextsRemove``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextsRemove`: ContextsRemove200Response
	fmt.Fprintf(os.Stdout, "Response from `ContextsAPI.ContextsRemove`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**contextId** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiContextsRemoveRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**ContextsRemove200Response**](ContextsRemove200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextsResources

> InlineObject ContextsResources(ctx, contextId).ContextsResourcesRequest(contextsResourcesRequest).Execute()

Add or take out members and refs in one typed list — the industry's `resources` (a Copilot Space's, an Anthropic session's).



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
	contextId := "contextId_example" // string | 
	contextsResourcesRequest := *openapiclient.NewContextsResourcesRequest() // ContextsResourcesRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextsAPI.ContextsResources(context.Background(), contextId).ContextsResourcesRequest(contextsResourcesRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextsAPI.ContextsResources``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextsResources`: InlineObject
	fmt.Fprintf(os.Stdout, "Response from `ContextsAPI.ContextsResources`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**contextId** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiContextsResourcesRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **contextsResourcesRequest** | [**ContextsResourcesRequest**](ContextsResourcesRequest.md) |  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextsScope

> ContextsScope200Response ContextsScope(ctx, contextId).Execute()

What a turn inside a context searches (its item ids) and the one line it is told.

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
	contextId := "contextId_example" // string | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextsAPI.ContextsScope(context.Background(), contextId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextsAPI.ContextsScope``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextsScope`: ContextsScope200Response
	fmt.Fprintf(os.Stdout, "Response from `ContextsAPI.ContextsScope`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**contextId** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiContextsScopeRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**ContextsScope200Response**](ContextsScope200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextsSuggest

> ContextsSuggest200Response ContextsSuggest(ctx).ContextsSuggestRequest(contextsSuggestRequest).Execute()

Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.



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
	contextsSuggestRequest := *openapiclient.NewContextsSuggestRequest() // ContextsSuggestRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextsAPI.ContextsSuggest(context.Background()).ContextsSuggestRequest(contextsSuggestRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextsAPI.ContextsSuggest``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextsSuggest`: ContextsSuggest200Response
	fmt.Fprintf(os.Stdout, "Response from `ContextsAPI.ContextsSuggest`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiContextsSuggestRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextsSuggestRequest** | [**ContextsSuggestRequest**](ContextsSuggestRequest.md) |  | 

### Return type

[**ContextsSuggest200Response**](ContextsSuggest200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ContextsTurn

> ContextsTurn200Response ContextsTurn(ctx).Chat(chat).Named(named).Closed(closed).Execute()

What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders' instructions, the knowledge bases its refs bring, the tools it narrows to.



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
	chat := "chat_example" // string | The chat's id (`chat:<id>` or the bare id).
	named := "named_example" // string | Binder (context) ids put on this turn, comma-separated. (optional)
	closed := "closed_example" // string | Folder refs (`folder:<id>`, comma-separated) the caller cannot open on its machine — left out of `folders` and named on the line as out of reach; `*` (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.ContextsAPI.ContextsTurn(context.Background()).Chat(chat).Named(named).Closed(closed).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ContextsAPI.ContextsTurn``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ContextsTurn`: ContextsTurn200Response
	fmt.Fprintf(os.Stdout, "Response from `ContextsAPI.ContextsTurn`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiContextsTurnRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **chat** | **string** | The chat&#39;s id (&#x60;chat:&lt;id&gt;&#x60; or the bare id). | 
 **named** | **string** | Binder (context) ids put on this turn, comma-separated. | 
 **closed** | **string** | Folder refs (&#x60;folder:&lt;id&gt;&#x60;, comma-separated) the caller cannot open on its machine — left out of &#x60;folders&#x60; and named on the line as out of reach; &#x60;*&#x60; (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking. | 

### Return type

[**ContextsTurn200Response**](ContextsTurn200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

