# \CapabilitiesAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**CapabilitiesDecide**](CapabilitiesAPI.md#CapabilitiesDecide) | **Post** /v1/decide | Typed decisions over a text — a choice, a score or a yes/no, each with a probability.
[**CapabilitiesDeleteKeptAudio**](CapabilitiesAPI.md#CapabilitiesDeleteKeptAudio) | **Delete** /v1/stt/kept | Delete all the kept audio.
[**CapabilitiesDetect**](CapabilitiesAPI.md#CapabilitiesDetect) | **Post** /v1/detect | Find entities in text — the model&#39;s own labels, with offsets and scores.
[**CapabilitiesDictationEdit**](CapabilitiesAPI.md#CapabilitiesDictationEdit) | **Post** /v1/dictation/edit | What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.
[**CapabilitiesDictationEditStatus**](CapabilitiesAPI.md#CapabilitiesDictationEditStatus) | **Get** /v1/dictation/edit | Whether spoken edits work right now — for a settings page to say plainly.
[**CapabilitiesEmbed**](CapabilitiesAPI.md#CapabilitiesEmbed) | **Post** /v1/embeddings | One unit vector per input — OpenAI-shaped embeddings, in the gateway&#39;s own process by default.
[**CapabilitiesForgetKeptAudio**](CapabilitiesAPI.md#CapabilitiesForgetKeptAudio) | **Post** /v1/stt/kept/forget | Delete the audio kept of these meetings.
[**CapabilitiesKeptAudio**](CapabilitiesAPI.md#CapabilitiesKeptAudio) | **Get** /v1/stt/kept | The audio the person chose to keep — how much, and where.
[**CapabilitiesList**](CapabilitiesAPI.md#CapabilitiesList) | **Get** /v1/capabilities | What this provider can do — which capabilities, models, measured cost and runtime state.
[**CapabilitiesRerank**](CapabilitiesAPI.md#CapabilitiesRerank) | **Post** /v1/rerank | Order documents by relevance to a query — a cross-encoder, no language model.



## CapabilitiesDecide

> DecideResponse CapabilitiesDecide(ctx).DecideRequest(decideRequest).Execute()

Typed decisions over a text — a choice, a score or a yes/no, each with a probability.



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
	decideRequest := *openapiclient.NewDecideRequest("State_example", map[string]DecideQuestion{"key": *openapiclient.NewDecideQuestion("Type_example", "Instructions_example")}) // DecideRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.CapabilitiesAPI.CapabilitiesDecide(context.Background()).DecideRequest(decideRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `CapabilitiesAPI.CapabilitiesDecide``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CapabilitiesDecide`: DecideResponse
	fmt.Fprintf(os.Stdout, "Response from `CapabilitiesAPI.CapabilitiesDecide`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiCapabilitiesDecideRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **decideRequest** | [**DecideRequest**](DecideRequest.md) |  | 

### Return type

[**DecideResponse**](DecideResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## CapabilitiesDeleteKeptAudio

> CapabilitiesDeleteKeptAudio200Response CapabilitiesDeleteKeptAudio(ctx).Execute()

Delete all the kept audio.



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
	resp, r, err := apiClient.CapabilitiesAPI.CapabilitiesDeleteKeptAudio(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `CapabilitiesAPI.CapabilitiesDeleteKeptAudio``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CapabilitiesDeleteKeptAudio`: CapabilitiesDeleteKeptAudio200Response
	fmt.Fprintf(os.Stdout, "Response from `CapabilitiesAPI.CapabilitiesDeleteKeptAudio`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiCapabilitiesDeleteKeptAudioRequest struct via the builder pattern


### Return type

[**CapabilitiesDeleteKeptAudio200Response**](CapabilitiesDeleteKeptAudio200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## CapabilitiesDetect

> DetectResponse CapabilitiesDetect(ctx).DetectRequest(detectRequest).Execute()

Find entities in text — the model's own labels, with offsets and scores.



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
	detectRequest := *openapiclient.NewDetectRequest("Text_example") // DetectRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.CapabilitiesAPI.CapabilitiesDetect(context.Background()).DetectRequest(detectRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `CapabilitiesAPI.CapabilitiesDetect``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CapabilitiesDetect`: DetectResponse
	fmt.Fprintf(os.Stdout, "Response from `CapabilitiesAPI.CapabilitiesDetect`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiCapabilitiesDetectRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **detectRequest** | [**DetectRequest**](DetectRequest.md) |  | 

### Return type

[**DetectResponse**](DetectResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## CapabilitiesDictationEdit

> DictationEditResponse CapabilitiesDictationEdit(ctx).DictationEditRequest(dictationEditRequest).Execute()

What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.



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
	dictationEditRequest := *openapiclient.NewDictationEditRequest("Utterance_example") // DictationEditRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.CapabilitiesAPI.CapabilitiesDictationEdit(context.Background()).DictationEditRequest(dictationEditRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `CapabilitiesAPI.CapabilitiesDictationEdit``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CapabilitiesDictationEdit`: DictationEditResponse
	fmt.Fprintf(os.Stdout, "Response from `CapabilitiesAPI.CapabilitiesDictationEdit`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiCapabilitiesDictationEditRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **dictationEditRequest** | [**DictationEditRequest**](DictationEditRequest.md) |  | 

### Return type

[**DictationEditResponse**](DictationEditResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## CapabilitiesDictationEditStatus

> DictationEditStatus CapabilitiesDictationEditStatus(ctx).Execute()

Whether spoken edits work right now — for a settings page to say plainly.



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
	resp, r, err := apiClient.CapabilitiesAPI.CapabilitiesDictationEditStatus(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `CapabilitiesAPI.CapabilitiesDictationEditStatus``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CapabilitiesDictationEditStatus`: DictationEditStatus
	fmt.Fprintf(os.Stdout, "Response from `CapabilitiesAPI.CapabilitiesDictationEditStatus`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiCapabilitiesDictationEditStatusRequest struct via the builder pattern


### Return type

[**DictationEditStatus**](DictationEditStatus.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## CapabilitiesEmbed

> EmbedResponse CapabilitiesEmbed(ctx).EmbedRequest(embedRequest).Execute()

One unit vector per input — OpenAI-shaped embeddings, in the gateway's own process by default.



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
	embedRequest := *openapiclient.NewEmbedRequest(openapiclient.EmbedRequest_input{ArrayOfString: new([]string)}) // EmbedRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.CapabilitiesAPI.CapabilitiesEmbed(context.Background()).EmbedRequest(embedRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `CapabilitiesAPI.CapabilitiesEmbed``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CapabilitiesEmbed`: EmbedResponse
	fmt.Fprintf(os.Stdout, "Response from `CapabilitiesAPI.CapabilitiesEmbed`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiCapabilitiesEmbedRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **embedRequest** | [**EmbedRequest**](EmbedRequest.md) |  | 

### Return type

[**EmbedResponse**](EmbedResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## CapabilitiesForgetKeptAudio

> KeptAudioRemoved CapabilitiesForgetKeptAudio(ctx).CapabilitiesForgetKeptAudioRequest(capabilitiesForgetKeptAudioRequest).Execute()

Delete the audio kept of these meetings.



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
	capabilitiesForgetKeptAudioRequest := *openapiclient.NewCapabilitiesForgetKeptAudioRequest([]string{"Records_example"}) // CapabilitiesForgetKeptAudioRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.CapabilitiesAPI.CapabilitiesForgetKeptAudio(context.Background()).CapabilitiesForgetKeptAudioRequest(capabilitiesForgetKeptAudioRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `CapabilitiesAPI.CapabilitiesForgetKeptAudio``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CapabilitiesForgetKeptAudio`: KeptAudioRemoved
	fmt.Fprintf(os.Stdout, "Response from `CapabilitiesAPI.CapabilitiesForgetKeptAudio`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiCapabilitiesForgetKeptAudioRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **capabilitiesForgetKeptAudioRequest** | [**CapabilitiesForgetKeptAudioRequest**](CapabilitiesForgetKeptAudioRequest.md) |  | 

### Return type

[**KeptAudioRemoved**](KeptAudioRemoved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## CapabilitiesKeptAudio

> KeptAudio CapabilitiesKeptAudio(ctx).Execute()

The audio the person chose to keep — how much, and where.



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
	resp, r, err := apiClient.CapabilitiesAPI.CapabilitiesKeptAudio(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `CapabilitiesAPI.CapabilitiesKeptAudio``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CapabilitiesKeptAudio`: KeptAudio
	fmt.Fprintf(os.Stdout, "Response from `CapabilitiesAPI.CapabilitiesKeptAudio`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiCapabilitiesKeptAudioRequest struct via the builder pattern


### Return type

[**KeptAudio**](KeptAudio.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## CapabilitiesList

> CapabilitiesDocument CapabilitiesList(ctx).Execute()

What this provider can do — which capabilities, models, measured cost and runtime state.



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
	resp, r, err := apiClient.CapabilitiesAPI.CapabilitiesList(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `CapabilitiesAPI.CapabilitiesList``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CapabilitiesList`: CapabilitiesDocument
	fmt.Fprintf(os.Stdout, "Response from `CapabilitiesAPI.CapabilitiesList`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiCapabilitiesListRequest struct via the builder pattern


### Return type

[**CapabilitiesDocument**](CapabilitiesDocument.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## CapabilitiesRerank

> RerankResponse CapabilitiesRerank(ctx).RerankRequest(rerankRequest).Execute()

Order documents by relevance to a query — a cross-encoder, no language model.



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
	rerankRequest := *openapiclient.NewRerankRequest("Query_example", []string{"Documents_example"}) // RerankRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.CapabilitiesAPI.CapabilitiesRerank(context.Background()).RerankRequest(rerankRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `CapabilitiesAPI.CapabilitiesRerank``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `CapabilitiesRerank`: RerankResponse
	fmt.Fprintf(os.Stdout, "Response from `CapabilitiesAPI.CapabilitiesRerank`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiCapabilitiesRerankRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **rerankRequest** | [**RerankRequest**](RerankRequest.md) |  | 

### Return type

[**RerankResponse**](RerankResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

