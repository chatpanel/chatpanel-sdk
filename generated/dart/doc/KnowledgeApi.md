# chatpanel.api.KnowledgeApi

## Load the API package
```dart
import 'package:chatpanel/api.dart';
```

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**knowledgeAccess**](KnowledgeApi.md#knowledgeaccess) | **GET** /v1/kb/{id}/access | Who may use a base — every agent, or the ones named.
[**knowledgeAdd**](KnowledgeApi.md#knowledgeadd) | **POST** /v1/kb/{id}/documents | Add a document — bytes, a path on this machine, a URL, or text — and index it.
[**knowledgeCatalog**](KnowledgeApi.md#knowledgecatalog) | **GET** /v1/kb/{id}/catalog | The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.
[**knowledgeChanges**](KnowledgeApi.md#knowledgechanges) | **POST** /v1/kb/{id}/changes | What is new in a base since a day — the statements that changed — and which fields to ask again.
[**knowledgeCreate**](KnowledgeApi.md#knowledgecreate) | **POST** /v1/kb | Create a knowledge base (or return the one with that id).
[**knowledgeDelete**](KnowledgeApi.md#knowledgedelete) | **DELETE** /v1/kb/{id} | Delete a base and its folder.
[**knowledgeDocuments**](KnowledgeApi.md#knowledgedocuments) | **GET** /v1/kb/{id}/documents | The documents in a base.
[**knowledgeEmbed**](KnowledgeApi.md#knowledgeembed) | **POST** /v1/kb/{id}/embed | Embed every passage that has no vector yet, and say where the embedder stands.
[**knowledgeExtract**](KnowledgeApi.md#knowledgeextract) | **POST** /v1/kb/{id}/extract | A JSON Schema filled from a base — every value with the words that state it and where they are.
[**knowledgeGraph**](KnowledgeApi.md#knowledgegraph) | **POST** /v1/kb/{id}/graph | Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward &#x60;query&#x60;), its neighbours up to &#x60;hops&#x60; away — or the path between two.
[**knowledgeInstructions**](KnowledgeApi.md#knowledgeinstructions) | **GET** /v1/kb/{id}/instructions | How a model should answer from a base — its administrator&#39;s instructions, or null.
[**knowledgeItems**](KnowledgeApi.md#knowledgeitems) | **GET** /v1/kb/{id}/items | Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.
[**knowledgeList**](KnowledgeApi.md#knowledgelist) | **GET** /v1/kb | The knowledge bases on this machine.
[**knowledgeMark**](KnowledgeApi.md#knowledgemark) | **POST** /v1/kb/{id}/marks | Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.
[**knowledgeNote**](KnowledgeApi.md#knowledgenote) | **POST** /v1/kb/{id}/notes | File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.
[**knowledgeNoteStatus**](KnowledgeApi.md#knowledgenotestatus) | **POST** /v1/kb/{id}/notes/{note} | Accept a proposed note, withdraw it to proposed, or remove it.
[**knowledgeNotes**](KnowledgeApi.md#knowledgenotes) | **GET** /v1/kb/{id}/notes | The notes filed into a base.
[**knowledgeOutline**](KnowledgeApi.md#knowledgeoutline) | **GET** /v1/kb/{id}/outline | The table of contents a document&#39;s headings imply — every section once, with where it starts.
[**knowledgePage**](KnowledgeApi.md#knowledgepage) | **GET** /v1/kb/{id}/documents/{doc} | One page of a document, from the index.
[**knowledgePages**](KnowledgeApi.md#knowledgepages) | **GET** /v1/kb/{id}/pages | One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.
[**knowledgePassage**](KnowledgeApi.md#knowledgepassage) | **GET** /v1/kb/{id}/passages/{passage} | One passage by id, with its citation.
[**knowledgePictures**](KnowledgeApi.md#knowledgepictures) | **POST** /v1/kb/{id}/pictures | The pictures in a base&#39;s PDFs read by a model that sees, checked and added to what a search finds.
[**knowledgePolicy**](KnowledgeApi.md#knowledgepolicy) | **GET** /v1/kb/{id}/policy | Which documents this base is read from, and the order of authority among them.
[**knowledgeRemoveDocument**](KnowledgeApi.md#knowledgeremovedocument) | **DELETE** /v1/kb/{id}/documents/{doc} | Remove a document, its passages and vectors (notes keep their text and lose the cite).
[**knowledgeRename**](KnowledgeApi.md#knowledgerename) | **POST** /v1/kb/{id}/name | Rename a base — the owner&#39;s act (this gateway&#39;s token).
[**knowledgeReport**](KnowledgeApi.md#knowledgereport) | **GET** /v1/kb/{id}/report | The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.
[**knowledgeResearch**](KnowledgeApi.md#knowledgeresearch) | **POST** /v1/kb/{id}/research | The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.
[**knowledgeReveal**](KnowledgeApi.md#knowledgereveal) | **POST** /v1/kb/{id}/reveal | Show a document, a kept folder or the base&#39;s own folder in the file manager of the computer the gateway runs on.
[**knowledgeScore**](KnowledgeApi.md#knowledgescore) | **POST** /v1/kb/{id}/score | Score an extraction against known answers, and name the stage that lost each one.
[**knowledgeSearch**](KnowledgeApi.md#knowledgesearch) | **POST** /v1/kb/{id}/search | The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.
[**knowledgeSetAccess**](KnowledgeApi.md#knowledgesetaccess) | **POST** /v1/kb/{id}/access | Grant a base to every agent or to the ones named — the owner&#39;s act.
[**knowledgeSetCatalog**](KnowledgeApi.md#knowledgesetcatalog) | **POST** /v1/kb/{id}/catalog | Keep a field catalog with the base; an empty object clears it.
[**knowledgeSetInstructions**](KnowledgeApi.md#knowledgesetinstructions) | **POST** /v1/kb/{id}/instructions | Set a base&#39;s instructions — the administrator&#39;s act (this gateway&#39;s token).
[**knowledgeSetPolicy**](KnowledgeApi.md#knowledgesetpolicy) | **POST** /v1/kb/{id}/policy | Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.
[**knowledgeSetSight**](KnowledgeApi.md#knowledgesetsight) | **POST** /v1/kb/{id}/sight | Name the model that looks at a base&#39;s pages.
[**knowledgeSight**](KnowledgeApi.md#knowledgesight) | **GET** /v1/kb/{id}/sight | Which model looks at a base&#39;s pages, and how many still wait for it.
[**knowledgeStatus**](KnowledgeApi.md#knowledgestatus) | **GET** /v1/kb/{id} | What a base holds — its documents, passages, notes, vectors, entities and connections.
[**knowledgeSync**](KnowledgeApi.md#knowledgesync) | **POST** /v1/kb/{id}/sync | Keep a folder in a base — read only what is new or changed, drop what is gone.
[**knowledgeVersions**](KnowledgeApi.md#knowledgeversions) | **GET** /v1/kb/{id}/versions | The documents that are published again and again, each with its versions and which one holds.
[**knowledgeWholeGraph**](KnowledgeApi.md#knowledgewholegraph) | **GET** /v1/kb/{id}/graph | The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.


# **knowledgeAccess**
> KbAccessResponse knowledgeAccess(id)

Who may use a base — every agent, or the ones named.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.

try {
    final response = api.knowledgeAccess(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeAccess: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 

### Return type

[**KbAccessResponse**](KbAccessResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeAdd**
> KbAddResponse knowledgeAdd(id, kbAddRequest)

Add a document — bytes, a path on this machine, a URL, or text — and index it.

One of four sources: `name` + `data` (the file, base64, up to 64 MB — a PDF, DOCX, XLSX, PPTX, ODF, Markdown or text, parsed in the extract worker); `path` (a file or folder on this machine, walked with the same refusals the `files` tool applies — credential stores withheld and named, `node_modules` and hidden folders skipped, documents up to 64 MB; TOKEN-GATED: a path is a read on the machine, so it is 403 to a caller without the token or the extension origin); `url` (a public page through the `read` capability); `text`. A VIDEO OR AUDIO FILE, by `path` or by `url`, is added as what it says (gateway 0.184.0+): its captions when its site has them, else its sound through this gateway's speech-to-text. That can take minutes: past `waitMs` the answer is 202 with how far it is, the document joins the base when it is done, and the same request again asks after the same job. The same bytes added again REPLACE the document. Passages are chunked by the document's own headings with page citations, indexed by words and in the graph, and embedded when the embedder's model is on disk (`embedded` says how many); the report is rewritten. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbAddRequest kbAddRequest = ; // KbAddRequest | 

try {
    final response = api.knowledgeAdd(id, kbAddRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbAddRequest** | [**KbAddRequest**](KbAddRequest.md)|  | 

### Return type

[**KbAddResponse**](KbAddResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeCatalog**
> KbCatalogResponse knowledgeCatalog(id)

The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.

try {
    final response = api.knowledgeCatalog(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeCatalog: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 

### Return type

[**KbCatalogResponse**](KbCatalogResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeChanges**
> KbChanges knowledgeChanges(id, kbChangesRequest)

What is new in a base since a day — the statements that changed — and which fields to ask again.

Compared by code, no model: each document added `since` against the version before it (reworded statements with the numbers that moved, new ones, gone ones). With the schema as it is now and the last run (`before`), `plan` names the fields to ask again and why — a new field, one asked differently, one whose source no longer holds, one the new text speaks of — and those to keep; `schema` compares the two schemas. With `answers`, a new run, it also says what the two runs disagree on. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbChangesRequest kbChangesRequest = ; // KbChangesRequest | 

try {
    final response = api.knowledgeChanges(id, kbChangesRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeChanges: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbChangesRequest** | [**KbChangesRequest**](KbChangesRequest.md)|  | 

### Return type

[**KbChanges**](KbChanges.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeCreate**
> KbStatusResponse knowledgeCreate(kbCreateRequest)

Create a knowledge base (or return the one with that id).

A base is a folder under `~/.chatpanel/kb/<id>/` (manifest, passages, notes, vectors, a Markdown report) — a projection over the documents added to it, rebuildable from them. `embed: off` keeps it on words and the graph only. 201 when created, 200 with `existed` when the id was already there. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final KbCreateRequest kbCreateRequest = ; // KbCreateRequest | 

try {
    final response = api.knowledgeCreate(kbCreateRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kbCreateRequest** | [**KbCreateRequest**](KbCreateRequest.md)|  | 

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeDelete**
> KbOkResponse knowledgeDelete(id)

Delete a base and its folder.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.

try {
    final response = api.knowledgeDelete(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 

### Return type

[**KbOkResponse**](KbOkResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeDocuments**
> KbDocuments knowledgeDocuments(id)

The documents in a base.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.

try {
    final response = api.knowledgeDocuments(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeDocuments: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 

### Return type

[**KbDocuments**](KbDocuments.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeEmbed**
> KbEmbedResponse knowledgeEmbed(id, body)

Embed every passage that has no vector yet, and say where the embedder stands.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final JsonObject body = Object; // JsonObject | 

try {
    final response = api.knowledgeEmbed(id, body);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeEmbed: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **body** | **JsonObject**|  | [optional] 

### Return type

[**KbEmbedResponse**](KbEmbedResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeExtract**
> KbExtractResponse knowledgeExtract(id, kbExtractRequest)

A JSON Schema filled from a base — every value with the words that state it and where they are.

Each field of the schema is searched, read by `model` (TOKEN-GATED: the reading runs on this gateway's own chat route) and checked in code: the quote is in the passage it cites, the value is in the quote, its type, choices and bounds hold, and the words are not struck or repealed. A second look then asks whether the quote is about the field at all. What fails comes back in `rejected` with the reason. Every field ends in one `state`; a field the documents do not answer is `not_stated`, never a guess, and two values for one case are a `conflict`, both returned. A quote that stands is evidence, not proof: check what matters. A number the documents state as a rule in words (\"85% of the base\", \"the average of its neighbours\") is never put among the values: it comes back in `rules`, cited the same way (gateway 0.261.0+). Asked for a case (a district, a plan, a model), the parts of the documents written for others only are set aside first and named in `reach`; a value that holds on a condition says it in `when` (0.262.0+). A field nothing answered is looked for again where the model points (`seek`); `more: true` says its passages ran out while they were still giving values. With no `model` the answer is the map — the passages where each field is answered, no model called. One call takes 60 fields and about four minutes; `next` names the rest, for `only`. With `stream: true` (gateway 0.210.0+) the answer is `text/event-stream`: a `step` frame as each stage of a field begins and ends, a `field` frame when one is done, then `done` with the report. An older gateway ignores `stream` and answers with JSON, so check its version first. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbExtractRequest kbExtractRequest = ; // KbExtractRequest | 

try {
    final response = api.knowledgeExtract(id, kbExtractRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeExtract: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbExtractRequest** | [**KbExtractRequest**](KbExtractRequest.md)|  | 

### Return type

[**KbExtractResponse**](KbExtractResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, text/event-stream

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeGraph**
> KbGraphResponse knowledgeGraph(id, kbGraphRequest)

Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward `query`), its neighbours up to `hops` away — or the path between two.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbGraphRequest kbGraphRequest = ; // KbGraphRequest | 

try {
    final response = api.knowledgeGraph(id, kbGraphRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeGraph: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbGraphRequest** | [**KbGraphRequest**](KbGraphRequest.md)|  | 

### Return type

[**KbGraphResponse**](KbGraphResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeInstructions**
> KbInstructionsResponse knowledgeInstructions(id)

How a model should answer from a base — its administrator's instructions, or null.

Anyone the base is granted to reads them; they also come with the base's status (`kb.instructions`) and every search answer (`instructions`), so a client that only attaches the base gets them. A person's own instructions for a base live in their settings (`ui.kbPrompts`) and are layered after these, unless `personal` is `off`. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.

try {
    final response = api.knowledgeInstructions(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeInstructions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 

### Return type

[**KbInstructionsResponse**](KbInstructionsResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeItems**
> KbItems knowledgeItems(id, kind, q, offset, limit)

Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.

The person's meetings, notes and chats are listed only for a caller who may read `/v1/history`; anyone else gets the videos. Open one with `GET /v1/kb/{id}/documents/{doc}` and its id. Another base answers 404: its documents are in `GET /v1/kb/{id}`. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The Library, `chap-library`.
final String kind = kind_example; // String | One kind; every kind when omitted.
final String q = q_example; // String | Words the title has.
final int offset = 56; // int | Where to start.
final int limit = 56; // int | How many.

try {
    final response = api.knowledgeItems(id, kind, q, offset, limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeItems: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The Library, `chap-library`. | 
 **kind** | **String**| One kind; every kind when omitted. | [optional] 
 **q** | **String**| Words the title has. | [optional] 
 **offset** | **int**| Where to start. | [optional] [default to 0]
 **limit** | **int**| How many. | [optional] [default to 100]

### Return type

[**KbItems**](KbItems.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeList**
> KbList knowledgeList(view)

The knowledge bases on this machine.

Each base with its id, name, document count, vector count and model. Loads no passages. `view=card` (gateway 0.147.0) answers `cards` instead — every base's library card in one answer (counts, type mix, the largest sections, health, a team base's revision and where its bucket is) — and, for the owner, `remote`: the bases of the other gateways configured as context providers, each group tagged with its gateway. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String view = view_example; // String | `card` — the library view (gateway 0.147.0).

try {
    final response = api.knowledgeList(view);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **view** | **String**| `card` — the library view (gateway 0.147.0). | [optional] 

### Return type

[**KbList**](KbList.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeMark**
> KbMarksResponse knowledgeMark(id, kbMarksRequest)

Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.

Many at once; all are checked before any is written. A key given as `null` is cleared. A document's `standing` says what follows from it: an excluded document is never read, a proposed one holds on no day. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbMarksRequest kbMarksRequest = ; // KbMarksRequest | 

try {
    final response = api.knowledgeMark(id, kbMarksRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeMark: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbMarksRequest** | [**KbMarksRequest**](KbMarksRequest.md)|  | 

### Return type

[**KbMarksResponse**](KbMarksResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeNote**
> KbNoteResponse knowledgeNote(id, kbNoteRequest)

File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.

How a base improves over time. A note is indexed and searched as its own lane and shown with its status; `status: accepted` is honoured only from a caller with the token (the person, or a client acting for them) — any other caller's note is filed as `proposed`. Unknown cites are dropped. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbNoteRequest kbNoteRequest = ; // KbNoteRequest | 

try {
    final response = api.knowledgeNote(id, kbNoteRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeNote: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbNoteRequest** | [**KbNoteRequest**](KbNoteRequest.md)|  | 

### Return type

[**KbNoteResponse**](KbNoteResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeNoteStatus**
> KbNoteResponse knowledgeNoteStatus(id, note, kbNoteStatusRequest)

Accept a proposed note, withdraw it to proposed, or remove it.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final String note = note_example; // String | The note id.
final KbNoteStatusRequest kbNoteStatusRequest = ; // KbNoteStatusRequest | 

try {
    final response = api.knowledgeNoteStatus(id, note, kbNoteStatusRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeNoteStatus: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **note** | **String**| The note id. | 
 **kbNoteStatusRequest** | [**KbNoteStatusRequest**](KbNoteStatusRequest.md)|  | 

### Return type

[**KbNoteResponse**](KbNoteResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeNotes**
> KbNotes knowledgeNotes(id)

The notes filed into a base.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.

try {
    final response = api.knowledgeNotes(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeNotes: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 

### Return type

[**KbNotes**](KbNotes.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeOutline**
> KbOutline knowledgeOutline(id, doc)

The table of contents a document's headings imply — every section once, with where it starts.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final String doc = doc_example; // String | One document; omit for all.

try {
    final response = api.knowledgeOutline(id, doc);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeOutline: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **doc** | **String**| One document; omit for all. | [optional] 

### Return type

[**KbOutline**](KbOutline.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgePage**
> KbPage knowledgePage(id, doc, page)

One page of a document, from the index.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final String doc = doc_example; // String | The document id.
final int page = 56; // int | The page to read.

try {
    final response = api.knowledgePage(id, doc, page);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgePage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **doc** | **String**| The document id. | 
 **page** | **int**| The page to read. | [optional] [default to 1]

### Return type

[**KbPage**](KbPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgePages**
> KbPageStrip knowledgePages(id, doc)

One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final String doc = doc_example; // String | The document; the first one when omitted.

try {
    final response = api.knowledgePages(id, doc);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgePages: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **doc** | **String**| The document; the first one when omitted. | [optional] 

### Return type

[**KbPageStrip**](KbPageStrip.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgePassage**
> KbPassage knowledgePassage(id, passage)

One passage by id, with its citation.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final String passage = passage_example; // String | A passage id (`<doc>#<n>`) or a note id (`note:<id>`).

try {
    final response = api.knowledgePassage(id, passage);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgePassage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **passage** | **String**| A passage id (`<doc>#<n>`) or a note id (`note:<id>`). | 

### Return type

[**KbPassage**](KbPassage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgePictures**
> KbPicturesResponse knowledgePictures(id, kbPicturesRequest)

The pictures in a base's PDFs read by a model that sees, checked and added to what a search finds.

Scans, figures, drawings and maps hold what the text layer does not. Each page with one is shown to `model`: it copies out the writing, then says what a map or a drawing shows; a number that is in neither the copy nor the page's text is dropped. What is made is indexed as passages of form `picture`, and a page crossed out is marked repealed. TOKEN-GATED. A picture cannot be redacted, so a model that is not on this machine or this network is refused unless `cloud: true`. A call works for its share of time and says how many are `left`; ask again until that is 0. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbPicturesRequest kbPicturesRequest = ; // KbPicturesRequest | 

try {
    final response = api.knowledgePictures(id, kbPicturesRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgePictures: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbPicturesRequest** | [**KbPicturesRequest**](KbPicturesRequest.md)|  | 

### Return type

[**KbPicturesResponse**](KbPicturesResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgePolicy**
> KbPolicyResponse knowledgePolicy(id)

Which documents this base is read from, and the order of authority among them.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.

try {
    final response = api.knowledgePolicy(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgePolicy: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 

### Return type

[**KbPolicyResponse**](KbPolicyResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeRemoveDocument**
> KbStatusResponse knowledgeRemoveDocument(id, doc)

Remove a document, its passages and vectors (notes keep their text and lose the cite).

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final String doc = doc_example; // String | The document id.

try {
    final response = api.knowledgeRemoveDocument(id, doc);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeRemoveDocument: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **doc** | **String**| The document id. | 

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeRename**
> KbStatusResponse knowledgeRename(id, knowledgeRenameRequest)

Rename a base — the owner's act (this gateway's token).

The name is what a person calls the base (`@name` in a chat); a base made from an uploaded file starts with the file's name. Whitespace is collapsed; 1–120 characters. The id never changes, so binders, chats and agent grants keep pointing at the base. A team base answers 409 `read_only`: its name is its bucket's. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KnowledgeRenameRequest knowledgeRenameRequest = ; // KnowledgeRenameRequest | 

try {
    final response = api.knowledgeRename(id, knowledgeRenameRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeRename: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **knowledgeRenameRequest** | [**KnowledgeRenameRequest**](KnowledgeRenameRequest.md)|  | 

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeReport**
> String knowledgeReport(id)

The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.

try {
    final response = api.knowledgeReport(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeReport: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 

### Return type

**String**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/markdown, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeResearch**
> KbResearchResponse knowledgeResearch(id, kbResearchRequest)

The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.

The harness's loop (events kb-research.js), not a model's tool calls: a whole-document ask (\"what is this about\") reads the outline and the opening of each section; a focused one searches, reads the best passages grouped by document in page order, and — with `model` (TOKEN-GATED: the check runs on this gateway's own chat route) — asks that model once whether what was read answers it, then searches once more for what it says is missing. When the hits split evenly across documents and the question names none, the answer is `ask` (which document?) instead of a guess; call again with `answer` to go on, or `ask: false` to never pause. `attachment` is the block a client attaches before the question (`kind: prefetch`), `null` when nothing matched beyond the plain statement. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbResearchRequest kbResearchRequest = ; // KbResearchRequest | 

try {
    final response = api.knowledgeResearch(id, kbResearchRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeResearch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbResearchRequest** | [**KbResearchRequest**](KbResearchRequest.md)|  | 

### Return type

[**KbResearchResponse**](KbResearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeReveal**
> KbRevealResponse knowledgeReveal(id, kbRevealRequest)

Show a document, a kept folder or the base's own folder in the file manager of the computer the gateway runs on.

Ids in, never a path: the gateway resolves the path from the base's own records and opens Finder / Explorer / the Linux file manager without a shell. A LOCAL action — the owner's client on this computer only (403 without the token, 501 `local_only` from a linked device or a remote gateway's members, 403 `confined` under `--confined`); a team base has nothing on disk (409 `not_on_disk`); a file moved since the last sync is 410 `gone`. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbRevealRequest kbRevealRequest = ; // KbRevealRequest | 

try {
    final response = api.knowledgeReveal(id, kbRevealRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeReveal: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbRevealRequest** | [**KbRevealRequest**](KbRevealRequest.md)|  | [optional] 

### Return type

[**KbRevealResponse**](KbRevealResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeScore**
> KbScore knowledgeScore(id, kbScoreRequest)

Score an extraction against known answers, and name the stage that lost each one.

By code, no model. Each known field is `right`, `partial`, `wrong`, `missed`, `invented`, `error` or `not_run`; a value the documents state and the run did not give is followed to where it was `lost` (`search`, `read`, `propose`, `check`, `confirm`) — exactly, when the run was asked for its `steps`. With `before`, an earlier score, `change` says what was fixed and what was broken. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbScoreRequest kbScoreRequest = ; // KbScoreRequest | 

try {
    final response = api.knowledgeScore(id, kbScoreRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeScore: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbScoreRequest** | [**KbScoreRequest**](KbScoreRequest.md)|  | 

### Return type

[**KbScore**](KbScore.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSearch**
> KbSearchResponse knowledgeSearch(id, kbSearchRequest)

The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.

The words in up to four query shapes (BM25), the meaning when the base has vectors (the query embedded by the same model), the graph's one-hop expansion of the best hits (a passage sharing a name or a section with a hit, and `via` says which), and the notes as their own lane — fused by Reciprocal Rank Fusion with the graph at half weight, then the gateway's reranker fused in (never substituted). Each result carries `lanes` (which found it), `scores` (each lane's own, comparable within one query) and `cite` as the model is told to write it (`[report.pdf p.12]`). `docs` scopes to documents; `queries` adds the caller's own phrasings.  The best passages cannot answer \"how many\" or \"list all\": `count` reads EVERY passage for the words given and says how often each stands, on which pages and in which forms. `unread` names the pages that are pictures nobody has read (`knowledge.pictures` reads them), so what a search could not see is never taken for what is not there. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbSearchRequest kbSearchRequest = ; // KbSearchRequest | 

try {
    final response = api.knowledgeSearch(id, kbSearchRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeSearch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbSearchRequest** | [**KbSearchRequest**](KbSearchRequest.md)|  | 

### Return type

[**KbSearchResponse**](KbSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSetAccess**
> KbAccessResponse knowledgeSetAccess(id, kbAccessRequest)

Grant a base to every agent or to the ones named — the owner's act.

Grants (docs/knowledge-base.md §3, \"knowledge is granted like skills\"): a caller with the token or the extension's origin is the owner and reaches every base; any other caller names itself (`X-ChatPanel-Agent: claude`, or `?agent=`) — the gateway's own MCP server sends the connected client's name — and reaches the bases whose `access.agents` is `all` (the default) or names it. `GET /v1/kb` lists only those; a base not granted reads as 404 to that caller. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbAccessRequest kbAccessRequest = ; // KbAccessRequest | 

try {
    final response = api.knowledgeSetAccess(id, kbAccessRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeSetAccess: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbAccessRequest** | [**KbAccessRequest**](KbAccessRequest.md)|  | 

### Return type

[**KbAccessResponse**](KbAccessResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSetCatalog**
> KbCatalogResponse knowledgeSetCatalog(id, kbCatalog)

Keep a field catalog with the base; an empty object clears it.

Write once what the documents are read for. `knowledge.extract` then needs no field list: it picks from the catalog by `groups`, `roles`, `core` or `only`. A search whose question names a field is searched in the words documents use for it too. `guide` is how to read, in plain words - a skill's instructions - for the whole catalog, a group or one field. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbCatalog kbCatalog = ; // KbCatalog | 

try {
    final response = api.knowledgeSetCatalog(id, kbCatalog);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeSetCatalog: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbCatalog** | [**KbCatalog**](KbCatalog.md)|  | 

### Return type

[**KbCatalogResponse**](KbCatalogResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSetInstructions**
> KbInstructionsResponse knowledgeSetInstructions(id, kbInstructionsRequest)

Set a base's instructions — the administrator's act (this gateway's token).

Either part may be sent alone: `text` ('' clears it, at most 4000 characters) and `personal` (`allow`, the default, or `off` — a person's own instructions are then not sent with this base). A member of a hosted gateway cannot change them. A team base copied from its bucket answers 409 `read_only`: its builder sets them. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbInstructionsRequest kbInstructionsRequest = ; // KbInstructionsRequest | 

try {
    final response = api.knowledgeSetInstructions(id, kbInstructionsRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeSetInstructions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbInstructionsRequest** | [**KbInstructionsRequest**](KbInstructionsRequest.md)|  | 

### Return type

[**KbInstructionsResponse**](KbInstructionsResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSetPolicy**
> KbPolicyResponse knowledgeSetPolicy(id, kbPolicy)

Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbPolicy kbPolicy = ; // KbPolicy | 

try {
    final response = api.knowledgeSetPolicy(id, kbPolicy);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeSetPolicy: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbPolicy** | [**KbPolicy**](KbPolicy.md)|  | 

### Return type

[**KbPolicyResponse**](KbPolicyResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSetSight**
> KbSightResponse knowledgeSetSight(id, kbSight)

Name the model that looks at a base's pages.

`auto`, the default, is a model on this machine that sees, shown doubtful tables only. A model named by its id is shown the base's scanned pages too (`offPicture`), and writes them out whole; what the gateway's own OCR read is held against it. A page cannot be redacted: a model that runs outside this machine and network is refused (400 `leaves_machine`) unless `cloud` is true, and the word holds for this base alone. `off` shows them to nobody. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final KbSight kbSight = ; // KbSight | 

try {
    final response = api.knowledgeSetSight(id, kbSight);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeSetSight: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **kbSight** | [**KbSight**](KbSight.md)|  | 

### Return type

[**KbSightResponse**](KbSightResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSight**
> KbSightResponse knowledgeSight(id)

Which model looks at a base's pages, and how many still wait for it.

A PDF's pages with a table the reader is not sure of (`doubts` on a document) are shown to a model that sees, in the background, and read again with both readings. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.

try {
    final response = api.knowledgeSight(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeSight: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 

### Return type

[**KbSightResponse**](KbSightResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeStatus**
> KbStatusResponse knowledgeStatus(id)

What a base holds — its documents, passages, notes, vectors, entities and connections.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.

try {
    final response = api.knowledgeStatus(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeStatus: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSync**
> KnowledgeSync200Response knowledgeSync(id, knowledgeSyncRequest)

Keep a folder in a base — read only what is new or changed, drop what is gone.

A folder becomes a SOURCE of its base (events kb-folder-sync.js). The first sync makes the base when it does not exist (named after the folder) and reads every file once; each later sync lists the folder — sizes and times, nothing opened — and reads only new and changed files, a changed file REPLACING its document (its id is fixed by its path), a deleted one leaving the base. The walk refuses what a first add refuses: credential stores named as withheld, links out of the folder, the size and count limits. A path is a read on this machine, so this is the owner's only. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id — a client keys a folder's base by its path (events chat-folders.js folderKbId).
final KnowledgeSyncRequest knowledgeSyncRequest = ; // KnowledgeSyncRequest | 

try {
    final response = api.knowledgeSync(id, knowledgeSyncRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeSync: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id — a client keys a folder's base by its path (events chat-folders.js folderKbId). | 
 **knowledgeSyncRequest** | [**KnowledgeSyncRequest**](KnowledgeSyncRequest.md)|  | 

### Return type

[**KnowledgeSync200Response**](KnowledgeSync200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeVersions**
> KbVersions knowledgeVersions(id, asOf)

The documents that are published again and again, each with its versions and which one holds.

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final Date asOf = 2013-10-20; // Date | The day asked about; today without it.

try {
    final response = api.knowledgeVersions(id, asOf);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeVersions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **asOf** | **Date**| The day asked about; today without it. | [optional] 

### Return type

[**KbVersions**](KbVersions.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeWholeGraph**
> KbWholeGraph knowledgeWholeGraph(id, limit)

The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.

The Library (`chap-library`, gateway 0.184.0) answers with everything it holds: the names its videos and the person's meetings, notes and chats share, and each of those things as an `items` row `near` the names it says. The person's records are there only for a caller who may read `/v1/history`; anyone else gets the videos. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getKnowledgeApi();
final String id = id_example; // String | The base id.
final int limit = 56; // int | How many entities (by mention weight).

try {
    final response = api.knowledgeWholeGraph(id, limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling KnowledgeApi->knowledgeWholeGraph: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The base id. | 
 **limit** | **int**| How many entities (by mention weight). | [optional] [default to 60]

### Return type

[**KbWholeGraph**](KbWholeGraph.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

