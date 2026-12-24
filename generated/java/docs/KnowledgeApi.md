# KnowledgeApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**knowledgeAccess**](KnowledgeApi.md#knowledgeAccess) | **GET** /v1/kb/{id}/access | Who may use a base — every agent, or the ones named. |
| [**knowledgeAccessWithHttpInfo**](KnowledgeApi.md#knowledgeAccessWithHttpInfo) | **GET** /v1/kb/{id}/access | Who may use a base — every agent, or the ones named. |
| [**knowledgeAdd**](KnowledgeApi.md#knowledgeAdd) | **POST** /v1/kb/{id}/documents | Add a document — bytes, a path on this machine, a URL, or text — and index it. |
| [**knowledgeAddWithHttpInfo**](KnowledgeApi.md#knowledgeAddWithHttpInfo) | **POST** /v1/kb/{id}/documents | Add a document — bytes, a path on this machine, a URL, or text — and index it. |
| [**knowledgeCatalog**](KnowledgeApi.md#knowledgeCatalog) | **GET** /v1/kb/{id}/catalog | The facts this base is read for - its fields, the words documents use for each, what each is mistaken for. |
| [**knowledgeCatalogWithHttpInfo**](KnowledgeApi.md#knowledgeCatalogWithHttpInfo) | **GET** /v1/kb/{id}/catalog | The facts this base is read for - its fields, the words documents use for each, what each is mistaken for. |
| [**knowledgeChanges**](KnowledgeApi.md#knowledgeChanges) | **POST** /v1/kb/{id}/changes | What is new in a base since a day — the statements that changed — and which fields to ask again. |
| [**knowledgeChangesWithHttpInfo**](KnowledgeApi.md#knowledgeChangesWithHttpInfo) | **POST** /v1/kb/{id}/changes | What is new in a base since a day — the statements that changed — and which fields to ask again. |
| [**knowledgeCreate**](KnowledgeApi.md#knowledgeCreate) | **POST** /v1/kb | Create a knowledge base (or return the one with that id). |
| [**knowledgeCreateWithHttpInfo**](KnowledgeApi.md#knowledgeCreateWithHttpInfo) | **POST** /v1/kb | Create a knowledge base (or return the one with that id). |
| [**knowledgeDelete**](KnowledgeApi.md#knowledgeDelete) | **DELETE** /v1/kb/{id} | Delete a base and its folder. |
| [**knowledgeDeleteWithHttpInfo**](KnowledgeApi.md#knowledgeDeleteWithHttpInfo) | **DELETE** /v1/kb/{id} | Delete a base and its folder. |
| [**knowledgeDocuments**](KnowledgeApi.md#knowledgeDocuments) | **GET** /v1/kb/{id}/documents | The documents in a base. |
| [**knowledgeDocumentsWithHttpInfo**](KnowledgeApi.md#knowledgeDocumentsWithHttpInfo) | **GET** /v1/kb/{id}/documents | The documents in a base. |
| [**knowledgeEmbed**](KnowledgeApi.md#knowledgeEmbed) | **POST** /v1/kb/{id}/embed | Embed every passage that has no vector yet, and say where the embedder stands. |
| [**knowledgeEmbedWithHttpInfo**](KnowledgeApi.md#knowledgeEmbedWithHttpInfo) | **POST** /v1/kb/{id}/embed | Embed every passage that has no vector yet, and say where the embedder stands. |
| [**knowledgeExtract**](KnowledgeApi.md#knowledgeExtract) | **POST** /v1/kb/{id}/extract | A JSON Schema filled from a base — every value with the words that state it and where they are. |
| [**knowledgeExtractWithHttpInfo**](KnowledgeApi.md#knowledgeExtractWithHttpInfo) | **POST** /v1/kb/{id}/extract | A JSON Schema filled from a base — every value with the words that state it and where they are. |
| [**knowledgeGraph**](KnowledgeApi.md#knowledgeGraph) | **POST** /v1/kb/{id}/graph | Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward &#x60;query&#x60;), its neighbours up to &#x60;hops&#x60; away — or the path between two. |
| [**knowledgeGraphWithHttpInfo**](KnowledgeApi.md#knowledgeGraphWithHttpInfo) | **POST** /v1/kb/{id}/graph | Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward &#x60;query&#x60;), its neighbours up to &#x60;hops&#x60; away — or the path between two. |
| [**knowledgeInstructions**](KnowledgeApi.md#knowledgeInstructions) | **GET** /v1/kb/{id}/instructions | How a model should answer from a base — its administrator&#39;s instructions, or null. |
| [**knowledgeInstructionsWithHttpInfo**](KnowledgeApi.md#knowledgeInstructionsWithHttpInfo) | **GET** /v1/kb/{id}/instructions | How a model should answer from a base — its administrator&#39;s instructions, or null. |
| [**knowledgeItems**](KnowledgeApi.md#knowledgeItems) | **GET** /v1/kb/{id}/items | Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title. |
| [**knowledgeItemsWithHttpInfo**](KnowledgeApi.md#knowledgeItemsWithHttpInfo) | **GET** /v1/kb/{id}/items | Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title. |
| [**knowledgeList**](KnowledgeApi.md#knowledgeList) | **GET** /v1/kb | The knowledge bases on this machine. |
| [**knowledgeListWithHttpInfo**](KnowledgeApi.md#knowledgeListWithHttpInfo) | **GET** /v1/kb | The knowledge bases on this machine. |
| [**knowledgeMark**](KnowledgeApi.md#knowledgeMark) | **POST** /v1/kb/{id}/marks | Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded. |
| [**knowledgeMarkWithHttpInfo**](KnowledgeApi.md#knowledgeMarkWithHttpInfo) | **POST** /v1/kb/{id}/marks | Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded. |
| [**knowledgeNote**](KnowledgeApi.md#knowledgeNote) | **POST** /v1/kb/{id}/notes | File a note — a fact, a summary, a correction — cited to passages; proposed until accepted. |
| [**knowledgeNoteWithHttpInfo**](KnowledgeApi.md#knowledgeNoteWithHttpInfo) | **POST** /v1/kb/{id}/notes | File a note — a fact, a summary, a correction — cited to passages; proposed until accepted. |
| [**knowledgeNoteStatus**](KnowledgeApi.md#knowledgeNoteStatus) | **POST** /v1/kb/{id}/notes/{note} | Accept a proposed note, withdraw it to proposed, or remove it. |
| [**knowledgeNoteStatusWithHttpInfo**](KnowledgeApi.md#knowledgeNoteStatusWithHttpInfo) | **POST** /v1/kb/{id}/notes/{note} | Accept a proposed note, withdraw it to proposed, or remove it. |
| [**knowledgeNotes**](KnowledgeApi.md#knowledgeNotes) | **GET** /v1/kb/{id}/notes | The notes filed into a base. |
| [**knowledgeNotesWithHttpInfo**](KnowledgeApi.md#knowledgeNotesWithHttpInfo) | **GET** /v1/kb/{id}/notes | The notes filed into a base. |
| [**knowledgeOutline**](KnowledgeApi.md#knowledgeOutline) | **GET** /v1/kb/{id}/outline | The table of contents a document&#39;s headings imply — every section once, with where it starts. |
| [**knowledgeOutlineWithHttpInfo**](KnowledgeApi.md#knowledgeOutlineWithHttpInfo) | **GET** /v1/kb/{id}/outline | The table of contents a document&#39;s headings imply — every section once, with where it starts. |
| [**knowledgePage**](KnowledgeApi.md#knowledgePage) | **GET** /v1/kb/{id}/documents/{doc} | One page of a document, from the index. |
| [**knowledgePageWithHttpInfo**](KnowledgeApi.md#knowledgePageWithHttpInfo) | **GET** /v1/kb/{id}/documents/{doc} | One page of a document, from the index. |
| [**knowledgePages**](KnowledgeApi.md#knowledgePages) | **GET** /v1/kb/{id}/pages | One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label. |
| [**knowledgePagesWithHttpInfo**](KnowledgeApi.md#knowledgePagesWithHttpInfo) | **GET** /v1/kb/{id}/pages | One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label. |
| [**knowledgePassage**](KnowledgeApi.md#knowledgePassage) | **GET** /v1/kb/{id}/passages/{passage} | One passage by id, with its citation. |
| [**knowledgePassageWithHttpInfo**](KnowledgeApi.md#knowledgePassageWithHttpInfo) | **GET** /v1/kb/{id}/passages/{passage} | One passage by id, with its citation. |
| [**knowledgePictures**](KnowledgeApi.md#knowledgePictures) | **POST** /v1/kb/{id}/pictures | The pictures in a base&#39;s PDFs read by a model that sees, checked and added to what a search finds. |
| [**knowledgePicturesWithHttpInfo**](KnowledgeApi.md#knowledgePicturesWithHttpInfo) | **POST** /v1/kb/{id}/pictures | The pictures in a base&#39;s PDFs read by a model that sees, checked and added to what a search finds. |
| [**knowledgePolicy**](KnowledgeApi.md#knowledgePolicy) | **GET** /v1/kb/{id}/policy | Which documents this base is read from, and the order of authority among them. |
| [**knowledgePolicyWithHttpInfo**](KnowledgeApi.md#knowledgePolicyWithHttpInfo) | **GET** /v1/kb/{id}/policy | Which documents this base is read from, and the order of authority among them. |
| [**knowledgeRemoveDocument**](KnowledgeApi.md#knowledgeRemoveDocument) | **DELETE** /v1/kb/{id}/documents/{doc} | Remove a document, its passages and vectors (notes keep their text and lose the cite). |
| [**knowledgeRemoveDocumentWithHttpInfo**](KnowledgeApi.md#knowledgeRemoveDocumentWithHttpInfo) | **DELETE** /v1/kb/{id}/documents/{doc} | Remove a document, its passages and vectors (notes keep their text and lose the cite). |
| [**knowledgeRename**](KnowledgeApi.md#knowledgeRename) | **POST** /v1/kb/{id}/name | Rename a base — the owner&#39;s act (this gateway&#39;s token). |
| [**knowledgeRenameWithHttpInfo**](KnowledgeApi.md#knowledgeRenameWithHttpInfo) | **POST** /v1/kb/{id}/name | Rename a base — the owner&#39;s act (this gateway&#39;s token). |
| [**knowledgeReport**](KnowledgeApi.md#knowledgeReport) | **GET** /v1/kb/{id}/report | The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes. |
| [**knowledgeReportWithHttpInfo**](KnowledgeApi.md#knowledgeReportWithHttpInfo) | **GET** /v1/kb/{id}/report | The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes. |
| [**knowledgeResearch**](KnowledgeApi.md#knowledgeResearch) | **POST** /v1/kb/{id}/research | The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model. |
| [**knowledgeResearchWithHttpInfo**](KnowledgeApi.md#knowledgeResearchWithHttpInfo) | **POST** /v1/kb/{id}/research | The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model. |
| [**knowledgeReveal**](KnowledgeApi.md#knowledgeReveal) | **POST** /v1/kb/{id}/reveal | Show a document, a kept folder or the base&#39;s own folder in the file manager of the computer the gateway runs on. |
| [**knowledgeRevealWithHttpInfo**](KnowledgeApi.md#knowledgeRevealWithHttpInfo) | **POST** /v1/kb/{id}/reveal | Show a document, a kept folder or the base&#39;s own folder in the file manager of the computer the gateway runs on. |
| [**knowledgeScore**](KnowledgeApi.md#knowledgeScore) | **POST** /v1/kb/{id}/score | Score an extraction against known answers, and name the stage that lost each one. |
| [**knowledgeScoreWithHttpInfo**](KnowledgeApi.md#knowledgeScoreWithHttpInfo) | **POST** /v1/kb/{id}/score | Score an extraction against known answers, and name the stage that lost each one. |
| [**knowledgeSearch**](KnowledgeApi.md#knowledgeSearch) | **POST** /v1/kb/{id}/search | The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation. |
| [**knowledgeSearchWithHttpInfo**](KnowledgeApi.md#knowledgeSearchWithHttpInfo) | **POST** /v1/kb/{id}/search | The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation. |
| [**knowledgeSetAccess**](KnowledgeApi.md#knowledgeSetAccess) | **POST** /v1/kb/{id}/access | Grant a base to every agent or to the ones named — the owner&#39;s act. |
| [**knowledgeSetAccessWithHttpInfo**](KnowledgeApi.md#knowledgeSetAccessWithHttpInfo) | **POST** /v1/kb/{id}/access | Grant a base to every agent or to the ones named — the owner&#39;s act. |
| [**knowledgeSetCatalog**](KnowledgeApi.md#knowledgeSetCatalog) | **POST** /v1/kb/{id}/catalog | Keep a field catalog with the base; an empty object clears it. |
| [**knowledgeSetCatalogWithHttpInfo**](KnowledgeApi.md#knowledgeSetCatalogWithHttpInfo) | **POST** /v1/kb/{id}/catalog | Keep a field catalog with the base; an empty object clears it. |
| [**knowledgeSetInstructions**](KnowledgeApi.md#knowledgeSetInstructions) | **POST** /v1/kb/{id}/instructions | Set a base&#39;s instructions — the administrator&#39;s act (this gateway&#39;s token). |
| [**knowledgeSetInstructionsWithHttpInfo**](KnowledgeApi.md#knowledgeSetInstructionsWithHttpInfo) | **POST** /v1/kb/{id}/instructions | Set a base&#39;s instructions — the administrator&#39;s act (this gateway&#39;s token). |
| [**knowledgeSetPolicy**](KnowledgeApi.md#knowledgeSetPolicy) | **POST** /v1/kb/{id}/policy | Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it. |
| [**knowledgeSetPolicyWithHttpInfo**](KnowledgeApi.md#knowledgeSetPolicyWithHttpInfo) | **POST** /v1/kb/{id}/policy | Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it. |
| [**knowledgeSetSight**](KnowledgeApi.md#knowledgeSetSight) | **POST** /v1/kb/{id}/sight | Name the model that looks at a base&#39;s pages. |
| [**knowledgeSetSightWithHttpInfo**](KnowledgeApi.md#knowledgeSetSightWithHttpInfo) | **POST** /v1/kb/{id}/sight | Name the model that looks at a base&#39;s pages. |
| [**knowledgeSight**](KnowledgeApi.md#knowledgeSight) | **GET** /v1/kb/{id}/sight | Which model looks at a base&#39;s pages, and how many still wait for it. |
| [**knowledgeSightWithHttpInfo**](KnowledgeApi.md#knowledgeSightWithHttpInfo) | **GET** /v1/kb/{id}/sight | Which model looks at a base&#39;s pages, and how many still wait for it. |
| [**knowledgeStatus**](KnowledgeApi.md#knowledgeStatus) | **GET** /v1/kb/{id} | What a base holds — its documents, passages, notes, vectors, entities and connections. |
| [**knowledgeStatusWithHttpInfo**](KnowledgeApi.md#knowledgeStatusWithHttpInfo) | **GET** /v1/kb/{id} | What a base holds — its documents, passages, notes, vectors, entities and connections. |
| [**knowledgeSync**](KnowledgeApi.md#knowledgeSync) | **POST** /v1/kb/{id}/sync | Keep a folder in a base — read only what is new or changed, drop what is gone. |
| [**knowledgeSyncWithHttpInfo**](KnowledgeApi.md#knowledgeSyncWithHttpInfo) | **POST** /v1/kb/{id}/sync | Keep a folder in a base — read only what is new or changed, drop what is gone. |
| [**knowledgeVersions**](KnowledgeApi.md#knowledgeVersions) | **GET** /v1/kb/{id}/versions | The documents that are published again and again, each with its versions and which one holds. |
| [**knowledgeVersionsWithHttpInfo**](KnowledgeApi.md#knowledgeVersionsWithHttpInfo) | **GET** /v1/kb/{id}/versions | The documents that are published again and again, each with its versions and which one holds. |
| [**knowledgeWholeGraph**](KnowledgeApi.md#knowledgeWholeGraph) | **GET** /v1/kb/{id}/graph | The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities. |
| [**knowledgeWholeGraphWithHttpInfo**](KnowledgeApi.md#knowledgeWholeGraphWithHttpInfo) | **GET** /v1/kb/{id}/graph | The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities. |



## knowledgeAccess

> KbAccessResponse knowledgeAccess(id)

Who may use a base — every agent, or the ones named.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            KbAccessResponse result = apiInstance.knowledgeAccess(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeAccess");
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
| **id** | **String**| The base id. | |

### Return type

[**KbAccessResponse**](KbAccessResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The grant. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeAccessWithHttpInfo

> ApiResponse<KbAccessResponse> knowledgeAccessWithHttpInfo(id)

Who may use a base — every agent, or the ones named.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            ApiResponse<KbAccessResponse> response = apiInstance.knowledgeAccessWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeAccess");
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
| **id** | **String**| The base id. | |

### Return type

ApiResponse<[**KbAccessResponse**](KbAccessResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The grant. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeAdd

> KbAddResponse knowledgeAdd(id, kbAddRequest)

Add a document — bytes, a path on this machine, a URL, or text — and index it.

One of four sources: &#x60;name&#x60; + &#x60;data&#x60; (the file, base64, up to 64 MB — a PDF, DOCX, XLSX, PPTX, ODF, Markdown or text, parsed in the extract worker); &#x60;path&#x60; (a file or folder on this machine, walked with the same refusals the &#x60;files&#x60; tool applies — credential stores withheld and named, &#x60;node_modules&#x60; and hidden folders skipped, documents up to 64 MB; TOKEN-GATED: a path is a read on the machine, so it is 403 to a caller without the token or the extension origin); &#x60;url&#x60; (a public page through the &#x60;read&#x60; capability); &#x60;text&#x60;. A VIDEO OR AUDIO FILE, by &#x60;path&#x60; or by &#x60;url&#x60;, is added as what it says (gateway 0.184.0+): its captions when its site has them, else its sound through this gateway&#39;s speech-to-text. That can take minutes: past &#x60;waitMs&#x60; the answer is 202 with how far it is, the document joins the base when it is done, and the same request again asks after the same job. The same bytes added again REPLACE the document. Passages are chunked by the document&#39;s own headings with page citations, indexed by words and in the graph, and embedded when the embedder&#39;s model is on disk (&#x60;embedded&#x60; says how many); the report is rewritten. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbAddRequest kbAddRequest = new KbAddRequest(); // KbAddRequest | 
        try {
            KbAddResponse result = apiInstance.knowledgeAdd(id, kbAddRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeAdd");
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
| **id** | **String**| The base id. | |
| **kbAddRequest** | [**KbAddRequest**](KbAddRequest.md)|  | |

### Return type

[**KbAddResponse**](KbAddResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What was added and what was skipped, with why. |  -  |
| **202** | A recording is still being transcribed; it is added when that is done (gateway 0.184.0+). |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | A &#x60;path&#x60; from a caller without the token (&#x60;forbidden&#x60;), or a credential by content (&#x60;refused&#x60;). |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **413** | Over the 64 MB limit (&#x60;too_large&#x60;). |  -  |
| **415** | Not a document (&#x60;unsupported&#x60;). |  -  |
| **502** | The URL could not be read (&#x60;read_failed&#x60;). |  -  |

## knowledgeAddWithHttpInfo

> ApiResponse<KbAddResponse> knowledgeAddWithHttpInfo(id, kbAddRequest)

Add a document — bytes, a path on this machine, a URL, or text — and index it.

One of four sources: &#x60;name&#x60; + &#x60;data&#x60; (the file, base64, up to 64 MB — a PDF, DOCX, XLSX, PPTX, ODF, Markdown or text, parsed in the extract worker); &#x60;path&#x60; (a file or folder on this machine, walked with the same refusals the &#x60;files&#x60; tool applies — credential stores withheld and named, &#x60;node_modules&#x60; and hidden folders skipped, documents up to 64 MB; TOKEN-GATED: a path is a read on the machine, so it is 403 to a caller without the token or the extension origin); &#x60;url&#x60; (a public page through the &#x60;read&#x60; capability); &#x60;text&#x60;. A VIDEO OR AUDIO FILE, by &#x60;path&#x60; or by &#x60;url&#x60;, is added as what it says (gateway 0.184.0+): its captions when its site has them, else its sound through this gateway&#39;s speech-to-text. That can take minutes: past &#x60;waitMs&#x60; the answer is 202 with how far it is, the document joins the base when it is done, and the same request again asks after the same job. The same bytes added again REPLACE the document. Passages are chunked by the document&#39;s own headings with page citations, indexed by words and in the graph, and embedded when the embedder&#39;s model is on disk (&#x60;embedded&#x60; says how many); the report is rewritten. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbAddRequest kbAddRequest = new KbAddRequest(); // KbAddRequest | 
        try {
            ApiResponse<KbAddResponse> response = apiInstance.knowledgeAddWithHttpInfo(id, kbAddRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeAdd");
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
| **id** | **String**| The base id. | |
| **kbAddRequest** | [**KbAddRequest**](KbAddRequest.md)|  | |

### Return type

ApiResponse<[**KbAddResponse**](KbAddResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What was added and what was skipped, with why. |  -  |
| **202** | A recording is still being transcribed; it is added when that is done (gateway 0.184.0+). |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | A &#x60;path&#x60; from a caller without the token (&#x60;forbidden&#x60;), or a credential by content (&#x60;refused&#x60;). |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **413** | Over the 64 MB limit (&#x60;too_large&#x60;). |  -  |
| **415** | Not a document (&#x60;unsupported&#x60;). |  -  |
| **502** | The URL could not be read (&#x60;read_failed&#x60;). |  -  |


## knowledgeCatalog

> KbCatalogResponse knowledgeCatalog(id)

The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            KbCatalogResponse result = apiInstance.knowledgeCatalog(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeCatalog");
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
| **id** | **String**| The base id. | |

### Return type

[**KbCatalogResponse**](KbCatalogResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The catalog; null when none is kept. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeCatalogWithHttpInfo

> ApiResponse<KbCatalogResponse> knowledgeCatalogWithHttpInfo(id)

The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            ApiResponse<KbCatalogResponse> response = apiInstance.knowledgeCatalogWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeCatalog");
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
| **id** | **String**| The base id. | |

### Return type

ApiResponse<[**KbCatalogResponse**](KbCatalogResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The catalog; null when none is kept. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeChanges

> KbChanges knowledgeChanges(id, kbChangesRequest)

What is new in a base since a day — the statements that changed — and which fields to ask again.

Compared by code, no model: each document added &#x60;since&#x60; against the version before it (reworded statements with the numbers that moved, new ones, gone ones). With the schema as it is now and the last run (&#x60;before&#x60;), &#x60;plan&#x60; names the fields to ask again and why — a new field, one asked differently, one whose source no longer holds, one the new text speaks of — and those to keep; &#x60;schema&#x60; compares the two schemas. With &#x60;answers&#x60;, a new run, it also says what the two runs disagree on. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbChangesRequest kbChangesRequest = new KbChangesRequest(); // KbChangesRequest | 
        try {
            KbChanges result = apiInstance.knowledgeChanges(id, kbChangesRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeChanges");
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
| **id** | **String**| The base id. | |
| **kbChangesRequest** | [**KbChangesRequest**](KbChangesRequest.md)|  | |

### Return type

[**KbChanges**](KbChanges.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What changed. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeChangesWithHttpInfo

> ApiResponse<KbChanges> knowledgeChangesWithHttpInfo(id, kbChangesRequest)

What is new in a base since a day — the statements that changed — and which fields to ask again.

Compared by code, no model: each document added &#x60;since&#x60; against the version before it (reworded statements with the numbers that moved, new ones, gone ones). With the schema as it is now and the last run (&#x60;before&#x60;), &#x60;plan&#x60; names the fields to ask again and why — a new field, one asked differently, one whose source no longer holds, one the new text speaks of — and those to keep; &#x60;schema&#x60; compares the two schemas. With &#x60;answers&#x60;, a new run, it also says what the two runs disagree on. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbChangesRequest kbChangesRequest = new KbChangesRequest(); // KbChangesRequest | 
        try {
            ApiResponse<KbChanges> response = apiInstance.knowledgeChangesWithHttpInfo(id, kbChangesRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeChanges");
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
| **id** | **String**| The base id. | |
| **kbChangesRequest** | [**KbChangesRequest**](KbChangesRequest.md)|  | |

### Return type

ApiResponse<[**KbChanges**](KbChanges.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What changed. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeCreate

> KbStatusResponse knowledgeCreate(kbCreateRequest)

Create a knowledge base (or return the one with that id).

A base is a folder under &#x60;~/.chatpanel/kb/&lt;id&gt;/&#x60; (manifest, passages, notes, vectors, a Markdown report) — a projection over the documents added to it, rebuildable from them. &#x60;embed: off&#x60; keeps it on words and the graph only. 201 when created, 200 with &#x60;existed&#x60; when the id was already there. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        KbCreateRequest kbCreateRequest = new KbCreateRequest(); // KbCreateRequest | 
        try {
            KbStatusResponse result = apiInstance.knowledgeCreate(kbCreateRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeCreate");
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
| **kbCreateRequest** | [**KbCreateRequest**](KbCreateRequest.md)|  | |

### Return type

[**KbStatusResponse**](KbStatusResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Created. |  -  |
| **200** | A base with that id already existed; this is it. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |

## knowledgeCreateWithHttpInfo

> ApiResponse<KbStatusResponse> knowledgeCreateWithHttpInfo(kbCreateRequest)

Create a knowledge base (or return the one with that id).

A base is a folder under &#x60;~/.chatpanel/kb/&lt;id&gt;/&#x60; (manifest, passages, notes, vectors, a Markdown report) — a projection over the documents added to it, rebuildable from them. &#x60;embed: off&#x60; keeps it on words and the graph only. 201 when created, 200 with &#x60;existed&#x60; when the id was already there. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        KbCreateRequest kbCreateRequest = new KbCreateRequest(); // KbCreateRequest | 
        try {
            ApiResponse<KbStatusResponse> response = apiInstance.knowledgeCreateWithHttpInfo(kbCreateRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeCreate");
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
| **kbCreateRequest** | [**KbCreateRequest**](KbCreateRequest.md)|  | |

### Return type

ApiResponse<[**KbStatusResponse**](KbStatusResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Created. |  -  |
| **200** | A base with that id already existed; this is it. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |


## knowledgeDelete

> KbOkResponse knowledgeDelete(id)

Delete a base and its folder.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            KbOkResponse result = apiInstance.knowledgeDelete(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeDelete");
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
| **id** | **String**| The base id. | |

### Return type

[**KbOkResponse**](KbOkResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Deleted. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeDeleteWithHttpInfo

> ApiResponse<KbOkResponse> knowledgeDeleteWithHttpInfo(id)

Delete a base and its folder.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            ApiResponse<KbOkResponse> response = apiInstance.knowledgeDeleteWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeDelete");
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
| **id** | **String**| The base id. | |

### Return type

ApiResponse<[**KbOkResponse**](KbOkResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Deleted. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeDocuments

> KbDocuments knowledgeDocuments(id)

The documents in a base.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            KbDocuments result = apiInstance.knowledgeDocuments(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeDocuments");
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
| **id** | **String**| The base id. | |

### Return type

[**KbDocuments**](KbDocuments.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The documents. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeDocumentsWithHttpInfo

> ApiResponse<KbDocuments> knowledgeDocumentsWithHttpInfo(id)

The documents in a base.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            ApiResponse<KbDocuments> response = apiInstance.knowledgeDocumentsWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeDocuments");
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
| **id** | **String**| The base id. | |

### Return type

ApiResponse<[**KbDocuments**](KbDocuments.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The documents. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeEmbed

> KbEmbedResponse knowledgeEmbed(id, body)

Embed every passage that has no vector yet, and say where the embedder stands.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        Object body = null; // Object | 
        try {
            KbEmbedResponse result = apiInstance.knowledgeEmbed(id, body);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeEmbed");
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
| **id** | **String**| The base id. | |
| **body** | **Object**|  | [optional] |

### Return type

[**KbEmbedResponse**](KbEmbedResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | How many were embedded now, how many vectors the base holds, and the embedder&#39;s state (&#x60;ready&#x60;, &#x60;downloading&#x60; with &#x60;progress&#x60;, &#x60;off&#x60;). |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeEmbedWithHttpInfo

> ApiResponse<KbEmbedResponse> knowledgeEmbedWithHttpInfo(id, body)

Embed every passage that has no vector yet, and say where the embedder stands.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        Object body = null; // Object | 
        try {
            ApiResponse<KbEmbedResponse> response = apiInstance.knowledgeEmbedWithHttpInfo(id, body);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeEmbed");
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
| **id** | **String**| The base id. | |
| **body** | **Object**|  | [optional] |

### Return type

ApiResponse<[**KbEmbedResponse**](KbEmbedResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | How many were embedded now, how many vectors the base holds, and the embedder&#39;s state (&#x60;ready&#x60;, &#x60;downloading&#x60; with &#x60;progress&#x60;, &#x60;off&#x60;). |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeExtract

> KbExtractResponse knowledgeExtract(id, kbExtractRequest)

A JSON Schema filled from a base — every value with the words that state it and where they are.

Each field of the schema is searched, read by &#x60;model&#x60; (TOKEN-GATED: the reading runs on this gateway&#39;s own chat route) and checked in code: the quote is in the passage it cites, the value is in the quote, its type, choices and bounds hold, and the words are not struck or repealed. A second look then asks whether the quote is about the field at all. What fails comes back in &#x60;rejected&#x60; with the reason. Every field ends in one &#x60;state&#x60;; a field the documents do not answer is &#x60;not_stated&#x60;, never a guess, and two values for one case are a &#x60;conflict&#x60;, both returned. A quote that stands is evidence, not proof: check what matters. A number the documents state as a rule in words (\&quot;85% of the base\&quot;, \&quot;the average of its neighbours\&quot;) is never put among the values: it comes back in &#x60;rules&#x60;, cited the same way (gateway 0.261.0+). Asked for a case (a district, a plan, a model), the parts of the documents written for others only are set aside first and named in &#x60;reach&#x60;; a value that holds on a condition says it in &#x60;when&#x60; (0.262.0+). A field nothing answered is looked for again where the model points (&#x60;seek&#x60;); &#x60;more: true&#x60; says its passages ran out while they were still giving values. With no &#x60;model&#x60; the answer is the map — the passages where each field is answered, no model called. One call takes 60 fields and about four minutes; &#x60;next&#x60; names the rest, for &#x60;only&#x60;. With &#x60;stream: true&#x60; (gateway 0.210.0+) the answer is &#x60;text/event-stream&#x60;: a &#x60;step&#x60; frame as each stage of a field begins and ends, a &#x60;field&#x60; frame when one is done, then &#x60;done&#x60; with the report. An older gateway ignores &#x60;stream&#x60; and answers with JSON, so check its version first. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbExtractRequest kbExtractRequest = new KbExtractRequest(); // KbExtractRequest | 
        try {
            KbExtractResponse result = apiInstance.knowledgeExtract(id, kbExtractRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeExtract");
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
| **id** | **String**| The base id. | |
| **kbExtractRequest** | [**KbExtractRequest**](KbExtractRequest.md)|  | |

### Return type

[**KbExtractResponse**](KbExtractResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, text/event-stream

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The fields, in the schema&#39;s order, and the run in numbers. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | &#x60;model&#x60; from a caller without the token (&#x60;forbidden&#x60;). |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeExtractWithHttpInfo

> ApiResponse<KbExtractResponse> knowledgeExtractWithHttpInfo(id, kbExtractRequest)

A JSON Schema filled from a base — every value with the words that state it and where they are.

Each field of the schema is searched, read by &#x60;model&#x60; (TOKEN-GATED: the reading runs on this gateway&#39;s own chat route) and checked in code: the quote is in the passage it cites, the value is in the quote, its type, choices and bounds hold, and the words are not struck or repealed. A second look then asks whether the quote is about the field at all. What fails comes back in &#x60;rejected&#x60; with the reason. Every field ends in one &#x60;state&#x60;; a field the documents do not answer is &#x60;not_stated&#x60;, never a guess, and two values for one case are a &#x60;conflict&#x60;, both returned. A quote that stands is evidence, not proof: check what matters. A number the documents state as a rule in words (\&quot;85% of the base\&quot;, \&quot;the average of its neighbours\&quot;) is never put among the values: it comes back in &#x60;rules&#x60;, cited the same way (gateway 0.261.0+). Asked for a case (a district, a plan, a model), the parts of the documents written for others only are set aside first and named in &#x60;reach&#x60;; a value that holds on a condition says it in &#x60;when&#x60; (0.262.0+). A field nothing answered is looked for again where the model points (&#x60;seek&#x60;); &#x60;more: true&#x60; says its passages ran out while they were still giving values. With no &#x60;model&#x60; the answer is the map — the passages where each field is answered, no model called. One call takes 60 fields and about four minutes; &#x60;next&#x60; names the rest, for &#x60;only&#x60;. With &#x60;stream: true&#x60; (gateway 0.210.0+) the answer is &#x60;text/event-stream&#x60;: a &#x60;step&#x60; frame as each stage of a field begins and ends, a &#x60;field&#x60; frame when one is done, then &#x60;done&#x60; with the report. An older gateway ignores &#x60;stream&#x60; and answers with JSON, so check its version first. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbExtractRequest kbExtractRequest = new KbExtractRequest(); // KbExtractRequest | 
        try {
            ApiResponse<KbExtractResponse> response = apiInstance.knowledgeExtractWithHttpInfo(id, kbExtractRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeExtract");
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
| **id** | **String**| The base id. | |
| **kbExtractRequest** | [**KbExtractRequest**](KbExtractRequest.md)|  | |

### Return type

ApiResponse<[**KbExtractResponse**](KbExtractResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, text/event-stream

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The fields, in the schema&#39;s order, and the run in numbers. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | &#x60;model&#x60; from a caller without the token (&#x60;forbidden&#x60;). |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeGraph

> KbGraphResponse knowledgeGraph(id, kbGraphRequest)

Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward &#x60;query&#x60;), its neighbours up to &#x60;hops&#x60; away — or the path between two.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbGraphRequest kbGraphRequest = new KbGraphRequest(); // KbGraphRequest | 
        try {
            KbGraphResponse result = apiInstance.knowledgeGraph(id, kbGraphRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeGraph");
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
| **id** | **String**| The base id. | |
| **kbGraphRequest** | [**KbGraphRequest**](KbGraphRequest.md)|  | |

### Return type

[**KbGraphResponse**](KbGraphResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The node resolved (or &#x60;null&#x60;), its neighbours, the path when &#x60;to&#x60; was given. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeGraphWithHttpInfo

> ApiResponse<KbGraphResponse> knowledgeGraphWithHttpInfo(id, kbGraphRequest)

Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward &#x60;query&#x60;), its neighbours up to &#x60;hops&#x60; away — or the path between two.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbGraphRequest kbGraphRequest = new KbGraphRequest(); // KbGraphRequest | 
        try {
            ApiResponse<KbGraphResponse> response = apiInstance.knowledgeGraphWithHttpInfo(id, kbGraphRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeGraph");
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
| **id** | **String**| The base id. | |
| **kbGraphRequest** | [**KbGraphRequest**](KbGraphRequest.md)|  | |

### Return type

ApiResponse<[**KbGraphResponse**](KbGraphResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The node resolved (or &#x60;null&#x60;), its neighbours, the path when &#x60;to&#x60; was given. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeInstructions

> KbInstructionsResponse knowledgeInstructions(id)

How a model should answer from a base — its administrator&#39;s instructions, or null.

Anyone the base is granted to reads them; they also come with the base&#39;s status (&#x60;kb.instructions&#x60;) and every search answer (&#x60;instructions&#x60;), so a client that only attaches the base gets them. A person&#39;s own instructions for a base live in their settings (&#x60;ui.kbPrompts&#x60;) and are layered after these, unless &#x60;personal&#x60; is &#x60;off&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            KbInstructionsResponse result = apiInstance.knowledgeInstructions(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeInstructions");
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
| **id** | **String**| The base id. | |

### Return type

[**KbInstructionsResponse**](KbInstructionsResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The instructions in force. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeInstructionsWithHttpInfo

> ApiResponse<KbInstructionsResponse> knowledgeInstructionsWithHttpInfo(id)

How a model should answer from a base — its administrator&#39;s instructions, or null.

Anyone the base is granted to reads them; they also come with the base&#39;s status (&#x60;kb.instructions&#x60;) and every search answer (&#x60;instructions&#x60;), so a client that only attaches the base gets them. A person&#39;s own instructions for a base live in their settings (&#x60;ui.kbPrompts&#x60;) and are layered after these, unless &#x60;personal&#x60; is &#x60;off&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            ApiResponse<KbInstructionsResponse> response = apiInstance.knowledgeInstructionsWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeInstructions");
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
| **id** | **String**| The base id. | |

### Return type

ApiResponse<[**KbInstructionsResponse**](KbInstructionsResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The instructions in force. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeItems

> KbItems knowledgeItems(id, kind, q, offset, limit)

Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.

The person&#39;s meetings, notes and chats are listed only for a caller who may read &#x60;/v1/history&#x60;; anyone else gets the videos. Open one with &#x60;GET /v1/kb/{id}/documents/{doc}&#x60; and its id. Another base answers 404: its documents are in &#x60;GET /v1/kb/{id}&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The Library, `chap-library`.
        String kind = "videos"; // String | One kind; every kind when omitted.
        String q = "q_example"; // String | Words the title has.
        Integer offset = 0; // Integer | Where to start.
        Integer limit = 100; // Integer | How many.
        try {
            KbItems result = apiInstance.knowledgeItems(id, kind, q, offset, limit);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeItems");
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
| **id** | **String**| The Library, &#x60;chap-library&#x60;. | |
| **kind** | **String**| One kind; every kind when omitted. | [optional] [enum: videos, meetings, notes, chats] |
| **q** | **String**| Words the title has. | [optional] |
| **offset** | **Integer**| Where to start. | [optional] [default to 0] |
| **limit** | **Integer**| How many. | [optional] [default to 100] |

### Return type

[**KbItems**](KbItems.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | One page of the list, and how many there are. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeItemsWithHttpInfo

> ApiResponse<KbItems> knowledgeItemsWithHttpInfo(id, kind, q, offset, limit)

Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.

The person&#39;s meetings, notes and chats are listed only for a caller who may read &#x60;/v1/history&#x60;; anyone else gets the videos. Open one with &#x60;GET /v1/kb/{id}/documents/{doc}&#x60; and its id. Another base answers 404: its documents are in &#x60;GET /v1/kb/{id}&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The Library, `chap-library`.
        String kind = "videos"; // String | One kind; every kind when omitted.
        String q = "q_example"; // String | Words the title has.
        Integer offset = 0; // Integer | Where to start.
        Integer limit = 100; // Integer | How many.
        try {
            ApiResponse<KbItems> response = apiInstance.knowledgeItemsWithHttpInfo(id, kind, q, offset, limit);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeItems");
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
| **id** | **String**| The Library, &#x60;chap-library&#x60;. | |
| **kind** | **String**| One kind; every kind when omitted. | [optional] [enum: videos, meetings, notes, chats] |
| **q** | **String**| Words the title has. | [optional] |
| **offset** | **Integer**| Where to start. | [optional] [default to 0] |
| **limit** | **Integer**| How many. | [optional] [default to 100] |

### Return type

ApiResponse<[**KbItems**](KbItems.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | One page of the list, and how many there are. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeList

> KbList knowledgeList(view)

The knowledge bases on this machine.

Each base with its id, name, document count, vector count and model. Loads no passages. &#x60;view&#x3D;card&#x60; (gateway 0.147.0) answers &#x60;cards&#x60; instead — every base&#39;s library card in one answer (counts, type mix, the largest sections, health, a team base&#39;s revision and where its bucket is) — and, for the owner, &#x60;remote&#x60;: the bases of the other gateways configured as context providers, each group tagged with its gateway. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String view = "card"; // String | `card` — the library view (gateway 0.147.0).
        try {
            KbList result = apiInstance.knowledgeList(view);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeList");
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
| **view** | **String**| &#x60;card&#x60; — the library view (gateway 0.147.0). | [optional] [enum: card] |

### Return type

[**KbList**](KbList.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The bases. |  -  |

## knowledgeListWithHttpInfo

> ApiResponse<KbList> knowledgeListWithHttpInfo(view)

The knowledge bases on this machine.

Each base with its id, name, document count, vector count and model. Loads no passages. &#x60;view&#x3D;card&#x60; (gateway 0.147.0) answers &#x60;cards&#x60; instead — every base&#39;s library card in one answer (counts, type mix, the largest sections, health, a team base&#39;s revision and where its bucket is) — and, for the owner, &#x60;remote&#x60;: the bases of the other gateways configured as context providers, each group tagged with its gateway. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String view = "card"; // String | `card` — the library view (gateway 0.147.0).
        try {
            ApiResponse<KbList> response = apiInstance.knowledgeListWithHttpInfo(view);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeList");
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
| **view** | **String**| &#x60;card&#x60; — the library view (gateway 0.147.0). | [optional] [enum: card] |

### Return type

ApiResponse<[**KbList**](KbList.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The bases. |  -  |


## knowledgeMark

> KbMarksResponse knowledgeMark(id, kbMarksRequest)

Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.

Many at once; all are checked before any is written. A key given as &#x60;null&#x60; is cleared. A document&#39;s &#x60;standing&#x60; says what follows from it: an excluded document is never read, a proposed one holds on no day. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbMarksRequest kbMarksRequest = new KbMarksRequest(); // KbMarksRequest | 
        try {
            KbMarksResponse result = apiInstance.knowledgeMark(id, kbMarksRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeMark");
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
| **id** | **String**| The base id. | |
| **kbMarksRequest** | [**KbMarksRequest**](KbMarksRequest.md)|  | |

### Return type

[**KbMarksResponse**](KbMarksResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What changed, and what named no document. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeMarkWithHttpInfo

> ApiResponse<KbMarksResponse> knowledgeMarkWithHttpInfo(id, kbMarksRequest)

Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.

Many at once; all are checked before any is written. A key given as &#x60;null&#x60; is cleared. A document&#39;s &#x60;standing&#x60; says what follows from it: an excluded document is never read, a proposed one holds on no day. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbMarksRequest kbMarksRequest = new KbMarksRequest(); // KbMarksRequest | 
        try {
            ApiResponse<KbMarksResponse> response = apiInstance.knowledgeMarkWithHttpInfo(id, kbMarksRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeMark");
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
| **id** | **String**| The base id. | |
| **kbMarksRequest** | [**KbMarksRequest**](KbMarksRequest.md)|  | |

### Return type

ApiResponse<[**KbMarksResponse**](KbMarksResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What changed, and what named no document. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeNote

> KbNoteResponse knowledgeNote(id, kbNoteRequest)

File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.

How a base improves over time. A note is indexed and searched as its own lane and shown with its status; &#x60;status: accepted&#x60; is honoured only from a caller with the token (the person, or a client acting for them) — any other caller&#39;s note is filed as &#x60;proposed&#x60;. Unknown cites are dropped. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbNoteRequest kbNoteRequest = new KbNoteRequest(); // KbNoteRequest | 
        try {
            KbNoteResponse result = apiInstance.knowledgeNote(id, kbNoteRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeNote");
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
| **id** | **String**| The base id. | |
| **kbNoteRequest** | [**KbNoteRequest**](KbNoteRequest.md)|  | |

### Return type

[**KbNoteResponse**](KbNoteResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Filed. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeNoteWithHttpInfo

> ApiResponse<KbNoteResponse> knowledgeNoteWithHttpInfo(id, kbNoteRequest)

File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.

How a base improves over time. A note is indexed and searched as its own lane and shown with its status; &#x60;status: accepted&#x60; is honoured only from a caller with the token (the person, or a client acting for them) — any other caller&#39;s note is filed as &#x60;proposed&#x60;. Unknown cites are dropped. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbNoteRequest kbNoteRequest = new KbNoteRequest(); // KbNoteRequest | 
        try {
            ApiResponse<KbNoteResponse> response = apiInstance.knowledgeNoteWithHttpInfo(id, kbNoteRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeNote");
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
| **id** | **String**| The base id. | |
| **kbNoteRequest** | [**KbNoteRequest**](KbNoteRequest.md)|  | |

### Return type

ApiResponse<[**KbNoteResponse**](KbNoteResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Filed. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeNoteStatus

> KbNoteResponse knowledgeNoteStatus(id, note, kbNoteStatusRequest)

Accept a proposed note, withdraw it to proposed, or remove it.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        String note = "note_example"; // String | The note id.
        KbNoteStatusRequest kbNoteStatusRequest = new KbNoteStatusRequest(); // KbNoteStatusRequest | 
        try {
            KbNoteResponse result = apiInstance.knowledgeNoteStatus(id, note, kbNoteStatusRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeNoteStatus");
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
| **id** | **String**| The base id. | |
| **note** | **String**| The note id. | |
| **kbNoteStatusRequest** | [**KbNoteStatusRequest**](KbNoteStatusRequest.md)|  | |

### Return type

[**KbNoteResponse**](KbNoteResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The note after. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeNoteStatusWithHttpInfo

> ApiResponse<KbNoteResponse> knowledgeNoteStatusWithHttpInfo(id, note, kbNoteStatusRequest)

Accept a proposed note, withdraw it to proposed, or remove it.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        String note = "note_example"; // String | The note id.
        KbNoteStatusRequest kbNoteStatusRequest = new KbNoteStatusRequest(); // KbNoteStatusRequest | 
        try {
            ApiResponse<KbNoteResponse> response = apiInstance.knowledgeNoteStatusWithHttpInfo(id, note, kbNoteStatusRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeNoteStatus");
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
| **id** | **String**| The base id. | |
| **note** | **String**| The note id. | |
| **kbNoteStatusRequest** | [**KbNoteStatusRequest**](KbNoteStatusRequest.md)|  | |

### Return type

ApiResponse<[**KbNoteResponse**](KbNoteResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The note after. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeNotes

> KbNotes knowledgeNotes(id)

The notes filed into a base.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            KbNotes result = apiInstance.knowledgeNotes(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeNotes");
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
| **id** | **String**| The base id. | |

### Return type

[**KbNotes**](KbNotes.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The notes. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeNotesWithHttpInfo

> ApiResponse<KbNotes> knowledgeNotesWithHttpInfo(id)

The notes filed into a base.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            ApiResponse<KbNotes> response = apiInstance.knowledgeNotesWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeNotes");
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
| **id** | **String**| The base id. | |

### Return type

ApiResponse<[**KbNotes**](KbNotes.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The notes. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeOutline

> KbOutline knowledgeOutline(id, doc)

The table of contents a document&#39;s headings imply — every section once, with where it starts.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        String doc = "doc_example"; // String | One document; omit for all.
        try {
            KbOutline result = apiInstance.knowledgeOutline(id, doc);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeOutline");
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
| **id** | **String**| The base id. | |
| **doc** | **String**| One document; omit for all. | [optional] |

### Return type

[**KbOutline**](KbOutline.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The outline. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeOutlineWithHttpInfo

> ApiResponse<KbOutline> knowledgeOutlineWithHttpInfo(id, doc)

The table of contents a document&#39;s headings imply — every section once, with where it starts.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        String doc = "doc_example"; // String | One document; omit for all.
        try {
            ApiResponse<KbOutline> response = apiInstance.knowledgeOutlineWithHttpInfo(id, doc);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeOutline");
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
| **id** | **String**| The base id. | |
| **doc** | **String**| One document; omit for all. | [optional] |

### Return type

ApiResponse<[**KbOutline**](KbOutline.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The outline. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgePage

> KbPage knowledgePage(id, doc, page)

One page of a document, from the index.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        String doc = "doc_example"; // String | The document id.
        Integer page = 1; // Integer | The page to read.
        try {
            KbPage result = apiInstance.knowledgePage(id, doc, page);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgePage");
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
| **id** | **String**| The base id. | |
| **doc** | **String**| The document id. | |
| **page** | **Integer**| The page to read. | [optional] [default to 1] |

### Return type

[**KbPage**](KbPage.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The page. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgePageWithHttpInfo

> ApiResponse<KbPage> knowledgePageWithHttpInfo(id, doc, page)

One page of a document, from the index.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        String doc = "doc_example"; // String | The document id.
        Integer page = 1; // Integer | The page to read.
        try {
            ApiResponse<KbPage> response = apiInstance.knowledgePageWithHttpInfo(id, doc, page);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgePage");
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
| **id** | **String**| The base id. | |
| **doc** | **String**| The document id. | |
| **page** | **Integer**| The page to read. | [optional] [default to 1] |

### Return type

ApiResponse<[**KbPage**](KbPage.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The page. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgePages

> KbPageStrip knowledgePages(id, doc)

One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        String doc = "doc_example"; // String | The document; the first one when omitted.
        try {
            KbPageStrip result = apiInstance.knowledgePages(id, doc);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgePages");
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
| **id** | **String**| The base id. | |
| **doc** | **String**| The document; the first one when omitted. | [optional] |

### Return type

[**KbPageStrip**](KbPageStrip.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The page strip. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgePagesWithHttpInfo

> ApiResponse<KbPageStrip> knowledgePagesWithHttpInfo(id, doc)

One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        String doc = "doc_example"; // String | The document; the first one when omitted.
        try {
            ApiResponse<KbPageStrip> response = apiInstance.knowledgePagesWithHttpInfo(id, doc);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgePages");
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
| **id** | **String**| The base id. | |
| **doc** | **String**| The document; the first one when omitted. | [optional] |

### Return type

ApiResponse<[**KbPageStrip**](KbPageStrip.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The page strip. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgePassage

> KbPassage knowledgePassage(id, passage)

One passage by id, with its citation.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        String passage = "passage_example"; // String | A passage id (`<doc>#<n>`) or a note id (`note:<id>`).
        try {
            KbPassage result = apiInstance.knowledgePassage(id, passage);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgePassage");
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
| **id** | **String**| The base id. | |
| **passage** | **String**| A passage id (&#x60;&lt;doc&gt;#&lt;n&gt;&#x60;) or a note id (&#x60;note:&lt;id&gt;&#x60;). | |

### Return type

[**KbPassage**](KbPassage.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The passage. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgePassageWithHttpInfo

> ApiResponse<KbPassage> knowledgePassageWithHttpInfo(id, passage)

One passage by id, with its citation.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        String passage = "passage_example"; // String | A passage id (`<doc>#<n>`) or a note id (`note:<id>`).
        try {
            ApiResponse<KbPassage> response = apiInstance.knowledgePassageWithHttpInfo(id, passage);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgePassage");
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
| **id** | **String**| The base id. | |
| **passage** | **String**| A passage id (&#x60;&lt;doc&gt;#&lt;n&gt;&#x60;) or a note id (&#x60;note:&lt;id&gt;&#x60;). | |

### Return type

ApiResponse<[**KbPassage**](KbPassage.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The passage. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgePictures

> KbPicturesResponse knowledgePictures(id, kbPicturesRequest)

The pictures in a base&#39;s PDFs read by a model that sees, checked and added to what a search finds.

Scans, figures, drawings and maps hold what the text layer does not. Each page with one is shown to &#x60;model&#x60;: it copies out the writing, then says what a map or a drawing shows; a number that is in neither the copy nor the page&#39;s text is dropped. What is made is indexed as passages of form &#x60;picture&#x60;, and a page crossed out is marked repealed. TOKEN-GATED. A picture cannot be redacted, so a model that is not on this machine or this network is refused unless &#x60;cloud: true&#x60;. A call works for its share of time and says how many are &#x60;left&#x60;; ask again until that is 0. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbPicturesRequest kbPicturesRequest = new KbPicturesRequest(); // KbPicturesRequest | 
        try {
            KbPicturesResponse result = apiInstance.knowledgePictures(id, kbPicturesRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgePictures");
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
| **id** | **String**| The base id. | |
| **kbPicturesRequest** | [**KbPicturesRequest**](KbPicturesRequest.md)|  | |

### Return type

[**KbPicturesResponse**](KbPicturesResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What was read, and what is left. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgePicturesWithHttpInfo

> ApiResponse<KbPicturesResponse> knowledgePicturesWithHttpInfo(id, kbPicturesRequest)

The pictures in a base&#39;s PDFs read by a model that sees, checked and added to what a search finds.

Scans, figures, drawings and maps hold what the text layer does not. Each page with one is shown to &#x60;model&#x60;: it copies out the writing, then says what a map or a drawing shows; a number that is in neither the copy nor the page&#39;s text is dropped. What is made is indexed as passages of form &#x60;picture&#x60;, and a page crossed out is marked repealed. TOKEN-GATED. A picture cannot be redacted, so a model that is not on this machine or this network is refused unless &#x60;cloud: true&#x60;. A call works for its share of time and says how many are &#x60;left&#x60;; ask again until that is 0. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbPicturesRequest kbPicturesRequest = new KbPicturesRequest(); // KbPicturesRequest | 
        try {
            ApiResponse<KbPicturesResponse> response = apiInstance.knowledgePicturesWithHttpInfo(id, kbPicturesRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgePictures");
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
| **id** | **String**| The base id. | |
| **kbPicturesRequest** | [**KbPicturesRequest**](KbPicturesRequest.md)|  | |

### Return type

ApiResponse<[**KbPicturesResponse**](KbPicturesResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What was read, and what is left. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgePolicy

> KbPolicyResponse knowledgePolicy(id)

Which documents this base is read from, and the order of authority among them.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            KbPolicyResponse result = apiInstance.knowledgePolicy(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgePolicy");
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
| **id** | **String**| The base id. | |

### Return type

[**KbPolicyResponse**](KbPolicyResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The policy; null when none is set. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgePolicyWithHttpInfo

> ApiResponse<KbPolicyResponse> knowledgePolicyWithHttpInfo(id)

Which documents this base is read from, and the order of authority among them.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            ApiResponse<KbPolicyResponse> response = apiInstance.knowledgePolicyWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgePolicy");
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
| **id** | **String**| The base id. | |

### Return type

ApiResponse<[**KbPolicyResponse**](KbPolicyResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The policy; null when none is set. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeRemoveDocument

> KbStatusResponse knowledgeRemoveDocument(id, doc)

Remove a document, its passages and vectors (notes keep their text and lose the cite).

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        String doc = "doc_example"; // String | The document id.
        try {
            KbStatusResponse result = apiInstance.knowledgeRemoveDocument(id, doc);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeRemoveDocument");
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
| **id** | **String**| The base id. | |
| **doc** | **String**| The document id. | |

### Return type

[**KbStatusResponse**](KbStatusResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Removed; the base&#39;s status after. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeRemoveDocumentWithHttpInfo

> ApiResponse<KbStatusResponse> knowledgeRemoveDocumentWithHttpInfo(id, doc)

Remove a document, its passages and vectors (notes keep their text and lose the cite).

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        String doc = "doc_example"; // String | The document id.
        try {
            ApiResponse<KbStatusResponse> response = apiInstance.knowledgeRemoveDocumentWithHttpInfo(id, doc);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeRemoveDocument");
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
| **id** | **String**| The base id. | |
| **doc** | **String**| The document id. | |

### Return type

ApiResponse<[**KbStatusResponse**](KbStatusResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Removed; the base&#39;s status after. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeRename

> KbStatusResponse knowledgeRename(id, knowledgeRenameRequest)

Rename a base — the owner&#39;s act (this gateway&#39;s token).

The name is what a person calls the base (&#x60;@name&#x60; in a chat); a base made from an uploaded file starts with the file&#39;s name. Whitespace is collapsed; 1–120 characters. The id never changes, so binders, chats and agent grants keep pointing at the base. A team base answers 409 &#x60;read_only&#x60;: its name is its bucket&#39;s. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KnowledgeRenameRequest knowledgeRenameRequest = new KnowledgeRenameRequest(); // KnowledgeRenameRequest | 
        try {
            KbStatusResponse result = apiInstance.knowledgeRename(id, knowledgeRenameRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeRename");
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
| **id** | **String**| The base id. | |
| **knowledgeRenameRequest** | [**KnowledgeRenameRequest**](KnowledgeRenameRequest.md)|  | |

### Return type

[**KbStatusResponse**](KbStatusResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The base&#39;s status under its new name. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |

## knowledgeRenameWithHttpInfo

> ApiResponse<KbStatusResponse> knowledgeRenameWithHttpInfo(id, knowledgeRenameRequest)

Rename a base — the owner&#39;s act (this gateway&#39;s token).

The name is what a person calls the base (&#x60;@name&#x60; in a chat); a base made from an uploaded file starts with the file&#39;s name. Whitespace is collapsed; 1–120 characters. The id never changes, so binders, chats and agent grants keep pointing at the base. A team base answers 409 &#x60;read_only&#x60;: its name is its bucket&#39;s. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KnowledgeRenameRequest knowledgeRenameRequest = new KnowledgeRenameRequest(); // KnowledgeRenameRequest | 
        try {
            ApiResponse<KbStatusResponse> response = apiInstance.knowledgeRenameWithHttpInfo(id, knowledgeRenameRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeRename");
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
| **id** | **String**| The base id. | |
| **knowledgeRenameRequest** | [**KnowledgeRenameRequest**](KnowledgeRenameRequest.md)|  | |

### Return type

ApiResponse<[**KbStatusResponse**](KbStatusResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The base&#39;s status under its new name. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |


## knowledgeReport

> String knowledgeReport(id)

The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            String result = apiInstance.knowledgeReport(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeReport");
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
| **id** | **String**| The base id. | |

### Return type

**String**


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/markdown, application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The report. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeReportWithHttpInfo

> ApiResponse<String> knowledgeReportWithHttpInfo(id)

The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            ApiResponse<String> response = apiInstance.knowledgeReportWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeReport");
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
| **id** | **String**| The base id. | |

### Return type

ApiResponse<**String**>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/markdown, application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The report. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeResearch

> KbResearchResponse knowledgeResearch(id, kbResearchRequest)

The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.

The harness&#39;s loop (events kb-research.js), not a model&#39;s tool calls: a whole-document ask (\&quot;what is this about\&quot;) reads the outline and the opening of each section; a focused one searches, reads the best passages grouped by document in page order, and — with &#x60;model&#x60; (TOKEN-GATED: the check runs on this gateway&#39;s own chat route) — asks that model once whether what was read answers it, then searches once more for what it says is missing. When the hits split evenly across documents and the question names none, the answer is &#x60;ask&#x60; (which document?) instead of a guess; call again with &#x60;answer&#x60; to go on, or &#x60;ask: false&#x60; to never pause. &#x60;attachment&#x60; is the block a client attaches before the question (&#x60;kind: prefetch&#x60;), &#x60;null&#x60; when nothing matched beyond the plain statement. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbResearchRequest kbResearchRequest = new KbResearchRequest(); // KbResearchRequest | 
        try {
            KbResearchResponse result = apiInstance.knowledgeResearch(id, kbResearchRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeResearch");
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
| **id** | **String**| The base id. | |
| **kbResearchRequest** | [**KbResearchRequest**](KbResearchRequest.md)|  | |

### Return type

[**KbResearchResponse**](KbResearchResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The traversal, the block, or the question for the person. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | &#x60;model&#x60; from a caller without the token (&#x60;forbidden&#x60;). |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeResearchWithHttpInfo

> ApiResponse<KbResearchResponse> knowledgeResearchWithHttpInfo(id, kbResearchRequest)

The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.

The harness&#39;s loop (events kb-research.js), not a model&#39;s tool calls: a whole-document ask (\&quot;what is this about\&quot;) reads the outline and the opening of each section; a focused one searches, reads the best passages grouped by document in page order, and — with &#x60;model&#x60; (TOKEN-GATED: the check runs on this gateway&#39;s own chat route) — asks that model once whether what was read answers it, then searches once more for what it says is missing. When the hits split evenly across documents and the question names none, the answer is &#x60;ask&#x60; (which document?) instead of a guess; call again with &#x60;answer&#x60; to go on, or &#x60;ask: false&#x60; to never pause. &#x60;attachment&#x60; is the block a client attaches before the question (&#x60;kind: prefetch&#x60;), &#x60;null&#x60; when nothing matched beyond the plain statement. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbResearchRequest kbResearchRequest = new KbResearchRequest(); // KbResearchRequest | 
        try {
            ApiResponse<KbResearchResponse> response = apiInstance.knowledgeResearchWithHttpInfo(id, kbResearchRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeResearch");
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
| **id** | **String**| The base id. | |
| **kbResearchRequest** | [**KbResearchRequest**](KbResearchRequest.md)|  | |

### Return type

ApiResponse<[**KbResearchResponse**](KbResearchResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The traversal, the block, or the question for the person. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | &#x60;model&#x60; from a caller without the token (&#x60;forbidden&#x60;). |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeReveal

> KbRevealResponse knowledgeReveal(id, kbRevealRequest)

Show a document, a kept folder or the base&#39;s own folder in the file manager of the computer the gateway runs on.

Ids in, never a path: the gateway resolves the path from the base&#39;s own records and opens Finder / Explorer / the Linux file manager without a shell. A LOCAL action — the owner&#39;s client on this computer only (403 without the token, 501 &#x60;local_only&#x60; from a linked device or a remote gateway&#39;s members, 403 &#x60;confined&#x60; under &#x60;--confined&#x60;); a team base has nothing on disk (409 &#x60;not_on_disk&#x60;); a file moved since the last sync is 410 &#x60;gone&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbRevealRequest kbRevealRequest = new KbRevealRequest(); // KbRevealRequest | 
        try {
            KbRevealResponse result = apiInstance.knowledgeReveal(id, kbRevealRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeReveal");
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
| **id** | **String**| The base id. | |
| **kbRevealRequest** | [**KbRevealRequest**](KbRevealRequest.md)|  | [optional] |

### Return type

[**KbRevealResponse**](KbRevealResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Opened. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |
| **410** | An error, in the gateway&#39;s words. |  -  |
| **501** | An error, in the gateway&#39;s words. |  -  |

## knowledgeRevealWithHttpInfo

> ApiResponse<KbRevealResponse> knowledgeRevealWithHttpInfo(id, kbRevealRequest)

Show a document, a kept folder or the base&#39;s own folder in the file manager of the computer the gateway runs on.

Ids in, never a path: the gateway resolves the path from the base&#39;s own records and opens Finder / Explorer / the Linux file manager without a shell. A LOCAL action — the owner&#39;s client on this computer only (403 without the token, 501 &#x60;local_only&#x60; from a linked device or a remote gateway&#39;s members, 403 &#x60;confined&#x60; under &#x60;--confined&#x60;); a team base has nothing on disk (409 &#x60;not_on_disk&#x60;); a file moved since the last sync is 410 &#x60;gone&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbRevealRequest kbRevealRequest = new KbRevealRequest(); // KbRevealRequest | 
        try {
            ApiResponse<KbRevealResponse> response = apiInstance.knowledgeRevealWithHttpInfo(id, kbRevealRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeReveal");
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
| **id** | **String**| The base id. | |
| **kbRevealRequest** | [**KbRevealRequest**](KbRevealRequest.md)|  | [optional] |

### Return type

ApiResponse<[**KbRevealResponse**](KbRevealResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Opened. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |
| **410** | An error, in the gateway&#39;s words. |  -  |
| **501** | An error, in the gateway&#39;s words. |  -  |


## knowledgeScore

> KbScore knowledgeScore(id, kbScoreRequest)

Score an extraction against known answers, and name the stage that lost each one.

By code, no model. Each known field is &#x60;right&#x60;, &#x60;partial&#x60;, &#x60;wrong&#x60;, &#x60;missed&#x60;, &#x60;invented&#x60;, &#x60;error&#x60; or &#x60;not_run&#x60;; a value the documents state and the run did not give is followed to where it was &#x60;lost&#x60; (&#x60;search&#x60;, &#x60;read&#x60;, &#x60;propose&#x60;, &#x60;check&#x60;, &#x60;confirm&#x60;) — exactly, when the run was asked for its &#x60;steps&#x60;. With &#x60;before&#x60;, an earlier score, &#x60;change&#x60; says what was fixed and what was broken. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbScoreRequest kbScoreRequest = new KbScoreRequest(); // KbScoreRequest | 
        try {
            KbScore result = apiInstance.knowledgeScore(id, kbScoreRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeScore");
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
| **id** | **String**| The base id. | |
| **kbScoreRequest** | [**KbScoreRequest**](KbScoreRequest.md)|  | |

### Return type

[**KbScore**](KbScore.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The score. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeScoreWithHttpInfo

> ApiResponse<KbScore> knowledgeScoreWithHttpInfo(id, kbScoreRequest)

Score an extraction against known answers, and name the stage that lost each one.

By code, no model. Each known field is &#x60;right&#x60;, &#x60;partial&#x60;, &#x60;wrong&#x60;, &#x60;missed&#x60;, &#x60;invented&#x60;, &#x60;error&#x60; or &#x60;not_run&#x60;; a value the documents state and the run did not give is followed to where it was &#x60;lost&#x60; (&#x60;search&#x60;, &#x60;read&#x60;, &#x60;propose&#x60;, &#x60;check&#x60;, &#x60;confirm&#x60;) — exactly, when the run was asked for its &#x60;steps&#x60;. With &#x60;before&#x60;, an earlier score, &#x60;change&#x60; says what was fixed and what was broken. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbScoreRequest kbScoreRequest = new KbScoreRequest(); // KbScoreRequest | 
        try {
            ApiResponse<KbScore> response = apiInstance.knowledgeScoreWithHttpInfo(id, kbScoreRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeScore");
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
| **id** | **String**| The base id. | |
| **kbScoreRequest** | [**KbScoreRequest**](KbScoreRequest.md)|  | |

### Return type

ApiResponse<[**KbScore**](KbScore.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The score. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeSearch

> KbSearchResponse knowledgeSearch(id, kbSearchRequest)

The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.

The words in up to four query shapes (BM25), the meaning when the base has vectors (the query embedded by the same model), the graph&#39;s one-hop expansion of the best hits (a passage sharing a name or a section with a hit, and &#x60;via&#x60; says which), and the notes as their own lane — fused by Reciprocal Rank Fusion with the graph at half weight, then the gateway&#39;s reranker fused in (never substituted). Each result carries &#x60;lanes&#x60; (which found it), &#x60;scores&#x60; (each lane&#39;s own, comparable within one query) and &#x60;cite&#x60; as the model is told to write it (&#x60;[report.pdf p.12]&#x60;). &#x60;docs&#x60; scopes to documents; &#x60;queries&#x60; adds the caller&#39;s own phrasings.  The best passages cannot answer \&quot;how many\&quot; or \&quot;list all\&quot;: &#x60;count&#x60; reads EVERY passage for the words given and says how often each stands, on which pages and in which forms. &#x60;unread&#x60; names the pages that are pictures nobody has read (&#x60;knowledge.pictures&#x60; reads them), so what a search could not see is never taken for what is not there. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbSearchRequest kbSearchRequest = new KbSearchRequest(); // KbSearchRequest | 
        try {
            KbSearchResponse result = apiInstance.knowledgeSearch(id, kbSearchRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSearch");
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
| **id** | **String**| The base id. | |
| **kbSearchRequest** | [**KbSearchRequest**](KbSearchRequest.md)|  | |

### Return type

[**KbSearchResponse**](KbSearchResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The results, best first. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeSearchWithHttpInfo

> ApiResponse<KbSearchResponse> knowledgeSearchWithHttpInfo(id, kbSearchRequest)

The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.

The words in up to four query shapes (BM25), the meaning when the base has vectors (the query embedded by the same model), the graph&#39;s one-hop expansion of the best hits (a passage sharing a name or a section with a hit, and &#x60;via&#x60; says which), and the notes as their own lane — fused by Reciprocal Rank Fusion with the graph at half weight, then the gateway&#39;s reranker fused in (never substituted). Each result carries &#x60;lanes&#x60; (which found it), &#x60;scores&#x60; (each lane&#39;s own, comparable within one query) and &#x60;cite&#x60; as the model is told to write it (&#x60;[report.pdf p.12]&#x60;). &#x60;docs&#x60; scopes to documents; &#x60;queries&#x60; adds the caller&#39;s own phrasings.  The best passages cannot answer \&quot;how many\&quot; or \&quot;list all\&quot;: &#x60;count&#x60; reads EVERY passage for the words given and says how often each stands, on which pages and in which forms. &#x60;unread&#x60; names the pages that are pictures nobody has read (&#x60;knowledge.pictures&#x60; reads them), so what a search could not see is never taken for what is not there. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbSearchRequest kbSearchRequest = new KbSearchRequest(); // KbSearchRequest | 
        try {
            ApiResponse<KbSearchResponse> response = apiInstance.knowledgeSearchWithHttpInfo(id, kbSearchRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSearch");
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
| **id** | **String**| The base id. | |
| **kbSearchRequest** | [**KbSearchRequest**](KbSearchRequest.md)|  | |

### Return type

ApiResponse<[**KbSearchResponse**](KbSearchResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The results, best first. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeSetAccess

> KbAccessResponse knowledgeSetAccess(id, kbAccessRequest)

Grant a base to every agent or to the ones named — the owner&#39;s act.

Grants (docs/knowledge-base.md §3, \&quot;knowledge is granted like skills\&quot;): a caller with the token or the extension&#39;s origin is the owner and reaches every base; any other caller names itself (&#x60;X-ChatPanel-Agent: claude&#x60;, or &#x60;?agent&#x3D;&#x60;) — the gateway&#39;s own MCP server sends the connected client&#39;s name — and reaches the bases whose &#x60;access.agents&#x60; is &#x60;all&#x60; (the default) or names it. &#x60;GET /v1/kb&#x60; lists only those; a base not granted reads as 404 to that caller. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbAccessRequest kbAccessRequest = new KbAccessRequest(); // KbAccessRequest | 
        try {
            KbAccessResponse result = apiInstance.knowledgeSetAccess(id, kbAccessRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSetAccess");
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
| **id** | **String**| The base id. | |
| **kbAccessRequest** | [**KbAccessRequest**](KbAccessRequest.md)|  | |

### Return type

[**KbAccessResponse**](KbAccessResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The grant after. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeSetAccessWithHttpInfo

> ApiResponse<KbAccessResponse> knowledgeSetAccessWithHttpInfo(id, kbAccessRequest)

Grant a base to every agent or to the ones named — the owner&#39;s act.

Grants (docs/knowledge-base.md §3, \&quot;knowledge is granted like skills\&quot;): a caller with the token or the extension&#39;s origin is the owner and reaches every base; any other caller names itself (&#x60;X-ChatPanel-Agent: claude&#x60;, or &#x60;?agent&#x3D;&#x60;) — the gateway&#39;s own MCP server sends the connected client&#39;s name — and reaches the bases whose &#x60;access.agents&#x60; is &#x60;all&#x60; (the default) or names it. &#x60;GET /v1/kb&#x60; lists only those; a base not granted reads as 404 to that caller. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbAccessRequest kbAccessRequest = new KbAccessRequest(); // KbAccessRequest | 
        try {
            ApiResponse<KbAccessResponse> response = apiInstance.knowledgeSetAccessWithHttpInfo(id, kbAccessRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSetAccess");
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
| **id** | **String**| The base id. | |
| **kbAccessRequest** | [**KbAccessRequest**](KbAccessRequest.md)|  | |

### Return type

ApiResponse<[**KbAccessResponse**](KbAccessResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The grant after. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeSetCatalog

> KbCatalogResponse knowledgeSetCatalog(id, kbCatalog)

Keep a field catalog with the base; an empty object clears it.

Write once what the documents are read for. &#x60;knowledge.extract&#x60; then needs no field list: it picks from the catalog by &#x60;groups&#x60;, &#x60;roles&#x60;, &#x60;core&#x60; or &#x60;only&#x60;. A search whose question names a field is searched in the words documents use for it too. &#x60;guide&#x60; is how to read, in plain words - a skill&#39;s instructions - for the whole catalog, a group or one field. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbCatalog kbCatalog = new KbCatalog(); // KbCatalog | 
        try {
            KbCatalogResponse result = apiInstance.knowledgeSetCatalog(id, kbCatalog);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSetCatalog");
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
| **id** | **String**| The base id. | |
| **kbCatalog** | [**KbCatalog**](KbCatalog.md)|  | |

### Return type

[**KbCatalogResponse**](KbCatalogResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The catalog as it is kept. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeSetCatalogWithHttpInfo

> ApiResponse<KbCatalogResponse> knowledgeSetCatalogWithHttpInfo(id, kbCatalog)

Keep a field catalog with the base; an empty object clears it.

Write once what the documents are read for. &#x60;knowledge.extract&#x60; then needs no field list: it picks from the catalog by &#x60;groups&#x60;, &#x60;roles&#x60;, &#x60;core&#x60; or &#x60;only&#x60;. A search whose question names a field is searched in the words documents use for it too. &#x60;guide&#x60; is how to read, in plain words - a skill&#39;s instructions - for the whole catalog, a group or one field. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbCatalog kbCatalog = new KbCatalog(); // KbCatalog | 
        try {
            ApiResponse<KbCatalogResponse> response = apiInstance.knowledgeSetCatalogWithHttpInfo(id, kbCatalog);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSetCatalog");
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
| **id** | **String**| The base id. | |
| **kbCatalog** | [**KbCatalog**](KbCatalog.md)|  | |

### Return type

ApiResponse<[**KbCatalogResponse**](KbCatalogResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The catalog as it is kept. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeSetInstructions

> KbInstructionsResponse knowledgeSetInstructions(id, kbInstructionsRequest)

Set a base&#39;s instructions — the administrator&#39;s act (this gateway&#39;s token).

Either part may be sent alone: &#x60;text&#x60; (&#39;&#39; clears it, at most 4000 characters) and &#x60;personal&#x60; (&#x60;allow&#x60;, the default, or &#x60;off&#x60; — a person&#39;s own instructions are then not sent with this base). A member of a hosted gateway cannot change them. A team base copied from its bucket answers 409 &#x60;read_only&#x60;: its builder sets them. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbInstructionsRequest kbInstructionsRequest = new KbInstructionsRequest(); // KbInstructionsRequest | 
        try {
            KbInstructionsResponse result = apiInstance.knowledgeSetInstructions(id, kbInstructionsRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSetInstructions");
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
| **id** | **String**| The base id. | |
| **kbInstructionsRequest** | [**KbInstructionsRequest**](KbInstructionsRequest.md)|  | |

### Return type

[**KbInstructionsResponse**](KbInstructionsResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The instructions in force after the change (null when none). |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |

## knowledgeSetInstructionsWithHttpInfo

> ApiResponse<KbInstructionsResponse> knowledgeSetInstructionsWithHttpInfo(id, kbInstructionsRequest)

Set a base&#39;s instructions — the administrator&#39;s act (this gateway&#39;s token).

Either part may be sent alone: &#x60;text&#x60; (&#39;&#39; clears it, at most 4000 characters) and &#x60;personal&#x60; (&#x60;allow&#x60;, the default, or &#x60;off&#x60; — a person&#39;s own instructions are then not sent with this base). A member of a hosted gateway cannot change them. A team base copied from its bucket answers 409 &#x60;read_only&#x60;: its builder sets them. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbInstructionsRequest kbInstructionsRequest = new KbInstructionsRequest(); // KbInstructionsRequest | 
        try {
            ApiResponse<KbInstructionsResponse> response = apiInstance.knowledgeSetInstructionsWithHttpInfo(id, kbInstructionsRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSetInstructions");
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
| **id** | **String**| The base id. | |
| **kbInstructionsRequest** | [**KbInstructionsRequest**](KbInstructionsRequest.md)|  | |

### Return type

ApiResponse<[**KbInstructionsResponse**](KbInstructionsResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The instructions in force after the change (null when none). |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |


## knowledgeSetPolicy

> KbPolicyResponse knowledgeSetPolicy(id, kbPolicy)

Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbPolicy kbPolicy = new KbPolicy(); // KbPolicy | 
        try {
            KbPolicyResponse result = apiInstance.knowledgeSetPolicy(id, kbPolicy);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSetPolicy");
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
| **id** | **String**| The base id. | |
| **kbPolicy** | [**KbPolicy**](KbPolicy.md)|  | |

### Return type

[**KbPolicyResponse**](KbPolicyResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The policy as it is now. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeSetPolicyWithHttpInfo

> ApiResponse<KbPolicyResponse> knowledgeSetPolicyWithHttpInfo(id, kbPolicy)

Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbPolicy kbPolicy = new KbPolicy(); // KbPolicy | 
        try {
            ApiResponse<KbPolicyResponse> response = apiInstance.knowledgeSetPolicyWithHttpInfo(id, kbPolicy);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSetPolicy");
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
| **id** | **String**| The base id. | |
| **kbPolicy** | [**KbPolicy**](KbPolicy.md)|  | |

### Return type

ApiResponse<[**KbPolicyResponse**](KbPolicyResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The policy as it is now. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeSetSight

> KbSightResponse knowledgeSetSight(id, kbSight)

Name the model that looks at a base&#39;s pages.

&#x60;auto&#x60;, the default, is a model on this machine that sees, shown doubtful tables only. A model named by its id is shown the base&#39;s scanned pages too (&#x60;offPicture&#x60;), and writes them out whole; what the gateway&#39;s own OCR read is held against it. A page cannot be redacted: a model that runs outside this machine and network is refused (400 &#x60;leaves_machine&#x60;) unless &#x60;cloud&#x60; is true, and the word holds for this base alone. &#x60;off&#x60; shows them to nobody. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbSight kbSight = new KbSight(); // KbSight | 
        try {
            KbSightResponse result = apiInstance.knowledgeSetSight(id, kbSight);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSetSight");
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
| **id** | **String**| The base id. | |
| **kbSight** | [**KbSight**](KbSight.md)|  | |

### Return type

[**KbSightResponse**](KbSightResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Who looks at them after the change. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |

## knowledgeSetSightWithHttpInfo

> ApiResponse<KbSightResponse> knowledgeSetSightWithHttpInfo(id, kbSight)

Name the model that looks at a base&#39;s pages.

&#x60;auto&#x60;, the default, is a model on this machine that sees, shown doubtful tables only. A model named by its id is shown the base&#39;s scanned pages too (&#x60;offPicture&#x60;), and writes them out whole; what the gateway&#39;s own OCR read is held against it. A page cannot be redacted: a model that runs outside this machine and network is refused (400 &#x60;leaves_machine&#x60;) unless &#x60;cloud&#x60; is true, and the word holds for this base alone. &#x60;off&#x60; shows them to nobody. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        KbSight kbSight = new KbSight(); // KbSight | 
        try {
            ApiResponse<KbSightResponse> response = apiInstance.knowledgeSetSightWithHttpInfo(id, kbSight);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSetSight");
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
| **id** | **String**| The base id. | |
| **kbSight** | [**KbSight**](KbSight.md)|  | |

### Return type

ApiResponse<[**KbSightResponse**](KbSightResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Who looks at them after the change. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |


## knowledgeSight

> KbSightResponse knowledgeSight(id)

Which model looks at a base&#39;s pages, and how many still wait for it.

A PDF&#39;s pages with a table the reader is not sure of (&#x60;doubts&#x60; on a document) are shown to a model that sees, in the background, and read again with both readings. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            KbSightResponse result = apiInstance.knowledgeSight(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSight");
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
| **id** | **String**| The base id. | |

### Return type

[**KbSightResponse**](KbSightResponse.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Who looks at them now. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeSightWithHttpInfo

> ApiResponse<KbSightResponse> knowledgeSightWithHttpInfo(id)

Which model looks at a base&#39;s pages, and how many still wait for it.

A PDF&#39;s pages with a table the reader is not sure of (&#x60;doubts&#x60; on a document) are shown to a model that sees, in the background, and read again with both readings. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            ApiResponse<KbSightResponse> response = apiInstance.knowledgeSightWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSight");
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
| **id** | **String**| The base id. | |

### Return type

ApiResponse<[**KbSightResponse**](KbSightResponse.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Who looks at them now. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeStatus

> KbStatusResponse knowledgeStatus(id)

What a base holds — its documents, passages, notes, vectors, entities and connections.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            KbStatusResponse result = apiInstance.knowledgeStatus(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeStatus");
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
| **id** | **String**| The base id. | |

### Return type

[**KbStatusResponse**](KbStatusResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The base. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeStatusWithHttpInfo

> ApiResponse<KbStatusResponse> knowledgeStatusWithHttpInfo(id)

What a base holds — its documents, passages, notes, vectors, entities and connections.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        try {
            ApiResponse<KbStatusResponse> response = apiInstance.knowledgeStatusWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeStatus");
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
| **id** | **String**| The base id. | |

### Return type

ApiResponse<[**KbStatusResponse**](KbStatusResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The base. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeSync

> KnowledgeSync200Response knowledgeSync(id, knowledgeSyncRequest)

Keep a folder in a base — read only what is new or changed, drop what is gone.

A folder becomes a SOURCE of its base (events kb-folder-sync.js). The first sync makes the base when it does not exist (named after the folder) and reads every file once; each later sync lists the folder — sizes and times, nothing opened — and reads only new and changed files, a changed file REPLACING its document (its id is fixed by its path), a deleted one leaving the base. The walk refuses what a first add refuses: credential stores named as withheld, links out of the folder, the size and count limits. A path is a read on this machine, so this is the owner&#39;s only. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id — a client keys a folder's base by its path (events chat-folders.js folderKbId).
        KnowledgeSyncRequest knowledgeSyncRequest = new KnowledgeSyncRequest(); // KnowledgeSyncRequest | 
        try {
            KnowledgeSync200Response result = apiInstance.knowledgeSync(id, knowledgeSyncRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSync");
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
| **id** | **String**| The base id — a client keys a folder&#39;s base by its path (events chat-folders.js folderKbId). | |
| **knowledgeSyncRequest** | [**KnowledgeSyncRequest**](KnowledgeSyncRequest.md)|  | |

### Return type

[**KnowledgeSync200Response**](KnowledgeSync200Response.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What this sync read and dropped, and the base after it. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |

## knowledgeSyncWithHttpInfo

> ApiResponse<KnowledgeSync200Response> knowledgeSyncWithHttpInfo(id, knowledgeSyncRequest)

Keep a folder in a base — read only what is new or changed, drop what is gone.

A folder becomes a SOURCE of its base (events kb-folder-sync.js). The first sync makes the base when it does not exist (named after the folder) and reads every file once; each later sync lists the folder — sizes and times, nothing opened — and reads only new and changed files, a changed file REPLACING its document (its id is fixed by its path), a deleted one leaving the base. The walk refuses what a first add refuses: credential stores named as withheld, links out of the folder, the size and count limits. A path is a read on this machine, so this is the owner&#39;s only. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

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

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id — a client keys a folder's base by its path (events chat-folders.js folderKbId).
        KnowledgeSyncRequest knowledgeSyncRequest = new KnowledgeSyncRequest(); // KnowledgeSyncRequest | 
        try {
            ApiResponse<KnowledgeSync200Response> response = apiInstance.knowledgeSyncWithHttpInfo(id, knowledgeSyncRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeSync");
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
| **id** | **String**| The base id — a client keys a folder&#39;s base by its path (events chat-folders.js folderKbId). | |
| **knowledgeSyncRequest** | [**KnowledgeSyncRequest**](KnowledgeSyncRequest.md)|  | |

### Return type

ApiResponse<[**KnowledgeSync200Response**](KnowledgeSync200Response.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What this sync read and dropped, and the base after it. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |


## knowledgeVersions

> KbVersions knowledgeVersions(id, asOf)

The documents that are published again and again, each with its versions and which one holds.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        LocalDate asOf = LocalDate.now(); // LocalDate | The day asked about; today without it.
        try {
            KbVersions result = apiInstance.knowledgeVersions(id, asOf);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeVersions");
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
| **id** | **String**| The base id. | |
| **asOf** | **LocalDate**| The day asked about; today without it. | [optional] |

### Return type

[**KbVersions**](KbVersions.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Each work, its versions oldest first. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeVersionsWithHttpInfo

> ApiResponse<KbVersions> knowledgeVersionsWithHttpInfo(id, asOf)

The documents that are published again and again, each with its versions and which one holds.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        LocalDate asOf = LocalDate.now(); // LocalDate | The day asked about; today without it.
        try {
            ApiResponse<KbVersions> response = apiInstance.knowledgeVersionsWithHttpInfo(id, asOf);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeVersions");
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
| **id** | **String**| The base id. | |
| **asOf** | **LocalDate**| The day asked about; today without it. | [optional] |

### Return type

ApiResponse<[**KbVersions**](KbVersions.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Each work, its versions oldest first. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## knowledgeWholeGraph

> KbWholeGraph knowledgeWholeGraph(id, limit)

The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.

The Library (&#x60;chap-library&#x60;, gateway 0.184.0) answers with everything it holds: the names its videos and the person&#39;s meetings, notes and chats share, and each of those things as an &#x60;items&#x60; row &#x60;near&#x60; the names it says. The person&#39;s records are there only for a caller who may read &#x60;/v1/history&#x60;; anyone else gets the videos. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        Integer limit = 60; // Integer | How many entities (by mention weight).
        try {
            KbWholeGraph result = apiInstance.knowledgeWholeGraph(id, limit);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeWholeGraph");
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
| **id** | **String**| The base id. | |
| **limit** | **Integer**| How many entities (by mention weight). | [optional] [default to 60] |

### Return type

[**KbWholeGraph**](KbWholeGraph.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The capped graph. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## knowledgeWholeGraphWithHttpInfo

> ApiResponse<KbWholeGraph> knowledgeWholeGraphWithHttpInfo(id, limit)

The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.

The Library (&#x60;chap-library&#x60;, gateway 0.184.0) answers with everything it holds: the names its videos and the person&#39;s meetings, notes and chats share, and each of those things as an &#x60;items&#x60; row &#x60;near&#x60; the names it says. The person&#39;s records are there only for a caller who may read &#x60;/v1/history&#x60;; anyone else gets the videos. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.KnowledgeApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        KnowledgeApi apiInstance = new KnowledgeApi(defaultClient);
        String id = "id_example"; // String | The base id.
        Integer limit = 60; // Integer | How many entities (by mention weight).
        try {
            ApiResponse<KbWholeGraph> response = apiInstance.knowledgeWholeGraphWithHttpInfo(id, limit);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling KnowledgeApi#knowledgeWholeGraph");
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
| **id** | **String**| The base id. | |
| **limit** | **Integer**| How many entities (by mention weight). | [optional] [default to 60] |

### Return type

ApiResponse<[**KbWholeGraph**](KbWholeGraph.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The capped graph. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

