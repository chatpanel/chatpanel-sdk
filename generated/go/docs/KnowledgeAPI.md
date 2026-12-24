# \KnowledgeAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**KnowledgeAccess**](KnowledgeAPI.md#KnowledgeAccess) | **Get** /v1/kb/{id}/access | Who may use a base — every agent, or the ones named.
[**KnowledgeAdd**](KnowledgeAPI.md#KnowledgeAdd) | **Post** /v1/kb/{id}/documents | Add a document — bytes, a path on this machine, a URL, or text — and index it.
[**KnowledgeCatalog**](KnowledgeAPI.md#KnowledgeCatalog) | **Get** /v1/kb/{id}/catalog | The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.
[**KnowledgeChanges**](KnowledgeAPI.md#KnowledgeChanges) | **Post** /v1/kb/{id}/changes | What is new in a base since a day — the statements that changed — and which fields to ask again.
[**KnowledgeCreate**](KnowledgeAPI.md#KnowledgeCreate) | **Post** /v1/kb | Create a knowledge base (or return the one with that id).
[**KnowledgeDelete**](KnowledgeAPI.md#KnowledgeDelete) | **Delete** /v1/kb/{id} | Delete a base and its folder.
[**KnowledgeDocuments**](KnowledgeAPI.md#KnowledgeDocuments) | **Get** /v1/kb/{id}/documents | The documents in a base.
[**KnowledgeEmbed**](KnowledgeAPI.md#KnowledgeEmbed) | **Post** /v1/kb/{id}/embed | Embed every passage that has no vector yet, and say where the embedder stands.
[**KnowledgeExtract**](KnowledgeAPI.md#KnowledgeExtract) | **Post** /v1/kb/{id}/extract | A JSON Schema filled from a base — every value with the words that state it and where they are.
[**KnowledgeGraph**](KnowledgeAPI.md#KnowledgeGraph) | **Post** /v1/kb/{id}/graph | Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward &#x60;query&#x60;), its neighbours up to &#x60;hops&#x60; away — or the path between two.
[**KnowledgeInstructions**](KnowledgeAPI.md#KnowledgeInstructions) | **Get** /v1/kb/{id}/instructions | How a model should answer from a base — its administrator&#39;s instructions, or null.
[**KnowledgeItems**](KnowledgeAPI.md#KnowledgeItems) | **Get** /v1/kb/{id}/items | Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.
[**KnowledgeList**](KnowledgeAPI.md#KnowledgeList) | **Get** /v1/kb | The knowledge bases on this machine.
[**KnowledgeMark**](KnowledgeAPI.md#KnowledgeMark) | **Post** /v1/kb/{id}/marks | Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.
[**KnowledgeNote**](KnowledgeAPI.md#KnowledgeNote) | **Post** /v1/kb/{id}/notes | File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.
[**KnowledgeNoteStatus**](KnowledgeAPI.md#KnowledgeNoteStatus) | **Post** /v1/kb/{id}/notes/{note} | Accept a proposed note, withdraw it to proposed, or remove it.
[**KnowledgeNotes**](KnowledgeAPI.md#KnowledgeNotes) | **Get** /v1/kb/{id}/notes | The notes filed into a base.
[**KnowledgeOutline**](KnowledgeAPI.md#KnowledgeOutline) | **Get** /v1/kb/{id}/outline | The table of contents a document&#39;s headings imply — every section once, with where it starts.
[**KnowledgePage**](KnowledgeAPI.md#KnowledgePage) | **Get** /v1/kb/{id}/documents/{doc} | One page of a document, from the index.
[**KnowledgePages**](KnowledgeAPI.md#KnowledgePages) | **Get** /v1/kb/{id}/pages | One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.
[**KnowledgePassage**](KnowledgeAPI.md#KnowledgePassage) | **Get** /v1/kb/{id}/passages/{passage} | One passage by id, with its citation.
[**KnowledgePictures**](KnowledgeAPI.md#KnowledgePictures) | **Post** /v1/kb/{id}/pictures | The pictures in a base&#39;s PDFs read by a model that sees, checked and added to what a search finds.
[**KnowledgePolicy**](KnowledgeAPI.md#KnowledgePolicy) | **Get** /v1/kb/{id}/policy | Which documents this base is read from, and the order of authority among them.
[**KnowledgeRemoveDocument**](KnowledgeAPI.md#KnowledgeRemoveDocument) | **Delete** /v1/kb/{id}/documents/{doc} | Remove a document, its passages and vectors (notes keep their text and lose the cite).
[**KnowledgeRename**](KnowledgeAPI.md#KnowledgeRename) | **Post** /v1/kb/{id}/name | Rename a base — the owner&#39;s act (this gateway&#39;s token).
[**KnowledgeReport**](KnowledgeAPI.md#KnowledgeReport) | **Get** /v1/kb/{id}/report | The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.
[**KnowledgeResearch**](KnowledgeAPI.md#KnowledgeResearch) | **Post** /v1/kb/{id}/research | The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.
[**KnowledgeReveal**](KnowledgeAPI.md#KnowledgeReveal) | **Post** /v1/kb/{id}/reveal | Show a document, a kept folder or the base&#39;s own folder in the file manager of the computer the gateway runs on.
[**KnowledgeScore**](KnowledgeAPI.md#KnowledgeScore) | **Post** /v1/kb/{id}/score | Score an extraction against known answers, and name the stage that lost each one.
[**KnowledgeSearch**](KnowledgeAPI.md#KnowledgeSearch) | **Post** /v1/kb/{id}/search | The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.
[**KnowledgeSetAccess**](KnowledgeAPI.md#KnowledgeSetAccess) | **Post** /v1/kb/{id}/access | Grant a base to every agent or to the ones named — the owner&#39;s act.
[**KnowledgeSetCatalog**](KnowledgeAPI.md#KnowledgeSetCatalog) | **Post** /v1/kb/{id}/catalog | Keep a field catalog with the base; an empty object clears it.
[**KnowledgeSetInstructions**](KnowledgeAPI.md#KnowledgeSetInstructions) | **Post** /v1/kb/{id}/instructions | Set a base&#39;s instructions — the administrator&#39;s act (this gateway&#39;s token).
[**KnowledgeSetPolicy**](KnowledgeAPI.md#KnowledgeSetPolicy) | **Post** /v1/kb/{id}/policy | Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.
[**KnowledgeSetSight**](KnowledgeAPI.md#KnowledgeSetSight) | **Post** /v1/kb/{id}/sight | Name the model that looks at a base&#39;s pages.
[**KnowledgeSight**](KnowledgeAPI.md#KnowledgeSight) | **Get** /v1/kb/{id}/sight | Which model looks at a base&#39;s pages, and how many still wait for it.
[**KnowledgeStatus**](KnowledgeAPI.md#KnowledgeStatus) | **Get** /v1/kb/{id} | What a base holds — its documents, passages, notes, vectors, entities and connections.
[**KnowledgeSync**](KnowledgeAPI.md#KnowledgeSync) | **Post** /v1/kb/{id}/sync | Keep a folder in a base — read only what is new or changed, drop what is gone.
[**KnowledgeVersions**](KnowledgeAPI.md#KnowledgeVersions) | **Get** /v1/kb/{id}/versions | The documents that are published again and again, each with its versions and which one holds.
[**KnowledgeWholeGraph**](KnowledgeAPI.md#KnowledgeWholeGraph) | **Get** /v1/kb/{id}/graph | The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.



## KnowledgeAccess

> KbAccessResponse KnowledgeAccess(ctx, id).Execute()

Who may use a base — every agent, or the ones named.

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
	id := "id_example" // string | The base id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeAccess(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeAccess``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeAccess`: KbAccessResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeAccess`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeAccessRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**KbAccessResponse**](KbAccessResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeAdd

> KbAddResponse KnowledgeAdd(ctx, id).KbAddRequest(kbAddRequest).Execute()

Add a document — bytes, a path on this machine, a URL, or text — and index it.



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
	id := "id_example" // string | The base id.
	kbAddRequest := *openapiclient.NewKbAddRequest() // KbAddRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeAdd(context.Background(), id).KbAddRequest(kbAddRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeAdd``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeAdd`: KbAddResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeAdd`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeAddRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbAddRequest** | [**KbAddRequest**](KbAddRequest.md) |  | 

### Return type

[**KbAddResponse**](KbAddResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeCatalog

> KbCatalogResponse KnowledgeCatalog(ctx, id).Execute()

The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.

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
	id := "id_example" // string | The base id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeCatalog(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeCatalog``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeCatalog`: KbCatalogResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeCatalog`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeCatalogRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**KbCatalogResponse**](KbCatalogResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeChanges

> KbChanges KnowledgeChanges(ctx, id).KbChangesRequest(kbChangesRequest).Execute()

What is new in a base since a day — the statements that changed — and which fields to ask again.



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
	id := "id_example" // string | The base id.
	kbChangesRequest := *openapiclient.NewKbChangesRequest() // KbChangesRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeChanges(context.Background(), id).KbChangesRequest(kbChangesRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeChanges``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeChanges`: KbChanges
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeChanges`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeChangesRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbChangesRequest** | [**KbChangesRequest**](KbChangesRequest.md) |  | 

### Return type

[**KbChanges**](KbChanges.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeCreate

> KbStatusResponse KnowledgeCreate(ctx).KbCreateRequest(kbCreateRequest).Execute()

Create a knowledge base (or return the one with that id).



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
	kbCreateRequest := *openapiclient.NewKbCreateRequest() // KbCreateRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeCreate(context.Background()).KbCreateRequest(kbCreateRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeCreate``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeCreate`: KbStatusResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeCreate`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeCreateRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kbCreateRequest** | [**KbCreateRequest**](KbCreateRequest.md) |  | 

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeDelete

> KbOkResponse KnowledgeDelete(ctx, id).Execute()

Delete a base and its folder.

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
	id := "id_example" // string | The base id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeDelete(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeDelete``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeDelete`: KbOkResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeDelete`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeDeleteRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**KbOkResponse**](KbOkResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeDocuments

> KbDocuments KnowledgeDocuments(ctx, id).Execute()

The documents in a base.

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
	id := "id_example" // string | The base id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeDocuments(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeDocuments``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeDocuments`: KbDocuments
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeDocuments`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeDocumentsRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**KbDocuments**](KbDocuments.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeEmbed

> KbEmbedResponse KnowledgeEmbed(ctx, id).Body(body).Execute()

Embed every passage that has no vector yet, and say where the embedder stands.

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
	id := "id_example" // string | The base id.
	body := map[string]interface{}{ ... } // map[string]interface{} |  (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeEmbed(context.Background(), id).Body(body).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeEmbed``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeEmbed`: KbEmbedResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeEmbed`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeEmbedRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **body** | **map[string]interface{}** |  | 

### Return type

[**KbEmbedResponse**](KbEmbedResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeExtract

> KbExtractResponse KnowledgeExtract(ctx, id).KbExtractRequest(kbExtractRequest).Execute()

A JSON Schema filled from a base — every value with the words that state it and where they are.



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
	id := "id_example" // string | The base id.
	kbExtractRequest := *openapiclient.NewKbExtractRequest() // KbExtractRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeExtract(context.Background(), id).KbExtractRequest(kbExtractRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeExtract``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeExtract`: KbExtractResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeExtract`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeExtractRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbExtractRequest** | [**KbExtractRequest**](KbExtractRequest.md) |  | 

### Return type

[**KbExtractResponse**](KbExtractResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, text/event-stream

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeGraph

> KbGraphResponse KnowledgeGraph(ctx, id).KbGraphRequest(kbGraphRequest).Execute()

Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward `query`), its neighbours up to `hops` away — or the path between two.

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
	id := "id_example" // string | The base id.
	kbGraphRequest := *openapiclient.NewKbGraphRequest("Node_example") // KbGraphRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeGraph(context.Background(), id).KbGraphRequest(kbGraphRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeGraph``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeGraph`: KbGraphResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeGraph`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeGraphRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbGraphRequest** | [**KbGraphRequest**](KbGraphRequest.md) |  | 

### Return type

[**KbGraphResponse**](KbGraphResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeInstructions

> KbInstructionsResponse KnowledgeInstructions(ctx, id).Execute()

How a model should answer from a base — its administrator's instructions, or null.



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
	id := "id_example" // string | The base id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeInstructions(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeInstructions``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeInstructions`: KbInstructionsResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeInstructions`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeInstructionsRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**KbInstructionsResponse**](KbInstructionsResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeItems

> KbItems KnowledgeItems(ctx, id).Kind(kind).Q(q).Offset(offset).Limit(limit).Execute()

Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.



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
	id := "id_example" // string | The Library, `chap-library`.
	kind := "kind_example" // string | One kind; every kind when omitted. (optional)
	q := "q_example" // string | Words the title has. (optional)
	offset := int32(56) // int32 | Where to start. (optional) (default to 0)
	limit := int32(56) // int32 | How many. (optional) (default to 100)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeItems(context.Background(), id).Kind(kind).Q(q).Offset(offset).Limit(limit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeItems``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeItems`: KbItems
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeItems`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The Library, &#x60;chap-library&#x60;. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeItemsRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kind** | **string** | One kind; every kind when omitted. | 
 **q** | **string** | Words the title has. | 
 **offset** | **int32** | Where to start. | [default to 0]
 **limit** | **int32** | How many. | [default to 100]

### Return type

[**KbItems**](KbItems.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeList

> KbList KnowledgeList(ctx).View(view).Execute()

The knowledge bases on this machine.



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
	view := "view_example" // string | `card` — the library view (gateway 0.147.0). (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeList(context.Background()).View(view).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeList``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeList`: KbList
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeList`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeListRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **view** | **string** | &#x60;card&#x60; — the library view (gateway 0.147.0). | 

### Return type

[**KbList**](KbList.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeMark

> KbMarksResponse KnowledgeMark(ctx, id).KbMarksRequest(kbMarksRequest).Execute()

Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.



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
	id := "id_example" // string | The base id.
	kbMarksRequest := *openapiclient.NewKbMarksRequest([]openapiclient.KbMark{*openapiclient.NewKbMark()}) // KbMarksRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeMark(context.Background(), id).KbMarksRequest(kbMarksRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeMark``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeMark`: KbMarksResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeMark`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeMarkRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbMarksRequest** | [**KbMarksRequest**](KbMarksRequest.md) |  | 

### Return type

[**KbMarksResponse**](KbMarksResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeNote

> KbNoteResponse KnowledgeNote(ctx, id).KbNoteRequest(kbNoteRequest).Execute()

File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.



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
	id := "id_example" // string | The base id.
	kbNoteRequest := *openapiclient.NewKbNoteRequest("Text_example") // KbNoteRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeNote(context.Background(), id).KbNoteRequest(kbNoteRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeNote``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeNote`: KbNoteResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeNote`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeNoteRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbNoteRequest** | [**KbNoteRequest**](KbNoteRequest.md) |  | 

### Return type

[**KbNoteResponse**](KbNoteResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeNoteStatus

> KbNoteResponse KnowledgeNoteStatus(ctx, id, note).KbNoteStatusRequest(kbNoteStatusRequest).Execute()

Accept a proposed note, withdraw it to proposed, or remove it.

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
	id := "id_example" // string | The base id.
	note := "note_example" // string | The note id.
	kbNoteStatusRequest := *openapiclient.NewKbNoteStatusRequest("Status_example") // KbNoteStatusRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeNoteStatus(context.Background(), id, note).KbNoteStatusRequest(kbNoteStatusRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeNoteStatus``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeNoteStatus`: KbNoteResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeNoteStatus`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 
**note** | **string** | The note id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeNoteStatusRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


 **kbNoteStatusRequest** | [**KbNoteStatusRequest**](KbNoteStatusRequest.md) |  | 

### Return type

[**KbNoteResponse**](KbNoteResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeNotes

> KbNotes KnowledgeNotes(ctx, id).Execute()

The notes filed into a base.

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
	id := "id_example" // string | The base id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeNotes(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeNotes``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeNotes`: KbNotes
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeNotes`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeNotesRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**KbNotes**](KbNotes.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeOutline

> KbOutline KnowledgeOutline(ctx, id).Doc(doc).Execute()

The table of contents a document's headings imply — every section once, with where it starts.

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
	id := "id_example" // string | The base id.
	doc := "doc_example" // string | One document; omit for all. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeOutline(context.Background(), id).Doc(doc).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeOutline``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeOutline`: KbOutline
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeOutline`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeOutlineRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **doc** | **string** | One document; omit for all. | 

### Return type

[**KbOutline**](KbOutline.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgePage

> KbPage KnowledgePage(ctx, id, doc).Page(page).Execute()

One page of a document, from the index.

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
	id := "id_example" // string | The base id.
	doc := "doc_example" // string | The document id.
	page := int32(56) // int32 | The page to read. (optional) (default to 1)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgePage(context.Background(), id, doc).Page(page).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgePage``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgePage`: KbPage
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgePage`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 
**doc** | **string** | The document id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgePageRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


 **page** | **int32** | The page to read. | [default to 1]

### Return type

[**KbPage**](KbPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgePages

> KbPageStrip KnowledgePages(ctx, id).Doc(doc).Execute()

One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.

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
	id := "id_example" // string | The base id.
	doc := "doc_example" // string | The document; the first one when omitted. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgePages(context.Background(), id).Doc(doc).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgePages``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgePages`: KbPageStrip
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgePages`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgePagesRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **doc** | **string** | The document; the first one when omitted. | 

### Return type

[**KbPageStrip**](KbPageStrip.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgePassage

> KbPassage KnowledgePassage(ctx, id, passage).Execute()

One passage by id, with its citation.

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
	id := "id_example" // string | The base id.
	passage := "passage_example" // string | A passage id (`<doc>#<n>`) or a note id (`note:<id>`).

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgePassage(context.Background(), id, passage).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgePassage``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgePassage`: KbPassage
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgePassage`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 
**passage** | **string** | A passage id (&#x60;&lt;doc&gt;#&lt;n&gt;&#x60;) or a note id (&#x60;note:&lt;id&gt;&#x60;). | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgePassageRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------



### Return type

[**KbPassage**](KbPassage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgePictures

> KbPicturesResponse KnowledgePictures(ctx, id).KbPicturesRequest(kbPicturesRequest).Execute()

The pictures in a base's PDFs read by a model that sees, checked and added to what a search finds.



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
	id := "id_example" // string | The base id.
	kbPicturesRequest := *openapiclient.NewKbPicturesRequest("Model_example") // KbPicturesRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgePictures(context.Background(), id).KbPicturesRequest(kbPicturesRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgePictures``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgePictures`: KbPicturesResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgePictures`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgePicturesRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbPicturesRequest** | [**KbPicturesRequest**](KbPicturesRequest.md) |  | 

### Return type

[**KbPicturesResponse**](KbPicturesResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgePolicy

> KbPolicyResponse KnowledgePolicy(ctx, id).Execute()

Which documents this base is read from, and the order of authority among them.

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
	id := "id_example" // string | The base id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgePolicy(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgePolicy``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgePolicy`: KbPolicyResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgePolicy`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgePolicyRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**KbPolicyResponse**](KbPolicyResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeRemoveDocument

> KbStatusResponse KnowledgeRemoveDocument(ctx, id, doc).Execute()

Remove a document, its passages and vectors (notes keep their text and lose the cite).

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
	id := "id_example" // string | The base id.
	doc := "doc_example" // string | The document id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeRemoveDocument(context.Background(), id, doc).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeRemoveDocument``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeRemoveDocument`: KbStatusResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeRemoveDocument`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 
**doc** | **string** | The document id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeRemoveDocumentRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------



### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeRename

> KbStatusResponse KnowledgeRename(ctx, id).KnowledgeRenameRequest(knowledgeRenameRequest).Execute()

Rename a base — the owner's act (this gateway's token).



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
	id := "id_example" // string | The base id.
	knowledgeRenameRequest := *openapiclient.NewKnowledgeRenameRequest("Name_example") // KnowledgeRenameRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeRename(context.Background(), id).KnowledgeRenameRequest(knowledgeRenameRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeRename``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeRename`: KbStatusResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeRename`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeRenameRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **knowledgeRenameRequest** | [**KnowledgeRenameRequest**](KnowledgeRenameRequest.md) |  | 

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeReport

> string KnowledgeReport(ctx, id).Execute()

The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.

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
	id := "id_example" // string | The base id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeReport(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeReport``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeReport`: string
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeReport`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeReportRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

**string**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/markdown, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeResearch

> KbResearchResponse KnowledgeResearch(ctx, id).KbResearchRequest(kbResearchRequest).Execute()

The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.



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
	id := "id_example" // string | The base id.
	kbResearchRequest := *openapiclient.NewKbResearchRequest("Question_example") // KbResearchRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeResearch(context.Background(), id).KbResearchRequest(kbResearchRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeResearch``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeResearch`: KbResearchResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeResearch`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeResearchRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbResearchRequest** | [**KbResearchRequest**](KbResearchRequest.md) |  | 

### Return type

[**KbResearchResponse**](KbResearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeReveal

> KbRevealResponse KnowledgeReveal(ctx, id).KbRevealRequest(kbRevealRequest).Execute()

Show a document, a kept folder or the base's own folder in the file manager of the computer the gateway runs on.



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
	id := "id_example" // string | The base id.
	kbRevealRequest := *openapiclient.NewKbRevealRequest() // KbRevealRequest |  (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeReveal(context.Background(), id).KbRevealRequest(kbRevealRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeReveal``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeReveal`: KbRevealResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeReveal`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeRevealRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbRevealRequest** | [**KbRevealRequest**](KbRevealRequest.md) |  | 

### Return type

[**KbRevealResponse**](KbRevealResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeScore

> KbScore KnowledgeScore(ctx, id).KbScoreRequest(kbScoreRequest).Execute()

Score an extraction against known answers, and name the stage that lost each one.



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
	id := "id_example" // string | The base id.
	kbScoreRequest := *openapiclient.NewKbScoreRequest([]openapiclient.KbScoreRequestKnownInner{*openapiclient.NewKbScoreRequestKnownInner("Id_example")}, []openapiclient.KbExtractResult{*openapiclient.NewKbExtractResult("Id_example", "Title_example", "State_example", []openapiclient.KbExtractValue{*openapiclient.NewKbExtractValue(interface{}(123), "Quote_example")}, []openapiclient.KbExtractValue{*openapiclient.NewKbExtractValue(interface{}(123), "Quote_example")}, []openapiclient.KbExtractCite{*openapiclient.NewKbExtractCite("Passage_example", "Doc_example", int32(123))}, *openapiclient.NewKbExtractResultTrace())}) // KbScoreRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeScore(context.Background(), id).KbScoreRequest(kbScoreRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeScore``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeScore`: KbScore
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeScore`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeScoreRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbScoreRequest** | [**KbScoreRequest**](KbScoreRequest.md) |  | 

### Return type

[**KbScore**](KbScore.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeSearch

> KbSearchResponse KnowledgeSearch(ctx, id).KbSearchRequest(kbSearchRequest).Execute()

The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.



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
	id := "id_example" // string | The base id.
	kbSearchRequest := *openapiclient.NewKbSearchRequest("Query_example") // KbSearchRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeSearch(context.Background(), id).KbSearchRequest(kbSearchRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeSearch``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeSearch`: KbSearchResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeSearch`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeSearchRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbSearchRequest** | [**KbSearchRequest**](KbSearchRequest.md) |  | 

### Return type

[**KbSearchResponse**](KbSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeSetAccess

> KbAccessResponse KnowledgeSetAccess(ctx, id).KbAccessRequest(kbAccessRequest).Execute()

Grant a base to every agent or to the ones named — the owner's act.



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
	id := "id_example" // string | The base id.
	kbAccessRequest := *openapiclient.NewKbAccessRequest(openapiclient.KbAccessRequest_agents{ArrayOfString: new([]string)}) // KbAccessRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeSetAccess(context.Background(), id).KbAccessRequest(kbAccessRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeSetAccess``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeSetAccess`: KbAccessResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeSetAccess`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeSetAccessRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbAccessRequest** | [**KbAccessRequest**](KbAccessRequest.md) |  | 

### Return type

[**KbAccessResponse**](KbAccessResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeSetCatalog

> KbCatalogResponse KnowledgeSetCatalog(ctx, id).KbCatalog(kbCatalog).Execute()

Keep a field catalog with the base; an empty object clears it.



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
	id := "id_example" // string | The base id.
	kbCatalog := *openapiclient.NewKbCatalog() // KbCatalog | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeSetCatalog(context.Background(), id).KbCatalog(kbCatalog).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeSetCatalog``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeSetCatalog`: KbCatalogResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeSetCatalog`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeSetCatalogRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbCatalog** | [**KbCatalog**](KbCatalog.md) |  | 

### Return type

[**KbCatalogResponse**](KbCatalogResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeSetInstructions

> KbInstructionsResponse KnowledgeSetInstructions(ctx, id).KbInstructionsRequest(kbInstructionsRequest).Execute()

Set a base's instructions — the administrator's act (this gateway's token).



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
	id := "id_example" // string | The base id.
	kbInstructionsRequest := *openapiclient.NewKbInstructionsRequest() // KbInstructionsRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeSetInstructions(context.Background(), id).KbInstructionsRequest(kbInstructionsRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeSetInstructions``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeSetInstructions`: KbInstructionsResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeSetInstructions`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeSetInstructionsRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbInstructionsRequest** | [**KbInstructionsRequest**](KbInstructionsRequest.md) |  | 

### Return type

[**KbInstructionsResponse**](KbInstructionsResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeSetPolicy

> KbPolicyResponse KnowledgeSetPolicy(ctx, id).KbPolicy(kbPolicy).Execute()

Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.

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
	id := "id_example" // string | The base id.
	kbPolicy := *openapiclient.NewKbPolicy() // KbPolicy | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeSetPolicy(context.Background(), id).KbPolicy(kbPolicy).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeSetPolicy``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeSetPolicy`: KbPolicyResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeSetPolicy`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeSetPolicyRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbPolicy** | [**KbPolicy**](KbPolicy.md) |  | 

### Return type

[**KbPolicyResponse**](KbPolicyResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeSetSight

> KbSightResponse KnowledgeSetSight(ctx, id).KbSight(kbSight).Execute()

Name the model that looks at a base's pages.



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
	id := "id_example" // string | The base id.
	kbSight := *openapiclient.NewKbSight("Model_example") // KbSight | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeSetSight(context.Background(), id).KbSight(kbSight).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeSetSight``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeSetSight`: KbSightResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeSetSight`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeSetSightRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **kbSight** | [**KbSight**](KbSight.md) |  | 

### Return type

[**KbSightResponse**](KbSightResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeSight

> KbSightResponse KnowledgeSight(ctx, id).Execute()

Which model looks at a base's pages, and how many still wait for it.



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
	id := "id_example" // string | The base id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeSight(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeSight``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeSight`: KbSightResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeSight`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeSightRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**KbSightResponse**](KbSightResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeStatus

> KbStatusResponse KnowledgeStatus(ctx, id).Execute()

What a base holds — its documents, passages, notes, vectors, entities and connections.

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
	id := "id_example" // string | The base id.

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeStatus(context.Background(), id).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeStatus``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeStatus`: KbStatusResponse
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeStatus`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeStatusRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeSync

> KnowledgeSync200Response KnowledgeSync(ctx, id).KnowledgeSyncRequest(knowledgeSyncRequest).Execute()

Keep a folder in a base — read only what is new or changed, drop what is gone.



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
	id := "id_example" // string | The base id — a client keys a folder's base by its path (events chat-folders.js folderKbId).
	knowledgeSyncRequest := *openapiclient.NewKnowledgeSyncRequest("Path_example") // KnowledgeSyncRequest | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeSync(context.Background(), id).KnowledgeSyncRequest(knowledgeSyncRequest).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeSync``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeSync`: KnowledgeSync200Response
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeSync`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id — a client keys a folder&#39;s base by its path (events chat-folders.js folderKbId). | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeSyncRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **knowledgeSyncRequest** | [**KnowledgeSyncRequest**](KnowledgeSyncRequest.md) |  | 

### Return type

[**KnowledgeSync200Response**](KnowledgeSync200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeVersions

> KbVersions KnowledgeVersions(ctx, id).AsOf(asOf).Execute()

The documents that are published again and again, each with its versions and which one holds.

### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
    "time"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	id := "id_example" // string | The base id.
	asOf := time.Now() // string | The day asked about; today without it. (optional)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeVersions(context.Background(), id).AsOf(asOf).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeVersions``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeVersions`: KbVersions
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeVersions`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeVersionsRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **asOf** | **string** | The day asked about; today without it. | 

### Return type

[**KbVersions**](KbVersions.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## KnowledgeWholeGraph

> KbWholeGraph KnowledgeWholeGraph(ctx, id).Limit(limit).Execute()

The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.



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
	id := "id_example" // string | The base id.
	limit := int32(56) // int32 | How many entities (by mention weight). (optional) (default to 60)

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.KnowledgeAPI.KnowledgeWholeGraph(context.Background(), id).Limit(limit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `KnowledgeAPI.KnowledgeWholeGraph``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `KnowledgeWholeGraph`: KbWholeGraph
	fmt.Fprintf(os.Stdout, "Response from `KnowledgeAPI.KnowledgeWholeGraph`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**id** | **string** | The base id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiKnowledgeWholeGraphRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **limit** | **int32** | How many entities (by mention weight). | [default to 60]

### Return type

[**KbWholeGraph**](KbWholeGraph.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

