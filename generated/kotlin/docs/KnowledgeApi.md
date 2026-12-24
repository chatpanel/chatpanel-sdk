# KnowledgeApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**knowledgeAccess**](KnowledgeApi.md#knowledgeAccess) | **GET** /v1/kb/{id}/access | Who may use a base — every agent, or the ones named. |
| [**knowledgeAdd**](KnowledgeApi.md#knowledgeAdd) | **POST** /v1/kb/{id}/documents | Add a document — bytes, a path on this machine, a URL, or text — and index it. |
| [**knowledgeCatalog**](KnowledgeApi.md#knowledgeCatalog) | **GET** /v1/kb/{id}/catalog | The facts this base is read for - its fields, the words documents use for each, what each is mistaken for. |
| [**knowledgeChanges**](KnowledgeApi.md#knowledgeChanges) | **POST** /v1/kb/{id}/changes | What is new in a base since a day — the statements that changed — and which fields to ask again. |
| [**knowledgeCreate**](KnowledgeApi.md#knowledgeCreate) | **POST** /v1/kb | Create a knowledge base (or return the one with that id). |
| [**knowledgeDelete**](KnowledgeApi.md#knowledgeDelete) | **DELETE** /v1/kb/{id} | Delete a base and its folder. |
| [**knowledgeDocuments**](KnowledgeApi.md#knowledgeDocuments) | **GET** /v1/kb/{id}/documents | The documents in a base. |
| [**knowledgeEmbed**](KnowledgeApi.md#knowledgeEmbed) | **POST** /v1/kb/{id}/embed | Embed every passage that has no vector yet, and say where the embedder stands. |
| [**knowledgeExtract**](KnowledgeApi.md#knowledgeExtract) | **POST** /v1/kb/{id}/extract | A JSON Schema filled from a base — every value with the words that state it and where they are. |
| [**knowledgeGraph**](KnowledgeApi.md#knowledgeGraph) | **POST** /v1/kb/{id}/graph | Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward &#x60;query&#x60;), its neighbours up to &#x60;hops&#x60; away — or the path between two. |
| [**knowledgeInstructions**](KnowledgeApi.md#knowledgeInstructions) | **GET** /v1/kb/{id}/instructions | How a model should answer from a base — its administrator&#39;s instructions, or null. |
| [**knowledgeItems**](KnowledgeApi.md#knowledgeItems) | **GET** /v1/kb/{id}/items | Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title. |
| [**knowledgeList**](KnowledgeApi.md#knowledgeList) | **GET** /v1/kb | The knowledge bases on this machine. |
| [**knowledgeMark**](KnowledgeApi.md#knowledgeMark) | **POST** /v1/kb/{id}/marks | Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded. |
| [**knowledgeNote**](KnowledgeApi.md#knowledgeNote) | **POST** /v1/kb/{id}/notes | File a note — a fact, a summary, a correction — cited to passages; proposed until accepted. |
| [**knowledgeNoteStatus**](KnowledgeApi.md#knowledgeNoteStatus) | **POST** /v1/kb/{id}/notes/{note} | Accept a proposed note, withdraw it to proposed, or remove it. |
| [**knowledgeNotes**](KnowledgeApi.md#knowledgeNotes) | **GET** /v1/kb/{id}/notes | The notes filed into a base. |
| [**knowledgeOutline**](KnowledgeApi.md#knowledgeOutline) | **GET** /v1/kb/{id}/outline | The table of contents a document&#39;s headings imply — every section once, with where it starts. |
| [**knowledgePage**](KnowledgeApi.md#knowledgePage) | **GET** /v1/kb/{id}/documents/{doc} | One page of a document, from the index. |
| [**knowledgePages**](KnowledgeApi.md#knowledgePages) | **GET** /v1/kb/{id}/pages | One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label. |
| [**knowledgePassage**](KnowledgeApi.md#knowledgePassage) | **GET** /v1/kb/{id}/passages/{passage} | One passage by id, with its citation. |
| [**knowledgePictures**](KnowledgeApi.md#knowledgePictures) | **POST** /v1/kb/{id}/pictures | The pictures in a base&#39;s PDFs read by a model that sees, checked and added to what a search finds. |
| [**knowledgePolicy**](KnowledgeApi.md#knowledgePolicy) | **GET** /v1/kb/{id}/policy | Which documents this base is read from, and the order of authority among them. |
| [**knowledgeRemoveDocument**](KnowledgeApi.md#knowledgeRemoveDocument) | **DELETE** /v1/kb/{id}/documents/{doc} | Remove a document, its passages and vectors (notes keep their text and lose the cite). |
| [**knowledgeRename**](KnowledgeApi.md#knowledgeRename) | **POST** /v1/kb/{id}/name | Rename a base — the owner&#39;s act (this gateway&#39;s token). |
| [**knowledgeReport**](KnowledgeApi.md#knowledgeReport) | **GET** /v1/kb/{id}/report | The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes. |
| [**knowledgeResearch**](KnowledgeApi.md#knowledgeResearch) | **POST** /v1/kb/{id}/research | The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model. |
| [**knowledgeReveal**](KnowledgeApi.md#knowledgeReveal) | **POST** /v1/kb/{id}/reveal | Show a document, a kept folder or the base&#39;s own folder in the file manager of the computer the gateway runs on. |
| [**knowledgeScore**](KnowledgeApi.md#knowledgeScore) | **POST** /v1/kb/{id}/score | Score an extraction against known answers, and name the stage that lost each one. |
| [**knowledgeSearch**](KnowledgeApi.md#knowledgeSearch) | **POST** /v1/kb/{id}/search | The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation. |
| [**knowledgeSetAccess**](KnowledgeApi.md#knowledgeSetAccess) | **POST** /v1/kb/{id}/access | Grant a base to every agent or to the ones named — the owner&#39;s act. |
| [**knowledgeSetCatalog**](KnowledgeApi.md#knowledgeSetCatalog) | **POST** /v1/kb/{id}/catalog | Keep a field catalog with the base; an empty object clears it. |
| [**knowledgeSetInstructions**](KnowledgeApi.md#knowledgeSetInstructions) | **POST** /v1/kb/{id}/instructions | Set a base&#39;s instructions — the administrator&#39;s act (this gateway&#39;s token). |
| [**knowledgeSetPolicy**](KnowledgeApi.md#knowledgeSetPolicy) | **POST** /v1/kb/{id}/policy | Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it. |
| [**knowledgeSetSight**](KnowledgeApi.md#knowledgeSetSight) | **POST** /v1/kb/{id}/sight | Name the model that looks at a base&#39;s pages. |
| [**knowledgeSight**](KnowledgeApi.md#knowledgeSight) | **GET** /v1/kb/{id}/sight | Which model looks at a base&#39;s pages, and how many still wait for it. |
| [**knowledgeStatus**](KnowledgeApi.md#knowledgeStatus) | **GET** /v1/kb/{id} | What a base holds — its documents, passages, notes, vectors, entities and connections. |
| [**knowledgeSync**](KnowledgeApi.md#knowledgeSync) | **POST** /v1/kb/{id}/sync | Keep a folder in a base — read only what is new or changed, drop what is gone. |
| [**knowledgeVersions**](KnowledgeApi.md#knowledgeVersions) | **GET** /v1/kb/{id}/versions | The documents that are published again and again, each with its versions and which one holds. |
| [**knowledgeWholeGraph**](KnowledgeApi.md#knowledgeWholeGraph) | **GET** /v1/kb/{id}/graph | The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities. |


<a id="knowledgeAccess"></a>
# **knowledgeAccess**
> KbAccessResponse knowledgeAccess(id)

Who may use a base — every agent, or the ones named.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
try {
    val result : KbAccessResponse = apiInstance.knowledgeAccess(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeAccess")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeAccess")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |

### Return type

[**KbAccessResponse**](KbAccessResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeAdd"></a>
# **knowledgeAdd**
> KbAddResponse knowledgeAdd(id, kbAddRequest)

Add a document — bytes, a path on this machine, a URL, or text — and index it.

One of four sources: &#x60;name&#x60; + &#x60;data&#x60; (the file, base64, up to 64 MB — a PDF, DOCX, XLSX, PPTX, ODF, Markdown or text, parsed in the extract worker); &#x60;path&#x60; (a file or folder on this machine, walked with the same refusals the &#x60;files&#x60; tool applies — credential stores withheld and named, &#x60;node_modules&#x60; and hidden folders skipped, documents up to 64 MB; TOKEN-GATED: a path is a read on the machine, so it is 403 to a caller without the token or the extension origin); &#x60;url&#x60; (a public page through the &#x60;read&#x60; capability); &#x60;text&#x60;. A VIDEO OR AUDIO FILE, by &#x60;path&#x60; or by &#x60;url&#x60;, is added as what it says (gateway 0.184.0+): its captions when its site has them, else its sound through this gateway&#39;s speech-to-text. That can take minutes: past &#x60;waitMs&#x60; the answer is 202 with how far it is, the document joins the base when it is done, and the same request again asks after the same job. The same bytes added again REPLACE the document. Passages are chunked by the document&#39;s own headings with page citations, indexed by words and in the graph, and embedded when the embedder&#39;s model is on disk (&#x60;embedded&#x60; says how many); the report is rewritten. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbAddRequest : KbAddRequest =  // KbAddRequest | 
try {
    val result : KbAddResponse = apiInstance.knowledgeAdd(id, kbAddRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeAdd")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeAdd")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbAddRequest** | [**KbAddRequest**](KbAddRequest.md)|  | |

### Return type

[**KbAddResponse**](KbAddResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeCatalog"></a>
# **knowledgeCatalog**
> KbCatalogResponse knowledgeCatalog(id)

The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
try {
    val result : KbCatalogResponse = apiInstance.knowledgeCatalog(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeCatalog")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeCatalog")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |

### Return type

[**KbCatalogResponse**](KbCatalogResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeChanges"></a>
# **knowledgeChanges**
> KbChanges knowledgeChanges(id, kbChangesRequest)

What is new in a base since a day — the statements that changed — and which fields to ask again.

Compared by code, no model: each document added &#x60;since&#x60; against the version before it (reworded statements with the numbers that moved, new ones, gone ones). With the schema as it is now and the last run (&#x60;before&#x60;), &#x60;plan&#x60; names the fields to ask again and why — a new field, one asked differently, one whose source no longer holds, one the new text speaks of — and those to keep; &#x60;schema&#x60; compares the two schemas. With &#x60;answers&#x60;, a new run, it also says what the two runs disagree on. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbChangesRequest : KbChangesRequest =  // KbChangesRequest | 
try {
    val result : KbChanges = apiInstance.knowledgeChanges(id, kbChangesRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeChanges")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeChanges")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbChangesRequest** | [**KbChangesRequest**](KbChangesRequest.md)|  | |

### Return type

[**KbChanges**](KbChanges.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeCreate"></a>
# **knowledgeCreate**
> KbStatusResponse knowledgeCreate(kbCreateRequest)

Create a knowledge base (or return the one with that id).

A base is a folder under &#x60;~/.chatpanel/kb/&lt;id&gt;/&#x60; (manifest, passages, notes, vectors, a Markdown report) — a projection over the documents added to it, rebuildable from them. &#x60;embed: off&#x60; keeps it on words and the graph only. 201 when created, 200 with &#x60;existed&#x60; when the id was already there. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val kbCreateRequest : KbCreateRequest =  // KbCreateRequest | 
try {
    val result : KbStatusResponse = apiInstance.knowledgeCreate(kbCreateRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeCreate")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeCreate")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **kbCreateRequest** | [**KbCreateRequest**](KbCreateRequest.md)|  | |

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeDelete"></a>
# **knowledgeDelete**
> KbOkResponse knowledgeDelete(id)

Delete a base and its folder.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
try {
    val result : KbOkResponse = apiInstance.knowledgeDelete(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeDelete")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeDelete")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |

### Return type

[**KbOkResponse**](KbOkResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeDocuments"></a>
# **knowledgeDocuments**
> KbDocuments knowledgeDocuments(id)

The documents in a base.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
try {
    val result : KbDocuments = apiInstance.knowledgeDocuments(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeDocuments")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeDocuments")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |

### Return type

[**KbDocuments**](KbDocuments.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeEmbed"></a>
# **knowledgeEmbed**
> KbEmbedResponse knowledgeEmbed(id, body)

Embed every passage that has no vector yet, and say where the embedder stands.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val body : kotlin.Any = Object // kotlin.Any | 
try {
    val result : KbEmbedResponse = apiInstance.knowledgeEmbed(id, body)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeEmbed")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeEmbed")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **body** | **kotlin.Any**|  | [optional] |

### Return type

[**KbEmbedResponse**](KbEmbedResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeExtract"></a>
# **knowledgeExtract**
> KbExtractResponse knowledgeExtract(id, kbExtractRequest)

A JSON Schema filled from a base — every value with the words that state it and where they are.

Each field of the schema is searched, read by &#x60;model&#x60; (TOKEN-GATED: the reading runs on this gateway&#39;s own chat route) and checked in code: the quote is in the passage it cites, the value is in the quote, its type, choices and bounds hold, and the words are not struck or repealed. A second look then asks whether the quote is about the field at all. What fails comes back in &#x60;rejected&#x60; with the reason. Every field ends in one &#x60;state&#x60;; a field the documents do not answer is &#x60;not_stated&#x60;, never a guess, and two values for one case are a &#x60;conflict&#x60;, both returned. A quote that stands is evidence, not proof: check what matters. A number the documents state as a rule in words (\&quot;85% of the base\&quot;, \&quot;the average of its neighbours\&quot;) is never put among the values: it comes back in &#x60;rules&#x60;, cited the same way (gateway 0.261.0+). Asked for a case (a district, a plan, a model), the parts of the documents written for others only are set aside first and named in &#x60;reach&#x60;; a value that holds on a condition says it in &#x60;when&#x60; (0.262.0+). A field nothing answered is looked for again where the model points (&#x60;seek&#x60;); &#x60;more: true&#x60; says its passages ran out while they were still giving values. With no &#x60;model&#x60; the answer is the map — the passages where each field is answered, no model called. One call takes 60 fields and about four minutes; &#x60;next&#x60; names the rest, for &#x60;only&#x60;. With &#x60;stream: true&#x60; (gateway 0.210.0+) the answer is &#x60;text/event-stream&#x60;: a &#x60;step&#x60; frame as each stage of a field begins and ends, a &#x60;field&#x60; frame when one is done, then &#x60;done&#x60; with the report. An older gateway ignores &#x60;stream&#x60; and answers with JSON, so check its version first. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbExtractRequest : KbExtractRequest =  // KbExtractRequest | 
try {
    val result : KbExtractResponse = apiInstance.knowledgeExtract(id, kbExtractRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeExtract")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeExtract")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbExtractRequest** | [**KbExtractRequest**](KbExtractRequest.md)|  | |

### Return type

[**KbExtractResponse**](KbExtractResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeGraph"></a>
# **knowledgeGraph**
> KbGraphResponse knowledgeGraph(id, kbGraphRequest)

Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward &#x60;query&#x60;), its neighbours up to &#x60;hops&#x60; away — or the path between two.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbGraphRequest : KbGraphRequest =  // KbGraphRequest | 
try {
    val result : KbGraphResponse = apiInstance.knowledgeGraph(id, kbGraphRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeGraph")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeGraph")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbGraphRequest** | [**KbGraphRequest**](KbGraphRequest.md)|  | |

### Return type

[**KbGraphResponse**](KbGraphResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeInstructions"></a>
# **knowledgeInstructions**
> KbInstructionsResponse knowledgeInstructions(id)

How a model should answer from a base — its administrator&#39;s instructions, or null.

Anyone the base is granted to reads them; they also come with the base&#39;s status (&#x60;kb.instructions&#x60;) and every search answer (&#x60;instructions&#x60;), so a client that only attaches the base gets them. A person&#39;s own instructions for a base live in their settings (&#x60;ui.kbPrompts&#x60;) and are layered after these, unless &#x60;personal&#x60; is &#x60;off&#x60;. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
try {
    val result : KbInstructionsResponse = apiInstance.knowledgeInstructions(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeInstructions")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeInstructions")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |

### Return type

[**KbInstructionsResponse**](KbInstructionsResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeItems"></a>
# **knowledgeItems**
> KbItems knowledgeItems(id, kind, q, offset, limit)

Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.

The person&#39;s meetings, notes and chats are listed only for a caller who may read &#x60;/v1/history&#x60;; anyone else gets the videos. Open one with &#x60;GET /v1/kb/{id}/documents/{doc}&#x60; and its id. Another base answers 404: its documents are in &#x60;GET /v1/kb/{id}&#x60;. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The Library, `chap-library`.
val kind : kotlin.String = kind_example // kotlin.String | One kind; every kind when omitted.
val q : kotlin.String = q_example // kotlin.String | Words the title has.
val offset : kotlin.Int = 56 // kotlin.Int | Where to start.
val limit : kotlin.Int = 56 // kotlin.Int | How many.
try {
    val result : KbItems = apiInstance.knowledgeItems(id, kind, q, offset, limit)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeItems")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeItems")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The Library, &#x60;chap-library&#x60;. | |
| **kind** | **kotlin.String**| One kind; every kind when omitted. | [optional] [enum: videos, meetings, notes, chats] |
| **q** | **kotlin.String**| Words the title has. | [optional] |
| **offset** | **kotlin.Int**| Where to start. | [optional] [default to 0] |
| **limit** | **kotlin.Int**| How many. | [optional] [default to 100] |

### Return type

[**KbItems**](KbItems.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeList"></a>
# **knowledgeList**
> KbList knowledgeList(view)

The knowledge bases on this machine.

Each base with its id, name, document count, vector count and model. Loads no passages. &#x60;view&#x3D;card&#x60; (gateway 0.147.0) answers &#x60;cards&#x60; instead — every base&#39;s library card in one answer (counts, type mix, the largest sections, health, a team base&#39;s revision and where its bucket is) — and, for the owner, &#x60;remote&#x60;: the bases of the other gateways configured as context providers, each group tagged with its gateway. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val view : kotlin.String = view_example // kotlin.String | `card` — the library view (gateway 0.147.0).
try {
    val result : KbList = apiInstance.knowledgeList(view)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeList")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeList")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **view** | **kotlin.String**| &#x60;card&#x60; — the library view (gateway 0.147.0). | [optional] [enum: card] |

### Return type

[**KbList**](KbList.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeMark"></a>
# **knowledgeMark**
> KbMarksResponse knowledgeMark(id, kbMarksRequest)

Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.

Many at once; all are checked before any is written. A key given as &#x60;null&#x60; is cleared. A document&#39;s &#x60;standing&#x60; says what follows from it: an excluded document is never read, a proposed one holds on no day. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbMarksRequest : KbMarksRequest =  // KbMarksRequest | 
try {
    val result : KbMarksResponse = apiInstance.knowledgeMark(id, kbMarksRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeMark")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeMark")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbMarksRequest** | [**KbMarksRequest**](KbMarksRequest.md)|  | |

### Return type

[**KbMarksResponse**](KbMarksResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeNote"></a>
# **knowledgeNote**
> KbNoteResponse knowledgeNote(id, kbNoteRequest)

File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.

How a base improves over time. A note is indexed and searched as its own lane and shown with its status; &#x60;status: accepted&#x60; is honoured only from a caller with the token (the person, or a client acting for them) — any other caller&#39;s note is filed as &#x60;proposed&#x60;. Unknown cites are dropped. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbNoteRequest : KbNoteRequest =  // KbNoteRequest | 
try {
    val result : KbNoteResponse = apiInstance.knowledgeNote(id, kbNoteRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeNote")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeNote")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbNoteRequest** | [**KbNoteRequest**](KbNoteRequest.md)|  | |

### Return type

[**KbNoteResponse**](KbNoteResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeNoteStatus"></a>
# **knowledgeNoteStatus**
> KbNoteResponse knowledgeNoteStatus(id, note, kbNoteStatusRequest)

Accept a proposed note, withdraw it to proposed, or remove it.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val note : kotlin.String = note_example // kotlin.String | The note id.
val kbNoteStatusRequest : KbNoteStatusRequest =  // KbNoteStatusRequest | 
try {
    val result : KbNoteResponse = apiInstance.knowledgeNoteStatus(id, note, kbNoteStatusRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeNoteStatus")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeNoteStatus")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **note** | **kotlin.String**| The note id. | |
| **kbNoteStatusRequest** | [**KbNoteStatusRequest**](KbNoteStatusRequest.md)|  | |

### Return type

[**KbNoteResponse**](KbNoteResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeNotes"></a>
# **knowledgeNotes**
> KbNotes knowledgeNotes(id)

The notes filed into a base.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
try {
    val result : KbNotes = apiInstance.knowledgeNotes(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeNotes")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeNotes")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |

### Return type

[**KbNotes**](KbNotes.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeOutline"></a>
# **knowledgeOutline**
> KbOutline knowledgeOutline(id, doc)

The table of contents a document&#39;s headings imply — every section once, with where it starts.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val doc : kotlin.String = doc_example // kotlin.String | One document; omit for all.
try {
    val result : KbOutline = apiInstance.knowledgeOutline(id, doc)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeOutline")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeOutline")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **doc** | **kotlin.String**| One document; omit for all. | [optional] |

### Return type

[**KbOutline**](KbOutline.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgePage"></a>
# **knowledgePage**
> KbPage knowledgePage(id, doc, page)

One page of a document, from the index.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val doc : kotlin.String = doc_example // kotlin.String | The document id.
val page : kotlin.Int = 56 // kotlin.Int | The page to read.
try {
    val result : KbPage = apiInstance.knowledgePage(id, doc, page)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgePage")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgePage")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **doc** | **kotlin.String**| The document id. | |
| **page** | **kotlin.Int**| The page to read. | [optional] [default to 1] |

### Return type

[**KbPage**](KbPage.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgePages"></a>
# **knowledgePages**
> KbPageStrip knowledgePages(id, doc)

One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val doc : kotlin.String = doc_example // kotlin.String | The document; the first one when omitted.
try {
    val result : KbPageStrip = apiInstance.knowledgePages(id, doc)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgePages")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgePages")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **doc** | **kotlin.String**| The document; the first one when omitted. | [optional] |

### Return type

[**KbPageStrip**](KbPageStrip.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgePassage"></a>
# **knowledgePassage**
> KbPassage knowledgePassage(id, passage)

One passage by id, with its citation.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val passage : kotlin.String = passage_example // kotlin.String | A passage id (`<doc>#<n>`) or a note id (`note:<id>`).
try {
    val result : KbPassage = apiInstance.knowledgePassage(id, passage)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgePassage")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgePassage")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **passage** | **kotlin.String**| A passage id (&#x60;&lt;doc&gt;#&lt;n&gt;&#x60;) or a note id (&#x60;note:&lt;id&gt;&#x60;). | |

### Return type

[**KbPassage**](KbPassage.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgePictures"></a>
# **knowledgePictures**
> KbPicturesResponse knowledgePictures(id, kbPicturesRequest)

The pictures in a base&#39;s PDFs read by a model that sees, checked and added to what a search finds.

Scans, figures, drawings and maps hold what the text layer does not. Each page with one is shown to &#x60;model&#x60;: it copies out the writing, then says what a map or a drawing shows; a number that is in neither the copy nor the page&#39;s text is dropped. What is made is indexed as passages of form &#x60;picture&#x60;, and a page crossed out is marked repealed. TOKEN-GATED. A picture cannot be redacted, so a model that is not on this machine or this network is refused unless &#x60;cloud: true&#x60;. A call works for its share of time and says how many are &#x60;left&#x60;; ask again until that is 0. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbPicturesRequest : KbPicturesRequest =  // KbPicturesRequest | 
try {
    val result : KbPicturesResponse = apiInstance.knowledgePictures(id, kbPicturesRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgePictures")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgePictures")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbPicturesRequest** | [**KbPicturesRequest**](KbPicturesRequest.md)|  | |

### Return type

[**KbPicturesResponse**](KbPicturesResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgePolicy"></a>
# **knowledgePolicy**
> KbPolicyResponse knowledgePolicy(id)

Which documents this base is read from, and the order of authority among them.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
try {
    val result : KbPolicyResponse = apiInstance.knowledgePolicy(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgePolicy")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgePolicy")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |

### Return type

[**KbPolicyResponse**](KbPolicyResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeRemoveDocument"></a>
# **knowledgeRemoveDocument**
> KbStatusResponse knowledgeRemoveDocument(id, doc)

Remove a document, its passages and vectors (notes keep their text and lose the cite).

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val doc : kotlin.String = doc_example // kotlin.String | The document id.
try {
    val result : KbStatusResponse = apiInstance.knowledgeRemoveDocument(id, doc)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeRemoveDocument")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeRemoveDocument")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **doc** | **kotlin.String**| The document id. | |

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeRename"></a>
# **knowledgeRename**
> KbStatusResponse knowledgeRename(id, knowledgeRenameRequest)

Rename a base — the owner&#39;s act (this gateway&#39;s token).

The name is what a person calls the base (&#x60;@name&#x60; in a chat); a base made from an uploaded file starts with the file&#39;s name. Whitespace is collapsed; 1–120 characters. The id never changes, so binders, chats and agent grants keep pointing at the base. A team base answers 409 &#x60;read_only&#x60;: its name is its bucket&#39;s. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val knowledgeRenameRequest : KnowledgeRenameRequest =  // KnowledgeRenameRequest | 
try {
    val result : KbStatusResponse = apiInstance.knowledgeRename(id, knowledgeRenameRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeRename")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeRename")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **knowledgeRenameRequest** | [**KnowledgeRenameRequest**](KnowledgeRenameRequest.md)|  | |

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeReport"></a>
# **knowledgeReport**
> kotlin.String knowledgeReport(id)

The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
try {
    val result : kotlin.String = apiInstance.knowledgeReport(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeReport")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeReport")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |

### Return type

**kotlin.String**

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeResearch"></a>
# **knowledgeResearch**
> KbResearchResponse knowledgeResearch(id, kbResearchRequest)

The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.

The harness&#39;s loop (events kb-research.js), not a model&#39;s tool calls: a whole-document ask (\&quot;what is this about\&quot;) reads the outline and the opening of each section; a focused one searches, reads the best passages grouped by document in page order, and — with &#x60;model&#x60; (TOKEN-GATED: the check runs on this gateway&#39;s own chat route) — asks that model once whether what was read answers it, then searches once more for what it says is missing. When the hits split evenly across documents and the question names none, the answer is &#x60;ask&#x60; (which document?) instead of a guess; call again with &#x60;answer&#x60; to go on, or &#x60;ask: false&#x60; to never pause. &#x60;attachment&#x60; is the block a client attaches before the question (&#x60;kind: prefetch&#x60;), &#x60;null&#x60; when nothing matched beyond the plain statement. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbResearchRequest : KbResearchRequest =  // KbResearchRequest | 
try {
    val result : KbResearchResponse = apiInstance.knowledgeResearch(id, kbResearchRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeResearch")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeResearch")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbResearchRequest** | [**KbResearchRequest**](KbResearchRequest.md)|  | |

### Return type

[**KbResearchResponse**](KbResearchResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeReveal"></a>
# **knowledgeReveal**
> KbRevealResponse knowledgeReveal(id, kbRevealRequest)

Show a document, a kept folder or the base&#39;s own folder in the file manager of the computer the gateway runs on.

Ids in, never a path: the gateway resolves the path from the base&#39;s own records and opens Finder / Explorer / the Linux file manager without a shell. A LOCAL action — the owner&#39;s client on this computer only (403 without the token, 501 &#x60;local_only&#x60; from a linked device or a remote gateway&#39;s members, 403 &#x60;confined&#x60; under &#x60;--confined&#x60;); a team base has nothing on disk (409 &#x60;not_on_disk&#x60;); a file moved since the last sync is 410 &#x60;gone&#x60;. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbRevealRequest : KbRevealRequest =  // KbRevealRequest | 
try {
    val result : KbRevealResponse = apiInstance.knowledgeReveal(id, kbRevealRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeReveal")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeReveal")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbRevealRequest** | [**KbRevealRequest**](KbRevealRequest.md)|  | [optional] |

### Return type

[**KbRevealResponse**](KbRevealResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeScore"></a>
# **knowledgeScore**
> KbScore knowledgeScore(id, kbScoreRequest)

Score an extraction against known answers, and name the stage that lost each one.

By code, no model. Each known field is &#x60;right&#x60;, &#x60;partial&#x60;, &#x60;wrong&#x60;, &#x60;missed&#x60;, &#x60;invented&#x60;, &#x60;error&#x60; or &#x60;not_run&#x60;; a value the documents state and the run did not give is followed to where it was &#x60;lost&#x60; (&#x60;search&#x60;, &#x60;read&#x60;, &#x60;propose&#x60;, &#x60;check&#x60;, &#x60;confirm&#x60;) — exactly, when the run was asked for its &#x60;steps&#x60;. With &#x60;before&#x60;, an earlier score, &#x60;change&#x60; says what was fixed and what was broken. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbScoreRequest : KbScoreRequest =  // KbScoreRequest | 
try {
    val result : KbScore = apiInstance.knowledgeScore(id, kbScoreRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeScore")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeScore")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbScoreRequest** | [**KbScoreRequest**](KbScoreRequest.md)|  | |

### Return type

[**KbScore**](KbScore.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeSearch"></a>
# **knowledgeSearch**
> KbSearchResponse knowledgeSearch(id, kbSearchRequest)

The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.

The words in up to four query shapes (BM25), the meaning when the base has vectors (the query embedded by the same model), the graph&#39;s one-hop expansion of the best hits (a passage sharing a name or a section with a hit, and &#x60;via&#x60; says which), and the notes as their own lane — fused by Reciprocal Rank Fusion with the graph at half weight, then the gateway&#39;s reranker fused in (never substituted). Each result carries &#x60;lanes&#x60; (which found it), &#x60;scores&#x60; (each lane&#39;s own, comparable within one query) and &#x60;cite&#x60; as the model is told to write it (&#x60;[report.pdf p.12]&#x60;). &#x60;docs&#x60; scopes to documents; &#x60;queries&#x60; adds the caller&#39;s own phrasings.  The best passages cannot answer \&quot;how many\&quot; or \&quot;list all\&quot;: &#x60;count&#x60; reads EVERY passage for the words given and says how often each stands, on which pages and in which forms. &#x60;unread&#x60; names the pages that are pictures nobody has read (&#x60;knowledge.pictures&#x60; reads them), so what a search could not see is never taken for what is not there. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbSearchRequest : KbSearchRequest =  // KbSearchRequest | 
try {
    val result : KbSearchResponse = apiInstance.knowledgeSearch(id, kbSearchRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeSearch")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeSearch")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbSearchRequest** | [**KbSearchRequest**](KbSearchRequest.md)|  | |

### Return type

[**KbSearchResponse**](KbSearchResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeSetAccess"></a>
# **knowledgeSetAccess**
> KbAccessResponse knowledgeSetAccess(id, kbAccessRequest)

Grant a base to every agent or to the ones named — the owner&#39;s act.

Grants (docs/knowledge-base.md §3, \&quot;knowledge is granted like skills\&quot;): a caller with the token or the extension&#39;s origin is the owner and reaches every base; any other caller names itself (&#x60;X-ChatPanel-Agent: claude&#x60;, or &#x60;?agent&#x3D;&#x60;) — the gateway&#39;s own MCP server sends the connected client&#39;s name — and reaches the bases whose &#x60;access.agents&#x60; is &#x60;all&#x60; (the default) or names it. &#x60;GET /v1/kb&#x60; lists only those; a base not granted reads as 404 to that caller. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbAccessRequest : KbAccessRequest =  // KbAccessRequest | 
try {
    val result : KbAccessResponse = apiInstance.knowledgeSetAccess(id, kbAccessRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeSetAccess")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeSetAccess")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbAccessRequest** | [**KbAccessRequest**](KbAccessRequest.md)|  | |

### Return type

[**KbAccessResponse**](KbAccessResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeSetCatalog"></a>
# **knowledgeSetCatalog**
> KbCatalogResponse knowledgeSetCatalog(id, kbCatalog)

Keep a field catalog with the base; an empty object clears it.

Write once what the documents are read for. &#x60;knowledge.extract&#x60; then needs no field list: it picks from the catalog by &#x60;groups&#x60;, &#x60;roles&#x60;, &#x60;core&#x60; or &#x60;only&#x60;. A search whose question names a field is searched in the words documents use for it too. &#x60;guide&#x60; is how to read, in plain words - a skill&#39;s instructions - for the whole catalog, a group or one field. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbCatalog : KbCatalog =  // KbCatalog | 
try {
    val result : KbCatalogResponse = apiInstance.knowledgeSetCatalog(id, kbCatalog)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeSetCatalog")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeSetCatalog")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbCatalog** | [**KbCatalog**](KbCatalog.md)|  | |

### Return type

[**KbCatalogResponse**](KbCatalogResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeSetInstructions"></a>
# **knowledgeSetInstructions**
> KbInstructionsResponse knowledgeSetInstructions(id, kbInstructionsRequest)

Set a base&#39;s instructions — the administrator&#39;s act (this gateway&#39;s token).

Either part may be sent alone: &#x60;text&#x60; (&#39;&#39; clears it, at most 4000 characters) and &#x60;personal&#x60; (&#x60;allow&#x60;, the default, or &#x60;off&#x60; — a person&#39;s own instructions are then not sent with this base). A member of a hosted gateway cannot change them. A team base copied from its bucket answers 409 &#x60;read_only&#x60;: its builder sets them. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbInstructionsRequest : KbInstructionsRequest =  // KbInstructionsRequest | 
try {
    val result : KbInstructionsResponse = apiInstance.knowledgeSetInstructions(id, kbInstructionsRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeSetInstructions")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeSetInstructions")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbInstructionsRequest** | [**KbInstructionsRequest**](KbInstructionsRequest.md)|  | |

### Return type

[**KbInstructionsResponse**](KbInstructionsResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeSetPolicy"></a>
# **knowledgeSetPolicy**
> KbPolicyResponse knowledgeSetPolicy(id, kbPolicy)

Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbPolicy : KbPolicy =  // KbPolicy | 
try {
    val result : KbPolicyResponse = apiInstance.knowledgeSetPolicy(id, kbPolicy)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeSetPolicy")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeSetPolicy")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbPolicy** | [**KbPolicy**](KbPolicy.md)|  | |

### Return type

[**KbPolicyResponse**](KbPolicyResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeSetSight"></a>
# **knowledgeSetSight**
> KbSightResponse knowledgeSetSight(id, kbSight)

Name the model that looks at a base&#39;s pages.

&#x60;auto&#x60;, the default, is a model on this machine that sees, shown doubtful tables only. A model named by its id is shown the base&#39;s scanned pages too (&#x60;offPicture&#x60;), and writes them out whole; what the gateway&#39;s own OCR read is held against it. A page cannot be redacted: a model that runs outside this machine and network is refused (400 &#x60;leaves_machine&#x60;) unless &#x60;cloud&#x60; is true, and the word holds for this base alone. &#x60;off&#x60; shows them to nobody. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val kbSight : KbSight =  // KbSight | 
try {
    val result : KbSightResponse = apiInstance.knowledgeSetSight(id, kbSight)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeSetSight")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeSetSight")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **kbSight** | [**KbSight**](KbSight.md)|  | |

### Return type

[**KbSightResponse**](KbSightResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeSight"></a>
# **knowledgeSight**
> KbSightResponse knowledgeSight(id)

Which model looks at a base&#39;s pages, and how many still wait for it.

A PDF&#39;s pages with a table the reader is not sure of (&#x60;doubts&#x60; on a document) are shown to a model that sees, in the background, and read again with both readings. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
try {
    val result : KbSightResponse = apiInstance.knowledgeSight(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeSight")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeSight")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |

### Return type

[**KbSightResponse**](KbSightResponse.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeStatus"></a>
# **knowledgeStatus**
> KbStatusResponse knowledgeStatus(id)

What a base holds — its documents, passages, notes, vectors, entities and connections.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
try {
    val result : KbStatusResponse = apiInstance.knowledgeStatus(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeStatus")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeStatus")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeSync"></a>
# **knowledgeSync**
> KnowledgeSync200Response knowledgeSync(id, knowledgeSyncRequest)

Keep a folder in a base — read only what is new or changed, drop what is gone.

A folder becomes a SOURCE of its base (events kb-folder-sync.js). The first sync makes the base when it does not exist (named after the folder) and reads every file once; each later sync lists the folder — sizes and times, nothing opened — and reads only new and changed files, a changed file REPLACING its document (its id is fixed by its path), a deleted one leaving the base. The walk refuses what a first add refuses: credential stores named as withheld, links out of the folder, the size and count limits. A path is a read on this machine, so this is the owner&#39;s only. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id — a client keys a folder's base by its path (events chat-folders.js folderKbId).
val knowledgeSyncRequest : KnowledgeSyncRequest =  // KnowledgeSyncRequest | 
try {
    val result : KnowledgeSync200Response = apiInstance.knowledgeSync(id, knowledgeSyncRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeSync")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeSync")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id — a client keys a folder&#39;s base by its path (events chat-folders.js folderKbId). | |
| **knowledgeSyncRequest** | [**KnowledgeSyncRequest**](KnowledgeSyncRequest.md)|  | |

### Return type

[**KnowledgeSync200Response**](KnowledgeSync200Response.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="knowledgeVersions"></a>
# **knowledgeVersions**
> KbVersions knowledgeVersions(id, asOf)

The documents that are published again and again, each with its versions and which one holds.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val asOf : java.time.LocalDate = 2013-10-20 // java.time.LocalDate | The day asked about; today without it.
try {
    val result : KbVersions = apiInstance.knowledgeVersions(id, asOf)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeVersions")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeVersions")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **asOf** | **java.time.LocalDate**| The day asked about; today without it. | [optional] |

### Return type

[**KbVersions**](KbVersions.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="knowledgeWholeGraph"></a>
# **knowledgeWholeGraph**
> KbWholeGraph knowledgeWholeGraph(id, limit)

The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.

The Library (&#x60;chap-library&#x60;, gateway 0.184.0) answers with everything it holds: the names its videos and the person&#39;s meetings, notes and chats share, and each of those things as an &#x60;items&#x60; row &#x60;near&#x60; the names it says. The person&#39;s records are there only for a caller who may read &#x60;/v1/history&#x60;; anyone else gets the videos. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = KnowledgeApi()
val id : kotlin.String = id_example // kotlin.String | The base id.
val limit : kotlin.Int = 56 // kotlin.Int | How many entities (by mention weight).
try {
    val result : KbWholeGraph = apiInstance.knowledgeWholeGraph(id, limit)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling KnowledgeApi#knowledgeWholeGraph")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling KnowledgeApi#knowledgeWholeGraph")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The base id. | |
| **limit** | **kotlin.Int**| How many entities (by mention weight). | [optional] [default to 60] |

### Return type

[**KbWholeGraph**](KbWholeGraph.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

