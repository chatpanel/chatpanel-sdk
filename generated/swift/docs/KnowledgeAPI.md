# KnowledgeAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**knowledgeAccess**](KnowledgeAPI.md#knowledgeaccess) | **GET** /v1/kb/{id}/access | Who may use a base — every agent, or the ones named.
[**knowledgeAdd**](KnowledgeAPI.md#knowledgeadd) | **POST** /v1/kb/{id}/documents | Add a document — bytes, a path on this machine, a URL, or text — and index it.
[**knowledgeCatalog**](KnowledgeAPI.md#knowledgecatalog) | **GET** /v1/kb/{id}/catalog | The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.
[**knowledgeChanges**](KnowledgeAPI.md#knowledgechanges) | **POST** /v1/kb/{id}/changes | What is new in a base since a day — the statements that changed — and which fields to ask again.
[**knowledgeCreate**](KnowledgeAPI.md#knowledgecreate) | **POST** /v1/kb | Create a knowledge base (or return the one with that id).
[**knowledgeDelete**](KnowledgeAPI.md#knowledgedelete) | **DELETE** /v1/kb/{id} | Delete a base and its folder.
[**knowledgeDocuments**](KnowledgeAPI.md#knowledgedocuments) | **GET** /v1/kb/{id}/documents | The documents in a base.
[**knowledgeEmbed**](KnowledgeAPI.md#knowledgeembed) | **POST** /v1/kb/{id}/embed | Embed every passage that has no vector yet, and say where the embedder stands.
[**knowledgeExtract**](KnowledgeAPI.md#knowledgeextract) | **POST** /v1/kb/{id}/extract | A JSON Schema filled from a base — every value with the words that state it and where they are.
[**knowledgeGraph**](KnowledgeAPI.md#knowledgegraph) | **POST** /v1/kb/{id}/graph | Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward &#x60;query&#x60;), its neighbours up to &#x60;hops&#x60; away — or the path between two.
[**knowledgeInstructions**](KnowledgeAPI.md#knowledgeinstructions) | **GET** /v1/kb/{id}/instructions | How a model should answer from a base — its administrator&#39;s instructions, or null.
[**knowledgeItems**](KnowledgeAPI.md#knowledgeitems) | **GET** /v1/kb/{id}/items | Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.
[**knowledgeList**](KnowledgeAPI.md#knowledgelist) | **GET** /v1/kb | The knowledge bases on this machine.
[**knowledgeMark**](KnowledgeAPI.md#knowledgemark) | **POST** /v1/kb/{id}/marks | Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.
[**knowledgeNote**](KnowledgeAPI.md#knowledgenote) | **POST** /v1/kb/{id}/notes | File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.
[**knowledgeNoteStatus**](KnowledgeAPI.md#knowledgenotestatus) | **POST** /v1/kb/{id}/notes/{note} | Accept a proposed note, withdraw it to proposed, or remove it.
[**knowledgeNotes**](KnowledgeAPI.md#knowledgenotes) | **GET** /v1/kb/{id}/notes | The notes filed into a base.
[**knowledgeOutline**](KnowledgeAPI.md#knowledgeoutline) | **GET** /v1/kb/{id}/outline | The table of contents a document&#39;s headings imply — every section once, with where it starts.
[**knowledgePage**](KnowledgeAPI.md#knowledgepage) | **GET** /v1/kb/{id}/documents/{doc} | One page of a document, from the index.
[**knowledgePages**](KnowledgeAPI.md#knowledgepages) | **GET** /v1/kb/{id}/pages | One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.
[**knowledgePassage**](KnowledgeAPI.md#knowledgepassage) | **GET** /v1/kb/{id}/passages/{passage} | One passage by id, with its citation.
[**knowledgePictures**](KnowledgeAPI.md#knowledgepictures) | **POST** /v1/kb/{id}/pictures | The pictures in a base&#39;s PDFs read by a model that sees, checked and added to what a search finds.
[**knowledgePolicy**](KnowledgeAPI.md#knowledgepolicy) | **GET** /v1/kb/{id}/policy | Which documents this base is read from, and the order of authority among them.
[**knowledgeRemoveDocument**](KnowledgeAPI.md#knowledgeremovedocument) | **DELETE** /v1/kb/{id}/documents/{doc} | Remove a document, its passages and vectors (notes keep their text and lose the cite).
[**knowledgeRename**](KnowledgeAPI.md#knowledgerename) | **POST** /v1/kb/{id}/name | Rename a base — the owner&#39;s act (this gateway&#39;s token).
[**knowledgeReport**](KnowledgeAPI.md#knowledgereport) | **GET** /v1/kb/{id}/report | The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.
[**knowledgeResearch**](KnowledgeAPI.md#knowledgeresearch) | **POST** /v1/kb/{id}/research | The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.
[**knowledgeReveal**](KnowledgeAPI.md#knowledgereveal) | **POST** /v1/kb/{id}/reveal | Show a document, a kept folder or the base&#39;s own folder in the file manager of the computer the gateway runs on.
[**knowledgeScore**](KnowledgeAPI.md#knowledgescore) | **POST** /v1/kb/{id}/score | Score an extraction against known answers, and name the stage that lost each one.
[**knowledgeSearch**](KnowledgeAPI.md#knowledgesearch) | **POST** /v1/kb/{id}/search | The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.
[**knowledgeSetAccess**](KnowledgeAPI.md#knowledgesetaccess) | **POST** /v1/kb/{id}/access | Grant a base to every agent or to the ones named — the owner&#39;s act.
[**knowledgeSetCatalog**](KnowledgeAPI.md#knowledgesetcatalog) | **POST** /v1/kb/{id}/catalog | Keep a field catalog with the base; an empty object clears it.
[**knowledgeSetInstructions**](KnowledgeAPI.md#knowledgesetinstructions) | **POST** /v1/kb/{id}/instructions | Set a base&#39;s instructions — the administrator&#39;s act (this gateway&#39;s token).
[**knowledgeSetPolicy**](KnowledgeAPI.md#knowledgesetpolicy) | **POST** /v1/kb/{id}/policy | Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.
[**knowledgeSetSight**](KnowledgeAPI.md#knowledgesetsight) | **POST** /v1/kb/{id}/sight | Name the model that looks at a base&#39;s pages.
[**knowledgeSight**](KnowledgeAPI.md#knowledgesight) | **GET** /v1/kb/{id}/sight | Which model looks at a base&#39;s pages, and how many still wait for it.
[**knowledgeStatus**](KnowledgeAPI.md#knowledgestatus) | **GET** /v1/kb/{id} | What a base holds — its documents, passages, notes, vectors, entities and connections.
[**knowledgeSync**](KnowledgeAPI.md#knowledgesync) | **POST** /v1/kb/{id}/sync | Keep a folder in a base — read only what is new or changed, drop what is gone.
[**knowledgeVersions**](KnowledgeAPI.md#knowledgeversions) | **GET** /v1/kb/{id}/versions | The documents that are published again and again, each with its versions and which one holds.
[**knowledgeWholeGraph**](KnowledgeAPI.md#knowledgewholegraph) | **GET** /v1/kb/{id}/graph | The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.


# **knowledgeAccess**
```swift
    open class func knowledgeAccess(id: String, completion: @escaping (_ data: KbAccessResponse?, _ error: Error?) -> Void)
```

Who may use a base — every agent, or the ones named.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.

// Who may use a base — every agent, or the ones named.
KnowledgeAPI.knowledgeAccess(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 

### Return type

[**KbAccessResponse**](KbAccessResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeAdd**
```swift
    open class func knowledgeAdd(id: String, kbAddRequest: KbAddRequest, completion: @escaping (_ data: KbAddResponse?, _ error: Error?) -> Void)
```

Add a document — bytes, a path on this machine, a URL, or text — and index it.

One of four sources: `name` + `data` (the file, base64, up to 64 MB — a PDF, DOCX, XLSX, PPTX, ODF, Markdown or text, parsed in the extract worker); `path` (a file or folder on this machine, walked with the same refusals the `files` tool applies — credential stores withheld and named, `node_modules` and hidden folders skipped, documents up to 64 MB; TOKEN-GATED: a path is a read on the machine, so it is 403 to a caller without the token or the extension origin); `url` (a public page through the `read` capability); `text`. A VIDEO OR AUDIO FILE, by `path` or by `url`, is added as what it says (gateway 0.184.0+): its captions when its site has them, else its sound through this gateway's speech-to-text. That can take minutes: past `waitMs` the answer is 202 with how far it is, the document joins the base when it is done, and the same request again asks after the same job. The same bytes added again REPLACE the document. Passages are chunked by the document's own headings with page citations, indexed by words and in the graph, and embedded when the embedder's model is on disk (`embedded` says how many); the report is rewritten. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbAddRequest = KbAddRequest(name: "name_example", type: "type_example", data: 123, path: "path_example", files: [KbAddFile(path: "path_example", title: "title_example", url: "url_example", pages: "pages_example", work: "work_example", validFrom: Date(), validTo: Date(), tags: ["tags_example"], proposed: false, basis: "basis_example")], embed: false, recursive: false, include: ["include_example"], url: "url_example", text: "text_example", sourceUrl: "sourceUrl_example", waitMs: 123, title: "title_example", reach: "reach_example") // KbAddRequest | 

// Add a document — bytes, a path on this machine, a URL, or text — and index it.
KnowledgeAPI.knowledgeAdd(id: id, kbAddRequest: kbAddRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbAddRequest** | [**KbAddRequest**](KbAddRequest.md) |  | 

### Return type

[**KbAddResponse**](KbAddResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeCatalog**
```swift
    open class func knowledgeCatalog(id: String, completion: @escaping (_ data: KbCatalogResponse?, _ error: Error?) -> Void)
```

The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.

// The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.
KnowledgeAPI.knowledgeCatalog(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 

### Return type

[**KbCatalogResponse**](KbCatalogResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeChanges**
```swift
    open class func knowledgeChanges(id: String, kbChangesRequest: KbChangesRequest, completion: @escaping (_ data: KbChanges?, _ error: Error?) -> Void)
```

What is new in a base since a day — the statements that changed — and which fields to ask again.

Compared by code, no model: each document added `since` against the version before it (reworded statements with the numbers that moved, new ones, gone ones). With the schema as it is now and the last run (`before`), `plan` names the fields to ask again and why — a new field, one asked differently, one whose source no longer holds, one the new text speaks of — and those to keep; `schema` compares the two schemas. With `answers`, a new run, it also says what the two runs disagree on. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbChangesRequest = KbChangesRequest(since: KbChangesRequest_since(), docs: ["docs_example"], limit: 123, schema: "TODO", fields: [KbExtractField(id: "id_example", title: "title_example", description: "description_example", section: "section_example", type: "type_example", values: ["values_example"], many: false, min: 123, max: 123, unit: "unit_example", terms: ["terms_example"], avoid: ["avoid_example"], headings: ["headings_example"], guide: "guide_example", sameAs: "sameAs_example")], before: KbRun(schema: "TODO", fields: [nil], answers: [KbExtractResult(id: "id_example", title: "title_example", state: "state_example", values: [KbExtractValue(value: 123, unit: "unit_example", appliesTo: "appliesTo_example", cases: ["cases_example"], casesBy: "casesBy_example", times: 123, printed: "printed_example", when: "when_example", quote: "quote_example", group: "group_example", differs: false, columns: "columns_example", cite: KbExtractCite(passage: "passage_example", kb: "kb_example", doc: "doc_example", title: "title_example", page: 123, label: "label_example", section: "section_example", cite: "cite_example", url: "url_example", k: "k_example", past: false, form: "form_example", table: KbCellCite(id: "id_example", caption: "caption_example", how: "how_example", sure: false, why: ["why_example"], page: 123, box: [123], of: [123], part: [123], cell: KbTableCell(r: 123, c: 123, rs: 123, cs: 123, text: "text_example", _in: 123, box: [123]), row: ["row_example"], column: ["column_example"], notes: [KbTableNote(mark: "mark_example", text: "text_example", _true: "_true_example", states: false, page: 123, box: [123])], _true: ["TODO"]), cover: 123), doubt: "doubt_example", via: KbExtractValue_via(ref: "ref_example", from: "from_example"), confirmed: false, why: "why_example", _is: "_is_example")], rules: [nil], rejected: [nil], passages: [nil], error: "error_example", sameAs: "sameAs_example", needs: [KbNeed(ref: "ref_example", kind: "kind_example", number: "number_example", key: "key_example", document: false, from: "from_example", why: "why_example", fields: ["fields_example"])], cases: [KbExtractResult_cases_inner(_case: "_case_example", state: "state_example", passages: ["passages_example"])], more: false, trace: KbExtractResult_trace(queries: ["queries_example"], read: ["read_example"], rounds: 123, seeks: ["TODO"], follows: ["TODO"], calls: 123, searchMs: 123, modelMs: 123, lost: "lost_example"))]), answers: [nil]) // KbChangesRequest | 

// What is new in a base since a day — the statements that changed — and which fields to ask again.
KnowledgeAPI.knowledgeChanges(id: id, kbChangesRequest: kbChangesRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbChangesRequest** | [**KbChangesRequest**](KbChangesRequest.md) |  | 

### Return type

[**KbChanges**](KbChanges.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeCreate**
```swift
    open class func knowledgeCreate(kbCreateRequest: KbCreateRequest, completion: @escaping (_ data: KbStatusResponse?, _ error: Error?) -> Void)
```

Create a knowledge base (or return the one with that id).

A base is a folder under `~/.chatpanel/kb/<id>/` (manifest, passages, notes, vectors, a Markdown report) — a projection over the documents added to it, rebuildable from them. `embed: off` keeps it on words and the graph only. 201 when created, 200 with `existed` when the id was already there. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let kbCreateRequest = KbCreateRequest(id: "id_example", name: "name_example", embed: "embed_example") // KbCreateRequest | 

// Create a knowledge base (or return the one with that id).
KnowledgeAPI.knowledgeCreate(kbCreateRequest: kbCreateRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeDelete**
```swift
    open class func knowledgeDelete(id: String, completion: @escaping (_ data: KbOkResponse?, _ error: Error?) -> Void)
```

Delete a base and its folder.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.

// Delete a base and its folder.
KnowledgeAPI.knowledgeDelete(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 

### Return type

[**KbOkResponse**](KbOkResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeDocuments**
```swift
    open class func knowledgeDocuments(id: String, completion: @escaping (_ data: KbDocuments?, _ error: Error?) -> Void)
```

The documents in a base.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.

// The documents in a base.
KnowledgeAPI.knowledgeDocuments(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 

### Return type

[**KbDocuments**](KbDocuments.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeEmbed**
```swift
    open class func knowledgeEmbed(id: String, body: JSONValue? = nil, completion: @escaping (_ data: KbEmbedResponse?, _ error: Error?) -> Void)
```

Embed every passage that has no vector yet, and say where the embedder stands.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let body = "TODO" // JSONValue |  (optional)

// Embed every passage that has no vector yet, and say where the embedder stands.
KnowledgeAPI.knowledgeEmbed(id: id, body: body) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **body** | **JSONValue** |  | [optional] 

### Return type

[**KbEmbedResponse**](KbEmbedResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeExtract**
```swift
    open class func knowledgeExtract(id: String, kbExtractRequest: KbExtractRequest, completion: @escaping (_ data: KbExtractResponse?, _ error: Error?) -> Void)
```

A JSON Schema filled from a base — every value with the words that state it and where they are.

Each field of the schema is searched, read by `model` (TOKEN-GATED: the reading runs on this gateway's own chat route) and checked in code: the quote is in the passage it cites, the value is in the quote, its type, choices and bounds hold, and the words are not struck or repealed. A second look then asks whether the quote is about the field at all. What fails comes back in `rejected` with the reason. Every field ends in one `state`; a field the documents do not answer is `not_stated`, never a guess, and two values for one case are a `conflict`, both returned. A quote that stands is evidence, not proof: check what matters. A number the documents state as a rule in words (\"85% of the base\", \"the average of its neighbours\") is never put among the values: it comes back in `rules`, cited the same way (gateway 0.261.0+). Asked for a case (a district, a plan, a model), the parts of the documents written for others only are set aside first and named in `reach`; a value that holds on a condition says it in `when` (0.262.0+). A field nothing answered is looked for again where the model points (`seek`); `more: true` says its passages ran out while they were still giving values. With no `model` the answer is the map — the passages where each field is answered, no model called. One call takes 60 fields and about four minutes; `next` names the rest, for `only`. With `stream: true` (gateway 0.210.0+) the answer is `text/event-stream`: a `step` frame as each stage of a field begins and ends, a `field` frame when one is done, then `done` with the report. An older gateway ignores `stream` and answers with JSON, so check its version first. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbExtractRequest = KbExtractRequest(schema: "TODO", fields: [KbExtractField(id: "id_example", title: "title_example", description: "description_example", section: "section_example", type: "type_example", values: ["values_example"], many: false, min: 123, max: 123, unit: "unit_example", terms: ["terms_example"], avoid: ["avoid_example"], headings: ["headings_example"], guide: "guide_example", sameAs: "sameAs_example")], catalog: KbCatalog(id: "id_example", version: "version_example", title: "title_example", guide: "guide_example", groups: [KbCatalogGroup(id: "id_example", title: "title_example", role: "role_example", roleTitle: "roleTitle_example", guide: "guide_example")], fields: [KbCatalogField(id: "id_example", title: "title_example", meaning: "meaning_example", group: "group_example", type: "type_example", unit: "unit_example", values: [KbCatalogField_values_inner(value: "value_example", meaning: "meaning_example")], means: "TODO", many: false, min: 123, max: 123, core: false, terms: ["terms_example"], avoid: ["avoid_example"], headings: ["headings_example"], guide: "guide_example", sameAs: "sameAs_example")]), groups: ["groups_example"], roles: ["roles_example"], core: false, only: ["only_example"], cases: [KbExtractRequest_cases_inner(id: "id_example", names: ["names_example"], places: ["places_example"])], scope: "scope_example", model: "model_example", steps: KbExtractRequest_steps(), stream: false, checkModel: "checkModel_example", docs: ["docs_example"], filters: KbFilters(pages: [123], label: "label_example", section: "section_example", form: "form_example", types: ["types_example"], docs: ["docs_example"], notDocs: ["notDocs_example"], tags: ["tags_example"], notTags: ["notTags_example"], policy: "policy_example", asOf: Date(), versions: "versions_example"), prefer: [KbPreferGroup(tags: ["tags_example"], always: false)], passages: 123, seek: 123, follow: 123, refWords: ["refWords_example"], parallel: 123) // KbExtractRequest | 

// A JSON Schema filled from a base — every value with the words that state it and where they are.
KnowledgeAPI.knowledgeExtract(id: id, kbExtractRequest: kbExtractRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbExtractRequest** | [**KbExtractRequest**](KbExtractRequest.md) |  | 

### Return type

[**KbExtractResponse**](KbExtractResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, text/event-stream

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeGraph**
```swift
    open class func knowledgeGraph(id: String, kbGraphRequest: KbGraphRequest, completion: @escaping (_ data: KbGraphResponse?, _ error: Error?) -> Void)
```

Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward `query`), its neighbours up to `hops` away — or the path between two.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbGraphRequest = KbGraphRequest(node: "node_example", to: "to_example", query: "query_example", hops: 123, kinds: ["kinds_example"], limit: 123) // KbGraphRequest | 

// Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward `query`), its neighbours up to `hops` away — or the path between two.
KnowledgeAPI.knowledgeGraph(id: id, kbGraphRequest: kbGraphRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbGraphRequest** | [**KbGraphRequest**](KbGraphRequest.md) |  | 

### Return type

[**KbGraphResponse**](KbGraphResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeInstructions**
```swift
    open class func knowledgeInstructions(id: String, completion: @escaping (_ data: KbInstructionsResponse?, _ error: Error?) -> Void)
```

How a model should answer from a base — its administrator's instructions, or null.

Anyone the base is granted to reads them; they also come with the base's status (`kb.instructions`) and every search answer (`instructions`), so a client that only attaches the base gets them. A person's own instructions for a base live in their settings (`ui.kbPrompts`) and are layered after these, unless `personal` is `off`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.

// How a model should answer from a base — its administrator's instructions, or null.
KnowledgeAPI.knowledgeInstructions(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 

### Return type

[**KbInstructionsResponse**](KbInstructionsResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeItems**
```swift
    open class func knowledgeItems(id: String, kind: Kind_knowledgeItems? = nil, q: String? = nil, offset: Int? = nil, limit: Int? = nil, completion: @escaping (_ data: KbItems?, _ error: Error?) -> Void)
```

Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.

The person's meetings, notes and chats are listed only for a caller who may read `/v1/history`; anyone else gets the videos. Open one with `GET /v1/kb/{id}/documents/{doc}` and its id. Another base answers 404: its documents are in `GET /v1/kb/{id}`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The Library, `chap-library`.
let kind = "kind_example" // String | One kind; every kind when omitted. (optional)
let q = "q_example" // String | Words the title has. (optional)
let offset = 987 // Int | Where to start. (optional) (default to 0)
let limit = 987 // Int | How many. (optional) (default to 100)

// Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.
KnowledgeAPI.knowledgeItems(id: id, kind: kind, q: q, offset: offset, limit: limit) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The Library, &#x60;chap-library&#x60;. | 
 **kind** | **String** | One kind; every kind when omitted. | [optional] 
 **q** | **String** | Words the title has. | [optional] 
 **offset** | **Int** | Where to start. | [optional] [default to 0]
 **limit** | **Int** | How many. | [optional] [default to 100]

### Return type

[**KbItems**](KbItems.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeList**
```swift
    open class func knowledgeList(view: View_knowledgeList? = nil, completion: @escaping (_ data: KbList?, _ error: Error?) -> Void)
```

The knowledge bases on this machine.

Each base with its id, name, document count, vector count and model. Loads no passages. `view=card` (gateway 0.147.0) answers `cards` instead — every base's library card in one answer (counts, type mix, the largest sections, health, a team base's revision and where its bucket is) — and, for the owner, `remote`: the bases of the other gateways configured as context providers, each group tagged with its gateway. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let view = "view_example" // String | `card` — the library view (gateway 0.147.0). (optional)

// The knowledge bases on this machine.
KnowledgeAPI.knowledgeList(view: view) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **view** | **String** | &#x60;card&#x60; — the library view (gateway 0.147.0). | [optional] 

### Return type

[**KbList**](KbList.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeMark**
```swift
    open class func knowledgeMark(id: String, kbMarksRequest: KbMarksRequest, completion: @escaping (_ data: KbMarksResponse?, _ error: Error?) -> Void)
```

Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.

Many at once; all are checked before any is written. A key given as `null` is cleared. A document's `standing` says what follows from it: an excluded document is never read, a proposed one holds on no day. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbMarksRequest = KbMarksRequest(marks: [KbMark(docs: ["docs_example"], urls: ["urls_example"], withTag: "withTag_example", tags: ["tags_example"], addTags: ["addTags_example"], removeTags: ["removeTags_example"], validFrom: Date(), validTo: Date(), basis: "basis_example", proposed: false, excluded: false, official: "official_example", why: "why_example", guides: [KbGuideMark(pages: "pages_example", kind: "kind_example", _false: false)])]) // KbMarksRequest | 

// Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.
KnowledgeAPI.knowledgeMark(id: id, kbMarksRequest: kbMarksRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbMarksRequest** | [**KbMarksRequest**](KbMarksRequest.md) |  | 

### Return type

[**KbMarksResponse**](KbMarksResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeNote**
```swift
    open class func knowledgeNote(id: String, kbNoteRequest: KbNoteRequest, completion: @escaping (_ data: KbNoteResponse?, _ error: Error?) -> Void)
```

File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.

How a base improves over time. A note is indexed and searched as its own lane and shown with its status; `status: accepted` is honoured only from a caller with the token (the person, or a client acting for them) — any other caller's note is filed as `proposed`. Unknown cites are dropped. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbNoteRequest = KbNoteRequest(text: "text_example", cites: ["cites_example"], status: "status_example", by: "by_example") // KbNoteRequest | 

// File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.
KnowledgeAPI.knowledgeNote(id: id, kbNoteRequest: kbNoteRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbNoteRequest** | [**KbNoteRequest**](KbNoteRequest.md) |  | 

### Return type

[**KbNoteResponse**](KbNoteResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeNoteStatus**
```swift
    open class func knowledgeNoteStatus(id: String, note: String, kbNoteStatusRequest: KbNoteStatusRequest, completion: @escaping (_ data: KbNoteResponse?, _ error: Error?) -> Void)
```

Accept a proposed note, withdraw it to proposed, or remove it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let note = "note_example" // String | The note id.
let kbNoteStatusRequest = KbNoteStatusRequest(status: "status_example") // KbNoteStatusRequest | 

// Accept a proposed note, withdraw it to proposed, or remove it.
KnowledgeAPI.knowledgeNoteStatus(id: id, note: note, kbNoteStatusRequest: kbNoteStatusRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **note** | **String** | The note id. | 
 **kbNoteStatusRequest** | [**KbNoteStatusRequest**](KbNoteStatusRequest.md) |  | 

### Return type

[**KbNoteResponse**](KbNoteResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeNotes**
```swift
    open class func knowledgeNotes(id: String, completion: @escaping (_ data: KbNotes?, _ error: Error?) -> Void)
```

The notes filed into a base.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.

// The notes filed into a base.
KnowledgeAPI.knowledgeNotes(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 

### Return type

[**KbNotes**](KbNotes.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeOutline**
```swift
    open class func knowledgeOutline(id: String, doc: String? = nil, completion: @escaping (_ data: KbOutline?, _ error: Error?) -> Void)
```

The table of contents a document's headings imply — every section once, with where it starts.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let doc = "doc_example" // String | One document; omit for all. (optional)

// The table of contents a document's headings imply — every section once, with where it starts.
KnowledgeAPI.knowledgeOutline(id: id, doc: doc) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **doc** | **String** | One document; omit for all. | [optional] 

### Return type

[**KbOutline**](KbOutline.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgePage**
```swift
    open class func knowledgePage(id: String, doc: String, page: Int? = nil, completion: @escaping (_ data: KbPage?, _ error: Error?) -> Void)
```

One page of a document, from the index.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let doc = "doc_example" // String | The document id.
let page = 987 // Int | The page to read. (optional) (default to 1)

// One page of a document, from the index.
KnowledgeAPI.knowledgePage(id: id, doc: doc, page: page) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **doc** | **String** | The document id. | 
 **page** | **Int** | The page to read. | [optional] [default to 1]

### Return type

[**KbPage**](KbPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgePages**
```swift
    open class func knowledgePages(id: String, doc: String? = nil, completion: @escaping (_ data: KbPageStrip?, _ error: Error?) -> Void)
```

One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let doc = "doc_example" // String | The document; the first one when omitted. (optional)

// One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.
KnowledgeAPI.knowledgePages(id: id, doc: doc) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **doc** | **String** | The document; the first one when omitted. | [optional] 

### Return type

[**KbPageStrip**](KbPageStrip.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgePassage**
```swift
    open class func knowledgePassage(id: String, passage: String, completion: @escaping (_ data: KbPassage?, _ error: Error?) -> Void)
```

One passage by id, with its citation.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let passage = "passage_example" // String | A passage id (`<doc>#<n>`) or a note id (`note:<id>`).

// One passage by id, with its citation.
KnowledgeAPI.knowledgePassage(id: id, passage: passage) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **passage** | **String** | A passage id (&#x60;&lt;doc&gt;#&lt;n&gt;&#x60;) or a note id (&#x60;note:&lt;id&gt;&#x60;). | 

### Return type

[**KbPassage**](KbPassage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgePictures**
```swift
    open class func knowledgePictures(id: String, kbPicturesRequest: KbPicturesRequest, completion: @escaping (_ data: KbPicturesResponse?, _ error: Error?) -> Void)
```

The pictures in a base's PDFs read by a model that sees, checked and added to what a search finds.

Scans, figures, drawings and maps hold what the text layer does not. Each page with one is shown to `model`: it copies out the writing, then says what a map or a drawing shows; a number that is in neither the copy nor the page's text is dropped. What is made is indexed as passages of form `picture`, and a page crossed out is marked repealed. TOKEN-GATED. A picture cannot be redacted, so a model that is not on this machine or this network is refused unless `cloud: true`. A call works for its share of time and says how many are `left`; ask again until that is 0. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbPicturesRequest = KbPicturesRequest(model: "model_example", docs: ["docs_example"], limit: 123, parallel: 123, again: false, cloud: false) // KbPicturesRequest | 

// The pictures in a base's PDFs read by a model that sees, checked and added to what a search finds.
KnowledgeAPI.knowledgePictures(id: id, kbPicturesRequest: kbPicturesRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbPicturesRequest** | [**KbPicturesRequest**](KbPicturesRequest.md) |  | 

### Return type

[**KbPicturesResponse**](KbPicturesResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgePolicy**
```swift
    open class func knowledgePolicy(id: String, completion: @escaping (_ data: KbPolicyResponse?, _ error: Error?) -> Void)
```

Which documents this base is read from, and the order of authority among them.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.

// Which documents this base is read from, and the order of authority among them.
KnowledgeAPI.knowledgePolicy(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 

### Return type

[**KbPolicyResponse**](KbPolicyResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeRemoveDocument**
```swift
    open class func knowledgeRemoveDocument(id: String, doc: String, completion: @escaping (_ data: KbStatusResponse?, _ error: Error?) -> Void)
```

Remove a document, its passages and vectors (notes keep their text and lose the cite).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let doc = "doc_example" // String | The document id.

// Remove a document, its passages and vectors (notes keep their text and lose the cite).
KnowledgeAPI.knowledgeRemoveDocument(id: id, doc: doc) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **doc** | **String** | The document id. | 

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeRename**
```swift
    open class func knowledgeRename(id: String, knowledgeRenameRequest: KnowledgeRenameRequest, completion: @escaping (_ data: KbStatusResponse?, _ error: Error?) -> Void)
```

Rename a base — the owner's act (this gateway's token).

The name is what a person calls the base (`@name` in a chat); a base made from an uploaded file starts with the file's name. Whitespace is collapsed; 1–120 characters. The id never changes, so binders, chats and agent grants keep pointing at the base. A team base answers 409 `read_only`: its name is its bucket's. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let knowledgeRenameRequest = knowledge_rename_request(name: "name_example") // KnowledgeRenameRequest | 

// Rename a base — the owner's act (this gateway's token).
KnowledgeAPI.knowledgeRename(id: id, knowledgeRenameRequest: knowledgeRenameRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **knowledgeRenameRequest** | [**KnowledgeRenameRequest**](KnowledgeRenameRequest.md) |  | 

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeReport**
```swift
    open class func knowledgeReport(id: String, completion: @escaping (_ data: String?, _ error: Error?) -> Void)
```

The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.

// The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.
KnowledgeAPI.knowledgeReport(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 

### Return type

**String**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/markdown, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeResearch**
```swift
    open class func knowledgeResearch(id: String, kbResearchRequest: KbResearchRequest, completion: @escaping (_ data: KbResearchResponse?, _ error: Error?) -> Void)
```

The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.

The harness's loop (events kb-research.js), not a model's tool calls: a whole-document ask (\"what is this about\") reads the outline and the opening of each section; a focused one searches, reads the best passages grouped by document in page order, and — with `model` (TOKEN-GATED: the check runs on this gateway's own chat route) — asks that model once whether what was read answers it, then searches once more for what it says is missing. When the hits split evenly across documents and the question names none, the answer is `ask` (which document?) instead of a guess; call again with `answer` to go on, or `ask: false` to never pause. `attachment` is the block a client attaches before the question (`kind: prefetch`), `null` when nothing matched beyond the plain statement. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbResearchRequest = KbResearchRequest(question: "question_example", answer: "answer_example", ask: false, model: "model_example", previous: "TODO", earlier: "earlier_example", docs: ["docs_example"]) // KbResearchRequest | 

// The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.
KnowledgeAPI.knowledgeResearch(id: id, kbResearchRequest: kbResearchRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbResearchRequest** | [**KbResearchRequest**](KbResearchRequest.md) |  | 

### Return type

[**KbResearchResponse**](KbResearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeReveal**
```swift
    open class func knowledgeReveal(id: String, kbRevealRequest: KbRevealRequest? = nil, completion: @escaping (_ data: KbRevealResponse?, _ error: Error?) -> Void)
```

Show a document, a kept folder or the base's own folder in the file manager of the computer the gateway runs on.

Ids in, never a path: the gateway resolves the path from the base's own records and opens Finder / Explorer / the Linux file manager without a shell. A LOCAL action — the owner's client on this computer only (403 without the token, 501 `local_only` from a linked device or a remote gateway's members, 403 `confined` under `--confined`); a team base has nothing on disk (409 `not_on_disk`); a file moved since the last sync is 410 `gone`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbRevealRequest = KbRevealRequest(doc: "doc_example", source: 123) // KbRevealRequest |  (optional)

// Show a document, a kept folder or the base's own folder in the file manager of the computer the gateway runs on.
KnowledgeAPI.knowledgeReveal(id: id, kbRevealRequest: kbRevealRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbRevealRequest** | [**KbRevealRequest**](KbRevealRequest.md) |  | [optional] 

### Return type

[**KbRevealResponse**](KbRevealResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeScore**
```swift
    open class func knowledgeScore(id: String, kbScoreRequest: KbScoreRequest, completion: @escaping (_ data: KbScore?, _ error: Error?) -> Void)
```

Score an extraction against known answers, and name the stage that lost each one.

By code, no model. Each known field is `right`, `partial`, `wrong`, `missed`, `invented`, `error` or `not_run`; a value the documents state and the run did not give is followed to where it was `lost` (`search`, `read`, `propose`, `check`, `confirm`) — exactly, when the run was asked for its `steps`. With `before`, an earlier score, `change` says what was fixed and what was broken. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbScoreRequest = KbScoreRequest(known: [KbScoreRequest_known_inner(id: "id_example", values: [KbKnownValue(value: 123, appliesTo: "appliesTo_example", url: "url_example", doc: "doc_example", page: 123)], not: [nil])], fields: [KbExtractResult(id: "id_example", title: "title_example", state: "state_example", values: [KbExtractValue(value: 123, unit: "unit_example", appliesTo: "appliesTo_example", cases: ["cases_example"], casesBy: "casesBy_example", times: 123, printed: "printed_example", when: "when_example", quote: "quote_example", group: "group_example", differs: false, columns: "columns_example", cite: KbExtractCite(passage: "passage_example", kb: "kb_example", doc: "doc_example", title: "title_example", page: 123, label: "label_example", section: "section_example", cite: "cite_example", url: "url_example", k: "k_example", past: false, form: "form_example", table: KbCellCite(id: "id_example", caption: "caption_example", how: "how_example", sure: false, why: ["why_example"], page: 123, box: [123], of: [123], part: [123], cell: KbTableCell(r: 123, c: 123, rs: 123, cs: 123, text: "text_example", _in: 123, box: [123]), row: ["row_example"], column: ["column_example"], notes: [KbTableNote(mark: "mark_example", text: "text_example", _true: "_true_example", states: false, page: 123, box: [123])], _true: ["TODO"]), cover: 123), doubt: "doubt_example", via: KbExtractValue_via(ref: "ref_example", from: "from_example"), confirmed: false, why: "why_example", _is: "_is_example")], rules: [nil], rejected: [nil], passages: [nil], error: "error_example", sameAs: "sameAs_example", needs: [KbNeed(ref: "ref_example", kind: "kind_example", number: "number_example", key: "key_example", document: false, from: "from_example", why: "why_example", fields: ["fields_example"])], cases: [KbExtractResult_cases_inner(_case: "_case_example", state: "state_example", passages: ["passages_example"])], more: false, trace: KbExtractResult_trace(queries: ["queries_example"], read: ["read_example"], rounds: 123, seeks: ["TODO"], follows: ["TODO"], calls: 123, searchMs: 123, modelMs: 123, lost: "lost_example"))], before: KbScore(rows: [KbScore_rows_inner(id: "id_example", result: "result_example", missing: ["TODO"], wrong: [123])], report: "TODO", change: "TODO")) // KbScoreRequest | 

// Score an extraction against known answers, and name the stage that lost each one.
KnowledgeAPI.knowledgeScore(id: id, kbScoreRequest: kbScoreRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbScoreRequest** | [**KbScoreRequest**](KbScoreRequest.md) |  | 

### Return type

[**KbScore**](KbScore.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSearch**
```swift
    open class func knowledgeSearch(id: String, kbSearchRequest: KbSearchRequest, completion: @escaping (_ data: KbSearchResponse?, _ error: Error?) -> Void)
```

The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.

The words in up to four query shapes (BM25), the meaning when the base has vectors (the query embedded by the same model), the graph's one-hop expansion of the best hits (a passage sharing a name or a section with a hit, and `via` says which), and the notes as their own lane — fused by Reciprocal Rank Fusion with the graph at half weight, then the gateway's reranker fused in (never substituted). Each result carries `lanes` (which found it), `scores` (each lane's own, comparable within one query) and `cite` as the model is told to write it (`[report.pdf p.12]`). `docs` scopes to documents; `queries` adds the caller's own phrasings.  The best passages cannot answer \"how many\" or \"list all\": `count` reads EVERY passage for the words given and says how often each stands, on which pages and in which forms. `unread` names the pages that are pictures nobody has read (`knowledge.pictures` reads them), so what a search could not see is never taken for what is not there. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbSearchRequest = KbSearchRequest(query: "query_example", limit: 123, hops: 123, docs: ["docs_example"], queries: ["queries_example"], about: ["about_example"], rerank: false, tables: false, count: ["count_example"], budgetMs: 123, filters: KbFilters(pages: [123], label: "label_example", section: "section_example", form: "form_example", types: ["types_example"], docs: ["docs_example"], notDocs: ["notDocs_example"], tags: ["tags_example"], notTags: ["notTags_example"], policy: "policy_example", asOf: Date(), versions: "versions_example"), prefer: [KbPreferGroup(tags: ["tags_example"], always: false)], exclude: ["exclude_example"]) // KbSearchRequest | 

// The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.
KnowledgeAPI.knowledgeSearch(id: id, kbSearchRequest: kbSearchRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbSearchRequest** | [**KbSearchRequest**](KbSearchRequest.md) |  | 

### Return type

[**KbSearchResponse**](KbSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSetAccess**
```swift
    open class func knowledgeSetAccess(id: String, kbAccessRequest: KbAccessRequest, completion: @escaping (_ data: KbAccessResponse?, _ error: Error?) -> Void)
```

Grant a base to every agent or to the ones named — the owner's act.

Grants (docs/knowledge-base.md §3, \"knowledge is granted like skills\"): a caller with the token or the extension's origin is the owner and reaches every base; any other caller names itself (`X-ChatPanel-Agent: claude`, or `?agent=`) — the gateway's own MCP server sends the connected client's name — and reaches the bases whose `access.agents` is `all` (the default) or names it. `GET /v1/kb` lists only those; a base not granted reads as 404 to that caller. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbAccessRequest = KbAccessRequest(agents: KbAccessRequest_agents()) // KbAccessRequest | 

// Grant a base to every agent or to the ones named — the owner's act.
KnowledgeAPI.knowledgeSetAccess(id: id, kbAccessRequest: kbAccessRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbAccessRequest** | [**KbAccessRequest**](KbAccessRequest.md) |  | 

### Return type

[**KbAccessResponse**](KbAccessResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSetCatalog**
```swift
    open class func knowledgeSetCatalog(id: String, kbCatalog: KbCatalog, completion: @escaping (_ data: KbCatalogResponse?, _ error: Error?) -> Void)
```

Keep a field catalog with the base; an empty object clears it.

Write once what the documents are read for. `knowledge.extract` then needs no field list: it picks from the catalog by `groups`, `roles`, `core` or `only`. A search whose question names a field is searched in the words documents use for it too. `guide` is how to read, in plain words - a skill's instructions - for the whole catalog, a group or one field. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbCatalog = KbCatalog(id: "id_example", version: "version_example", title: "title_example", guide: "guide_example", groups: [KbCatalogGroup(id: "id_example", title: "title_example", role: "role_example", roleTitle: "roleTitle_example", guide: "guide_example")], fields: [KbCatalogField(id: "id_example", title: "title_example", meaning: "meaning_example", group: "group_example", type: "type_example", unit: "unit_example", values: [KbCatalogField_values_inner(value: "value_example", meaning: "meaning_example")], means: "TODO", many: false, min: 123, max: 123, core: false, terms: ["terms_example"], avoid: ["avoid_example"], headings: ["headings_example"], guide: "guide_example", sameAs: "sameAs_example")]) // KbCatalog | 

// Keep a field catalog with the base; an empty object clears it.
KnowledgeAPI.knowledgeSetCatalog(id: id, kbCatalog: kbCatalog) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbCatalog** | [**KbCatalog**](KbCatalog.md) |  | 

### Return type

[**KbCatalogResponse**](KbCatalogResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSetInstructions**
```swift
    open class func knowledgeSetInstructions(id: String, kbInstructionsRequest: KbInstructionsRequest, completion: @escaping (_ data: KbInstructionsResponse?, _ error: Error?) -> Void)
```

Set a base's instructions — the administrator's act (this gateway's token).

Either part may be sent alone: `text` ('' clears it, at most 4000 characters) and `personal` (`allow`, the default, or `off` — a person's own instructions are then not sent with this base). A member of a hosted gateway cannot change them. A team base copied from its bucket answers 409 `read_only`: its builder sets them. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbInstructionsRequest = KbInstructionsRequest(text: "text_example", personal: "personal_example") // KbInstructionsRequest | 

// Set a base's instructions — the administrator's act (this gateway's token).
KnowledgeAPI.knowledgeSetInstructions(id: id, kbInstructionsRequest: kbInstructionsRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbInstructionsRequest** | [**KbInstructionsRequest**](KbInstructionsRequest.md) |  | 

### Return type

[**KbInstructionsResponse**](KbInstructionsResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSetPolicy**
```swift
    open class func knowledgeSetPolicy(id: String, kbPolicy: KbPolicy, completion: @escaping (_ data: KbPolicyResponse?, _ error: Error?) -> Void)
```

Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbPolicy = KbPolicy(tags: ["tags_example"], notTags: ["notTags_example"], docs: ["docs_example"], notDocs: ["notDocs_example"], prefer: [KbPreferGroup(tags: ["tags_example"], always: false)]) // KbPolicy | 

// Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.
KnowledgeAPI.knowledgeSetPolicy(id: id, kbPolicy: kbPolicy) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbPolicy** | [**KbPolicy**](KbPolicy.md) |  | 

### Return type

[**KbPolicyResponse**](KbPolicyResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSetSight**
```swift
    open class func knowledgeSetSight(id: String, kbSight: KbSight, completion: @escaping (_ data: KbSightResponse?, _ error: Error?) -> Void)
```

Name the model that looks at a base's pages.

`auto`, the default, is a model on this machine that sees, shown doubtful tables only. A model named by its id is shown the base's scanned pages too (`offPicture`), and writes them out whole; what the gateway's own OCR read is held against it. A page cannot be redacted: a model that runs outside this machine and network is refused (400 `leaves_machine`) unless `cloud` is true, and the word holds for this base alone. `off` shows them to nobody. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let kbSight = KbSight(model: "model_example", cloud: false) // KbSight | 

// Name the model that looks at a base's pages.
KnowledgeAPI.knowledgeSetSight(id: id, kbSight: kbSight) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **kbSight** | [**KbSight**](KbSight.md) |  | 

### Return type

[**KbSightResponse**](KbSightResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSight**
```swift
    open class func knowledgeSight(id: String, completion: @escaping (_ data: KbSightResponse?, _ error: Error?) -> Void)
```

Which model looks at a base's pages, and how many still wait for it.

A PDF's pages with a table the reader is not sure of (`doubts` on a document) are shown to a model that sees, in the background, and read again with both readings. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.

// Which model looks at a base's pages, and how many still wait for it.
KnowledgeAPI.knowledgeSight(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 

### Return type

[**KbSightResponse**](KbSightResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeStatus**
```swift
    open class func knowledgeStatus(id: String, completion: @escaping (_ data: KbStatusResponse?, _ error: Error?) -> Void)
```

What a base holds — its documents, passages, notes, vectors, entities and connections.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.

// What a base holds — its documents, passages, notes, vectors, entities and connections.
KnowledgeAPI.knowledgeStatus(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 

### Return type

[**KbStatusResponse**](KbStatusResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeSync**
```swift
    open class func knowledgeSync(id: String, knowledgeSyncRequest: KnowledgeSyncRequest, completion: @escaping (_ data: KnowledgeSync200Response?, _ error: Error?) -> Void)
```

Keep a folder in a base — read only what is new or changed, drop what is gone.

A folder becomes a SOURCE of its base (events kb-folder-sync.js). The first sync makes the base when it does not exist (named after the folder) and reads every file once; each later sync lists the folder — sizes and times, nothing opened — and reads only new and changed files, a changed file REPLACING its document (its id is fixed by its path), a deleted one leaving the base. The walk refuses what a first add refuses: credential stores named as withheld, links out of the folder, the size and count limits. A path is a read on this machine, so this is the owner's only. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id — a client keys a folder's base by its path (events chat-folders.js folderKbId).
let knowledgeSyncRequest = knowledge_sync_request(path: "path_example", include: ["include_example"], name: "name_example") // KnowledgeSyncRequest | 

// Keep a folder in a base — read only what is new or changed, drop what is gone.
KnowledgeAPI.knowledgeSync(id: id, knowledgeSyncRequest: knowledgeSyncRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id — a client keys a folder&#39;s base by its path (events chat-folders.js folderKbId). | 
 **knowledgeSyncRequest** | [**KnowledgeSyncRequest**](KnowledgeSyncRequest.md) |  | 

### Return type

[**KnowledgeSync200Response**](KnowledgeSync200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeVersions**
```swift
    open class func knowledgeVersions(id: String, asOf: Date? = nil, completion: @escaping (_ data: KbVersions?, _ error: Error?) -> Void)
```

The documents that are published again and again, each with its versions and which one holds.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let asOf = Date() // Date | The day asked about; today without it. (optional)

// The documents that are published again and again, each with its versions and which one holds.
KnowledgeAPI.knowledgeVersions(id: id, asOf: asOf) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **asOf** | **Date** | The day asked about; today without it. | [optional] 

### Return type

[**KbVersions**](KbVersions.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **knowledgeWholeGraph**
```swift
    open class func knowledgeWholeGraph(id: String, limit: Int? = nil, completion: @escaping (_ data: KbWholeGraph?, _ error: Error?) -> Void)
```

The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.

The Library (`chap-library`, gateway 0.184.0) answers with everything it holds: the names its videos and the person's meetings, notes and chats share, and each of those things as an `items` row `near` the names it says. The person's records are there only for a caller who may read `/v1/history`; anyone else gets the videos. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The base id.
let limit = 987 // Int | How many entities (by mention weight). (optional) (default to 60)

// The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.
KnowledgeAPI.knowledgeWholeGraph(id: id, limit: limit) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The base id. | 
 **limit** | **Int** | How many entities (by mention weight). | [optional] [default to 60]

### Return type

[**KbWholeGraph**](KbWholeGraph.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

