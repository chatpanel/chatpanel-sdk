# \KnowledgeApi

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**knowledge_access**](KnowledgeApi.md#knowledge_access) | **GET** /v1/kb/{id}/access | Who may use a base — every agent, or the ones named.
[**knowledge_add**](KnowledgeApi.md#knowledge_add) | **POST** /v1/kb/{id}/documents | Add a document — bytes, a path on this machine, a URL, or text — and index it.
[**knowledge_catalog**](KnowledgeApi.md#knowledge_catalog) | **GET** /v1/kb/{id}/catalog | The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.
[**knowledge_changes**](KnowledgeApi.md#knowledge_changes) | **POST** /v1/kb/{id}/changes | What is new in a base since a day — the statements that changed — and which fields to ask again.
[**knowledge_create**](KnowledgeApi.md#knowledge_create) | **POST** /v1/kb | Create a knowledge base (or return the one with that id).
[**knowledge_delete**](KnowledgeApi.md#knowledge_delete) | **DELETE** /v1/kb/{id} | Delete a base and its folder.
[**knowledge_documents**](KnowledgeApi.md#knowledge_documents) | **GET** /v1/kb/{id}/documents | The documents in a base.
[**knowledge_embed**](KnowledgeApi.md#knowledge_embed) | **POST** /v1/kb/{id}/embed | Embed every passage that has no vector yet, and say where the embedder stands.
[**knowledge_extract**](KnowledgeApi.md#knowledge_extract) | **POST** /v1/kb/{id}/extract | A JSON Schema filled from a base — every value with the words that state it and where they are.
[**knowledge_graph**](KnowledgeApi.md#knowledge_graph) | **POST** /v1/kb/{id}/graph | Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward `query`), its neighbours up to `hops` away — or the path between two.
[**knowledge_instructions**](KnowledgeApi.md#knowledge_instructions) | **GET** /v1/kb/{id}/instructions | How a model should answer from a base — its administrator's instructions, or null.
[**knowledge_items**](KnowledgeApi.md#knowledge_items) | **GET** /v1/kb/{id}/items | Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.
[**knowledge_list**](KnowledgeApi.md#knowledge_list) | **GET** /v1/kb | The knowledge bases on this machine.
[**knowledge_mark**](KnowledgeApi.md#knowledge_mark) | **POST** /v1/kb/{id}/marks | Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.
[**knowledge_note**](KnowledgeApi.md#knowledge_note) | **POST** /v1/kb/{id}/notes | File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.
[**knowledge_note_status**](KnowledgeApi.md#knowledge_note_status) | **POST** /v1/kb/{id}/notes/{note} | Accept a proposed note, withdraw it to proposed, or remove it.
[**knowledge_notes**](KnowledgeApi.md#knowledge_notes) | **GET** /v1/kb/{id}/notes | The notes filed into a base.
[**knowledge_outline**](KnowledgeApi.md#knowledge_outline) | **GET** /v1/kb/{id}/outline | The table of contents a document's headings imply — every section once, with where it starts.
[**knowledge_page**](KnowledgeApi.md#knowledge_page) | **GET** /v1/kb/{id}/documents/{doc} | One page of a document, from the index.
[**knowledge_pages**](KnowledgeApi.md#knowledge_pages) | **GET** /v1/kb/{id}/pages | One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.
[**knowledge_passage**](KnowledgeApi.md#knowledge_passage) | **GET** /v1/kb/{id}/passages/{passage} | One passage by id, with its citation.
[**knowledge_pictures**](KnowledgeApi.md#knowledge_pictures) | **POST** /v1/kb/{id}/pictures | The pictures in a base's PDFs read by a model that sees, checked and added to what a search finds.
[**knowledge_policy**](KnowledgeApi.md#knowledge_policy) | **GET** /v1/kb/{id}/policy | Which documents this base is read from, and the order of authority among them.
[**knowledge_remove_document**](KnowledgeApi.md#knowledge_remove_document) | **DELETE** /v1/kb/{id}/documents/{doc} | Remove a document, its passages and vectors (notes keep their text and lose the cite).
[**knowledge_rename**](KnowledgeApi.md#knowledge_rename) | **POST** /v1/kb/{id}/name | Rename a base — the owner's act (this gateway's token).
[**knowledge_report**](KnowledgeApi.md#knowledge_report) | **GET** /v1/kb/{id}/report | The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.
[**knowledge_research**](KnowledgeApi.md#knowledge_research) | **POST** /v1/kb/{id}/research | The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.
[**knowledge_reveal**](KnowledgeApi.md#knowledge_reveal) | **POST** /v1/kb/{id}/reveal | Show a document, a kept folder or the base's own folder in the file manager of the computer the gateway runs on.
[**knowledge_score**](KnowledgeApi.md#knowledge_score) | **POST** /v1/kb/{id}/score | Score an extraction against known answers, and name the stage that lost each one.
[**knowledge_search**](KnowledgeApi.md#knowledge_search) | **POST** /v1/kb/{id}/search | The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.
[**knowledge_set_access**](KnowledgeApi.md#knowledge_set_access) | **POST** /v1/kb/{id}/access | Grant a base to every agent or to the ones named — the owner's act.
[**knowledge_set_catalog**](KnowledgeApi.md#knowledge_set_catalog) | **POST** /v1/kb/{id}/catalog | Keep a field catalog with the base; an empty object clears it.
[**knowledge_set_instructions**](KnowledgeApi.md#knowledge_set_instructions) | **POST** /v1/kb/{id}/instructions | Set a base's instructions — the administrator's act (this gateway's token).
[**knowledge_set_policy**](KnowledgeApi.md#knowledge_set_policy) | **POST** /v1/kb/{id}/policy | Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.
[**knowledge_set_sight**](KnowledgeApi.md#knowledge_set_sight) | **POST** /v1/kb/{id}/sight | Name the model that looks at a base's pages.
[**knowledge_sight**](KnowledgeApi.md#knowledge_sight) | **GET** /v1/kb/{id}/sight | Which model looks at a base's pages, and how many still wait for it.
[**knowledge_status**](KnowledgeApi.md#knowledge_status) | **GET** /v1/kb/{id} | What a base holds — its documents, passages, notes, vectors, entities and connections.
[**knowledge_sync**](KnowledgeApi.md#knowledge_sync) | **POST** /v1/kb/{id}/sync | Keep a folder in a base — read only what is new or changed, drop what is gone.
[**knowledge_versions**](KnowledgeApi.md#knowledge_versions) | **GET** /v1/kb/{id}/versions | The documents that are published again and again, each with its versions and which one holds.
[**knowledge_whole_graph**](KnowledgeApi.md#knowledge_whole_graph) | **GET** /v1/kb/{id}/graph | The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.



## knowledge_access

> models::KbAccessResponse knowledge_access(id)
Who may use a base — every agent, or the ones named.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |

### Return type

[**models::KbAccessResponse**](KbAccessResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_add

> models::KbAddResponse knowledge_add(id, kb_add_request)
Add a document — bytes, a path on this machine, a URL, or text — and index it.

One of four sources: `name` + `data` (the file, base64, up to 64 MB — a PDF, DOCX, XLSX, PPTX, ODF, Markdown or text, parsed in the extract worker); `path` (a file or folder on this machine, walked with the same refusals the `files` tool applies — credential stores withheld and named, `node_modules` and hidden folders skipped, documents up to 64 MB; TOKEN-GATED: a path is a read on the machine, so it is 403 to a caller without the token or the extension origin); `url` (a public page through the `read` capability); `text`. A VIDEO OR AUDIO FILE, by `path` or by `url`, is added as what it says (gateway 0.184.0+): its captions when its site has them, else its sound through this gateway's speech-to-text. That can take minutes: past `waitMs` the answer is 202 with how far it is, the document joins the base when it is done, and the same request again asks after the same job. The same bytes added again REPLACE the document. Passages are chunked by the document's own headings with page citations, indexed by words and in the graph, and embedded when the embedder's model is on disk (`embedded` says how many); the report is rewritten. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_add_request** | [**KbAddRequest**](KbAddRequest.md) |  | [required] |

### Return type

[**models::KbAddResponse**](KbAddResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_catalog

> models::KbCatalogResponse knowledge_catalog(id)
The facts this base is read for - its fields, the words documents use for each, what each is mistaken for.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |

### Return type

[**models::KbCatalogResponse**](KbCatalogResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_changes

> models::KbChanges knowledge_changes(id, kb_changes_request)
What is new in a base since a day — the statements that changed — and which fields to ask again.

Compared by code, no model: each document added `since` against the version before it (reworded statements with the numbers that moved, new ones, gone ones). With the schema as it is now and the last run (`before`), `plan` names the fields to ask again and why — a new field, one asked differently, one whose source no longer holds, one the new text speaks of — and those to keep; `schema` compares the two schemas. With `answers`, a new run, it also says what the two runs disagree on. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_changes_request** | [**KbChangesRequest**](KbChangesRequest.md) |  | [required] |

### Return type

[**models::KbChanges**](KbChanges.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_create

> models::KbStatusResponse knowledge_create(kb_create_request)
Create a knowledge base (or return the one with that id).

A base is a folder under `~/.chatpanel/kb/<id>/` (manifest, passages, notes, vectors, a Markdown report) — a projection over the documents added to it, rebuildable from them. `embed: off` keeps it on words and the graph only. 201 when created, 200 with `existed` when the id was already there. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**kb_create_request** | [**KbCreateRequest**](KbCreateRequest.md) |  | [required] |

### Return type

[**models::KbStatusResponse**](KbStatusResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_delete

> models::KbOkResponse knowledge_delete(id)
Delete a base and its folder.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |

### Return type

[**models::KbOkResponse**](KbOkResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_documents

> models::KbDocuments knowledge_documents(id)
The documents in a base.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |

### Return type

[**models::KbDocuments**](KbDocuments.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_embed

> models::KbEmbedResponse knowledge_embed(id, body)
Embed every passage that has no vector yet, and say where the embedder stands.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**body** | Option<**serde_json::Value**> |  |  |

### Return type

[**models::KbEmbedResponse**](KbEmbedResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_extract

> models::KbExtractResponse knowledge_extract(id, kb_extract_request)
A JSON Schema filled from a base — every value with the words that state it and where they are.

Each field of the schema is searched, read by `model` (TOKEN-GATED: the reading runs on this gateway's own chat route) and checked in code: the quote is in the passage it cites, the value is in the quote, its type, choices and bounds hold, and the words are not struck or repealed. A second look then asks whether the quote is about the field at all. What fails comes back in `rejected` with the reason. Every field ends in one `state`; a field the documents do not answer is `not_stated`, never a guess, and two values for one case are a `conflict`, both returned. A quote that stands is evidence, not proof: check what matters. A number the documents state as a rule in words (\"85% of the base\", \"the average of its neighbours\") is never put among the values: it comes back in `rules`, cited the same way (gateway 0.261.0+). Asked for a case (a district, a plan, a model), the parts of the documents written for others only are set aside first and named in `reach`; a value that holds on a condition says it in `when` (0.262.0+). A field nothing answered is looked for again where the model points (`seek`); `more: true` says its passages ran out while they were still giving values. With no `model` the answer is the map — the passages where each field is answered, no model called. One call takes 60 fields and about four minutes; `next` names the rest, for `only`. With `stream: true` (gateway 0.210.0+) the answer is `text/event-stream`: a `step` frame as each stage of a field begins and ends, a `field` frame when one is done, then `done` with the report. An older gateway ignores `stream` and answers with JSON, so check its version first. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_extract_request** | [**KbExtractRequest**](KbExtractRequest.md) |  | [required] |

### Return type

[**models::KbExtractResponse**](KbExtractResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, text/event-stream

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_graph

> models::KbGraphResponse knowledge_graph(id, kb_graph_request)
Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward `query`), its neighbours up to `hops` away — or the path between two.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_graph_request** | [**KbGraphRequest**](KbGraphRequest.md) |  | [required] |

### Return type

[**models::KbGraphResponse**](KbGraphResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_instructions

> models::KbInstructionsResponse knowledge_instructions(id)
How a model should answer from a base — its administrator's instructions, or null.

Anyone the base is granted to reads them; they also come with the base's status (`kb.instructions`) and every search answer (`instructions`), so a client that only attaches the base gets them. A person's own instructions for a base live in their settings (`ui.kbPrompts`) and are layered after these, unless `personal` is `off`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |

### Return type

[**models::KbInstructionsResponse**](KbInstructionsResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_items

> models::KbItems knowledge_items(id, kind, q, offset, limit)
Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.

The person's meetings, notes and chats are listed only for a caller who may read `/v1/history`; anyone else gets the videos. Open one with `GET /v1/kb/{id}/documents/{doc}` and its id. Another base answers 404: its documents are in `GET /v1/kb/{id}`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The Library, `chap-library`. | [required] |
**kind** | Option<**String**> | One kind; every kind when omitted. |  |
**q** | Option<**String**> | Words the title has. |  |
**offset** | Option<**i32**> | Where to start. |  |[default to 0]
**limit** | Option<**i32**> | How many. |  |[default to 100]

### Return type

[**models::KbItems**](KbItems.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_list

> models::KbList knowledge_list(view)
The knowledge bases on this machine.

Each base with its id, name, document count, vector count and model. Loads no passages. `view=card` (gateway 0.147.0) answers `cards` instead — every base's library card in one answer (counts, type mix, the largest sections, health, a team base's revision and where its bucket is) — and, for the owner, `remote`: the bases of the other gateways configured as context providers, each group tagged with its gateway. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**view** | Option<**String**> | `card` — the library view (gateway 0.147.0). |  |

### Return type

[**models::KbList**](KbList.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_mark

> models::KbMarksResponse knowledge_mark(id, kb_marks_request)
Say what documents are - their tags, the days they hold and what that rests on, that one is only proposed, or excluded.

Many at once; all are checked before any is written. A key given as `null` is cleared. A document's `standing` says what follows from it: an excluded document is never read, a proposed one holds on no day. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_marks_request** | [**KbMarksRequest**](KbMarksRequest.md) |  | [required] |

### Return type

[**models::KbMarksResponse**](KbMarksResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_note

> models::KbNoteResponse knowledge_note(id, kb_note_request)
File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.

How a base improves over time. A note is indexed and searched as its own lane and shown with its status; `status: accepted` is honoured only from a caller with the token (the person, or a client acting for them) — any other caller's note is filed as `proposed`. Unknown cites are dropped. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_note_request** | [**KbNoteRequest**](KbNoteRequest.md) |  | [required] |

### Return type

[**models::KbNoteResponse**](KbNoteResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_note_status

> models::KbNoteResponse knowledge_note_status(id, note, kb_note_status_request)
Accept a proposed note, withdraw it to proposed, or remove it.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**note** | **String** | The note id. | [required] |
**kb_note_status_request** | [**KbNoteStatusRequest**](KbNoteStatusRequest.md) |  | [required] |

### Return type

[**models::KbNoteResponse**](KbNoteResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_notes

> models::KbNotes knowledge_notes(id)
The notes filed into a base.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |

### Return type

[**models::KbNotes**](KbNotes.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_outline

> models::KbOutline knowledge_outline(id, doc)
The table of contents a document's headings imply — every section once, with where it starts.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**doc** | Option<**String**> | One document; omit for all. |  |

### Return type

[**models::KbOutline**](KbOutline.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_page

> models::KbPage knowledge_page(id, doc, page)
One page of a document, from the index.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**doc** | **String** | The document id. | [required] |
**page** | Option<**i32**> | The page to read. |  |[default to 1]

### Return type

[**models::KbPage**](KbPage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_pages

> models::KbPageStrip knowledge_pages(id, doc)
One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**doc** | Option<**String**> | The document; the first one when omitted. |  |

### Return type

[**models::KbPageStrip**](KbPageStrip.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_passage

> models::KbPassage knowledge_passage(id, passage)
One passage by id, with its citation.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**passage** | **String** | A passage id (`<doc>#<n>`) or a note id (`note:<id>`). | [required] |

### Return type

[**models::KbPassage**](KbPassage.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_pictures

> models::KbPicturesResponse knowledge_pictures(id, kb_pictures_request)
The pictures in a base's PDFs read by a model that sees, checked and added to what a search finds.

Scans, figures, drawings and maps hold what the text layer does not. Each page with one is shown to `model`: it copies out the writing, then says what a map or a drawing shows; a number that is in neither the copy nor the page's text is dropped. What is made is indexed as passages of form `picture`, and a page crossed out is marked repealed. TOKEN-GATED. A picture cannot be redacted, so a model that is not on this machine or this network is refused unless `cloud: true`. A call works for its share of time and says how many are `left`; ask again until that is 0. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_pictures_request** | [**KbPicturesRequest**](KbPicturesRequest.md) |  | [required] |

### Return type

[**models::KbPicturesResponse**](KbPicturesResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_policy

> models::KbPolicyResponse knowledge_policy(id)
Which documents this base is read from, and the order of authority among them.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |

### Return type

[**models::KbPolicyResponse**](KbPolicyResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_remove_document

> models::KbStatusResponse knowledge_remove_document(id, doc)
Remove a document, its passages and vectors (notes keep their text and lose the cite).

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**doc** | **String** | The document id. | [required] |

### Return type

[**models::KbStatusResponse**](KbStatusResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_rename

> models::KbStatusResponse knowledge_rename(id, knowledge_rename_request)
Rename a base — the owner's act (this gateway's token).

The name is what a person calls the base (`@name` in a chat); a base made from an uploaded file starts with the file's name. Whitespace is collapsed; 1–120 characters. The id never changes, so binders, chats and agent grants keep pointing at the base. A team base answers 409 `read_only`: its name is its bucket's. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**knowledge_rename_request** | [**KnowledgeRenameRequest**](KnowledgeRenameRequest.md) |  | [required] |

### Return type

[**models::KbStatusResponse**](KbStatusResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_report

> String knowledge_report(id)
The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |

### Return type

**String**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/markdown, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_research

> models::KbResearchResponse knowledge_research(id, kb_research_request)
The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.

The harness's loop (events kb-research.js), not a model's tool calls: a whole-document ask (\"what is this about\") reads the outline and the opening of each section; a focused one searches, reads the best passages grouped by document in page order, and — with `model` (TOKEN-GATED: the check runs on this gateway's own chat route) — asks that model once whether what was read answers it, then searches once more for what it says is missing. When the hits split evenly across documents and the question names none, the answer is `ask` (which document?) instead of a guess; call again with `answer` to go on, or `ask: false` to never pause. `attachment` is the block a client attaches before the question (`kind: prefetch`), `null` when nothing matched beyond the plain statement. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_research_request** | [**KbResearchRequest**](KbResearchRequest.md) |  | [required] |

### Return type

[**models::KbResearchResponse**](KbResearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_reveal

> models::KbRevealResponse knowledge_reveal(id, kb_reveal_request)
Show a document, a kept folder or the base's own folder in the file manager of the computer the gateway runs on.

Ids in, never a path: the gateway resolves the path from the base's own records and opens Finder / Explorer / the Linux file manager without a shell. A LOCAL action — the owner's client on this computer only (403 without the token, 501 `local_only` from a linked device or a remote gateway's members, 403 `confined` under `--confined`); a team base has nothing on disk (409 `not_on_disk`); a file moved since the last sync is 410 `gone`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_reveal_request** | Option<[**KbRevealRequest**](KbRevealRequest.md)> |  |  |

### Return type

[**models::KbRevealResponse**](KbRevealResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_score

> models::KbScore knowledge_score(id, kb_score_request)
Score an extraction against known answers, and name the stage that lost each one.

By code, no model. Each known field is `right`, `partial`, `wrong`, `missed`, `invented`, `error` or `not_run`; a value the documents state and the run did not give is followed to where it was `lost` (`search`, `read`, `propose`, `check`, `confirm`) — exactly, when the run was asked for its `steps`. With `before`, an earlier score, `change` says what was fixed and what was broken. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_score_request** | [**KbScoreRequest**](KbScoreRequest.md) |  | [required] |

### Return type

[**models::KbScore**](KbScore.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_search

> models::KbSearchResponse knowledge_search(id, kb_search_request)
The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.

The words in up to four query shapes (BM25), the meaning when the base has vectors (the query embedded by the same model), the graph's one-hop expansion of the best hits (a passage sharing a name or a section with a hit, and `via` says which), and the notes as their own lane — fused by Reciprocal Rank Fusion with the graph at half weight, then the gateway's reranker fused in (never substituted). Each result carries `lanes` (which found it), `scores` (each lane's own, comparable within one query) and `cite` as the model is told to write it (`[report.pdf p.12]`). `docs` scopes to documents; `queries` adds the caller's own phrasings.  The best passages cannot answer \"how many\" or \"list all\": `count` reads EVERY passage for the words given and says how often each stands, on which pages and in which forms. `unread` names the pages that are pictures nobody has read (`knowledge.pictures` reads them), so what a search could not see is never taken for what is not there. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_search_request** | [**KbSearchRequest**](KbSearchRequest.md) |  | [required] |

### Return type

[**models::KbSearchResponse**](KbSearchResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_set_access

> models::KbAccessResponse knowledge_set_access(id, kb_access_request)
Grant a base to every agent or to the ones named — the owner's act.

Grants (docs/knowledge-base.md §3, \"knowledge is granted like skills\"): a caller with the token or the extension's origin is the owner and reaches every base; any other caller names itself (`X-ChatPanel-Agent: claude`, or `?agent=`) — the gateway's own MCP server sends the connected client's name — and reaches the bases whose `access.agents` is `all` (the default) or names it. `GET /v1/kb` lists only those; a base not granted reads as 404 to that caller. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_access_request** | [**KbAccessRequest**](KbAccessRequest.md) |  | [required] |

### Return type

[**models::KbAccessResponse**](KbAccessResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_set_catalog

> models::KbCatalogResponse knowledge_set_catalog(id, kb_catalog)
Keep a field catalog with the base; an empty object clears it.

Write once what the documents are read for. `knowledge.extract` then needs no field list: it picks from the catalog by `groups`, `roles`, `core` or `only`. A search whose question names a field is searched in the words documents use for it too. `guide` is how to read, in plain words - a skill's instructions - for the whole catalog, a group or one field. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_catalog** | [**KbCatalog**](KbCatalog.md) |  | [required] |

### Return type

[**models::KbCatalogResponse**](KbCatalogResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_set_instructions

> models::KbInstructionsResponse knowledge_set_instructions(id, kb_instructions_request)
Set a base's instructions — the administrator's act (this gateway's token).

Either part may be sent alone: `text` ('' clears it, at most 4000 characters) and `personal` (`allow`, the default, or `off` — a person's own instructions are then not sent with this base). A member of a hosted gateway cannot change them. A team base copied from its bucket answers 409 `read_only`: its builder sets them. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_instructions_request** | [**KbInstructionsRequest**](KbInstructionsRequest.md) |  | [required] |

### Return type

[**models::KbInstructionsResponse**](KbInstructionsResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_set_policy

> models::KbPolicyResponse knowledge_set_policy(id, kb_policy)
Set which documents every search, research and extraction of this base reads, and their order of authority; an empty object clears it.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_policy** | [**KbPolicy**](KbPolicy.md) |  | [required] |

### Return type

[**models::KbPolicyResponse**](KbPolicyResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_set_sight

> models::KbSightResponse knowledge_set_sight(id, kb_sight)
Name the model that looks at a base's pages.

`auto`, the default, is a model on this machine that sees, shown doubtful tables only. A model named by its id is shown the base's scanned pages too (`offPicture`), and writes them out whole; what the gateway's own OCR read is held against it. A page cannot be redacted: a model that runs outside this machine and network is refused (400 `leaves_machine`) unless `cloud` is true, and the word holds for this base alone. `off` shows them to nobody. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**kb_sight** | [**KbSight**](KbSight.md) |  | [required] |

### Return type

[**models::KbSightResponse**](KbSightResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_sight

> models::KbSightResponse knowledge_sight(id)
Which model looks at a base's pages, and how many still wait for it.

A PDF's pages with a table the reader is not sure of (`doubts` on a document) are shown to a model that sees, in the background, and read again with both readings. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |

### Return type

[**models::KbSightResponse**](KbSightResponse.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_status

> models::KbStatusResponse knowledge_status(id)
What a base holds — its documents, passages, notes, vectors, entities and connections.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |

### Return type

[**models::KbStatusResponse**](KbStatusResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_sync

> models::KnowledgeSync200Response knowledge_sync(id, knowledge_sync_request)
Keep a folder in a base — read only what is new or changed, drop what is gone.

A folder becomes a SOURCE of its base (events kb-folder-sync.js). The first sync makes the base when it does not exist (named after the folder) and reads every file once; each later sync lists the folder — sizes and times, nothing opened — and reads only new and changed files, a changed file REPLACING its document (its id is fixed by its path), a deleted one leaving the base. The walk refuses what a first add refuses: credential stores named as withheld, links out of the folder, the size and count limits. A path is a read on this machine, so this is the owner's only. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id — a client keys a folder's base by its path (events chat-folders.js folderKbId). | [required] |
**knowledge_sync_request** | [**KnowledgeSyncRequest**](KnowledgeSyncRequest.md) |  | [required] |

### Return type

[**models::KnowledgeSync200Response**](knowledge_sync_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_versions

> models::KbVersions knowledge_versions(id, as_of)
The documents that are published again and again, each with its versions and which one holds.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**as_of** | Option<**chrono::NaiveDate**> | The day asked about; today without it. |  |

### Return type

[**models::KbVersions**](KbVersions.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## knowledge_whole_graph

> models::KbWholeGraph knowledge_whole_graph(id, limit)
The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.

The Library (`chap-library`, gateway 0.184.0) answers with everything it holds: the names its videos and the person's meetings, notes and chats share, and each of those things as an `items` row `near` the names it says. The person's records are there only for a caller who may read `/v1/history`; anyone else gets the videos. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | The base id. | [required] |
**limit** | Option<**i32**> | How many entities (by mention weight). |  |[default to 60]

### Return type

[**models::KbWholeGraph**](KbWholeGraph.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

