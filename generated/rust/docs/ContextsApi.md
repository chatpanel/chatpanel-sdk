# \ContextsApi

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**contexts_create**](ContextsApi.md#contexts_create) | **POST** /v1/contexts | Make a context.
[**contexts_edit**](ContextsApi.md#contexts_edit) | **PATCH** /v1/contexts/{contextId} | Rename a context, or change its colour, what it is about or its keywords.
[**contexts_get**](ContextsApi.md#contexts_get) | **GET** /v1/contexts/{contextId} | A context and what it holds — each item by id, kind and title, never its body.
[**contexts_items**](ContextsApi.md#contexts_items) | **POST** /v1/contexts/{contextId}/items | Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.
[**contexts_list**](ContextsApi.md#contexts_list) | **GET** /v1/contexts | The person's contexts — what their chats, notes and meetings are about — with what each holds.
[**contexts_people**](ContextsApi.md#contexts_people) | **POST** /v1/contexts/{contextId}/people | Share a context with people or groups by role, or take them off (null). Needs the manage role.
[**contexts_remove**](ContextsApi.md#contexts_remove) | **DELETE** /v1/contexts/{contextId} | Delete a context. Its chats, notes and meetings stay.
[**contexts_resources**](ContextsApi.md#contexts_resources) | **POST** /v1/contexts/{contextId}/resources | Add or take out members and refs in one typed list — the industry's `resources` (a Copilot Space's, an Anthropic session's).
[**contexts_scope**](ContextsApi.md#contexts_scope) | **GET** /v1/contexts/{contextId}/scope | What a turn inside a context searches (its item ids) and the one line it is told.
[**contexts_suggest**](ContextsApi.md#contexts_suggest) | **POST** /v1/contexts/suggest | Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.
[**contexts_turn**](ContextsApi.md#contexts_turn) | **GET** /v1/contexts/turn | What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders' instructions, the knowledge bases its refs bring, the tools it narrows to.



## contexts_create

> models::InlineObject contexts_create(context_edit)
Make a context.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**context_edit** | [**ContextEdit**](ContextEdit.md) |  | [required] |

### Return type

[**models::InlineObject**](inline_object.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contexts_edit

> models::InlineObject contexts_edit(context_id, context_edit)
Rename a context, or change its colour, what it is about or its keywords.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**context_id** | **String** |  | [required] |
**context_edit** | [**ContextEdit**](ContextEdit.md) |  | [required] |

### Return type

[**models::InlineObject**](inline_object.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contexts_get

> models::ContextsGet200Response contexts_get(context_id)
A context and what it holds — each item by id, kind and title, never its body.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**context_id** | **String** |  | [required] |

### Return type

[**models::ContextsGet200Response**](contexts_get_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contexts_items

> models::InlineObject contexts_items(context_id, contexts_items_request)
Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.

One write to the context, never to the items; each item keeps its own clock there, so two devices filing at once both count. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**context_id** | **String** |  | [required] |
**contexts_items_request** | [**ContextsItemsRequest**](ContextsItemsRequest.md) |  | [required] |

### Return type

[**models::InlineObject**](inline_object.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contexts_list

> models::ContextsList200Response contexts_list()
The person's contexts — what their chats, notes and meetings are about — with what each holds.

A context groups chats, notes and meetings across kinds (\"Product launch\", \"Kitchen remodel\"). It is a record in the library every client syncs, so one made here appears in the panel, the desktop and the phones on their next pull. Busiest first. 

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::ContextsList200Response**](contexts_list_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contexts_people

> models::InlineObject contexts_people(context_id, request_body)
Share a context with people or groups by role, or take them off (null). Needs the manage role.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**context_id** | **String** |  | [required] |
**request_body** | [**std::collections::HashMap<String, String>**](String.md) |  | [required] |

### Return type

[**models::InlineObject**](inline_object.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contexts_remove

> models::ContextsRemove200Response contexts_remove(context_id)
Delete a context. Its chats, notes and meetings stay.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**context_id** | **String** |  | [required] |

### Return type

[**models::ContextsRemove200Response**](contexts_remove_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contexts_resources

> models::InlineObject contexts_resources(context_id, contexts_resources_request)
Add or take out members and refs in one typed list — the industry's `resources` (a Copilot Space's, an Anthropic session's).

A string `chat:`/`note:`/`meeting:`/`brief:` is a member; `kb:`, `folder:`, `gw:`, `copilot-space:`, `vector-store:`, `file-search-store:`, `notebook:`, `bedrock:` or `mcp-resource:` is a ref, by reference — or `{ type, id, name, noAccess }`. Needs the edit role. Each item keeps its own clock, so two devices editing at once both count. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**context_id** | **String** |  | [required] |
**contexts_resources_request** | [**ContextsResourcesRequest**](ContextsResourcesRequest.md) |  | [required] |

### Return type

[**models::InlineObject**](inline_object.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contexts_scope

> models::ContextsScope200Response contexts_scope(context_id)
What a turn inside a context searches (its item ids) and the one line it is told.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**context_id** | **String** |  | [required] |

### Return type

[**models::ContextsScope200Response**](contexts_scope_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contexts_suggest

> models::ContextsSuggest200Response contexts_suggest(contexts_suggest_request)
Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.

By words — the item's title and text against each context's name, keywords and what it already holds. Pass an item's `id`, or a `title` and `text` for something not saved yet. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**contexts_suggest_request** | [**ContextsSuggestRequest**](ContextsSuggestRequest.md) |  | [required] |

### Return type

[**models::ContextsSuggest200Response**](contexts_suggest_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## contexts_turn

> models::ContextsTurn200Response contexts_turn(chat, named, closed)
What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders' instructions, the knowledge bases its refs bring, the tools it narrows to.

For a client that holds no records of its own (a CLI, a phone, an eval): the binders `chat` is filed in and those `named`, only the ones the caller may use. `turn` is null when the chat is in none. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**chat** | **String** | The chat's id (`chat:<id>` or the bare id). | [required] |
**named** | Option<**String**> | Binder (context) ids put on this turn, comma-separated. |  |
**closed** | Option<**String**> | Folder refs (`folder:<id>`, comma-separated) the caller cannot open on its machine — left out of `folders` and named on the line as out of reach; `*` (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking. |  |

### Return type

[**models::ContextsTurn200Response**](contexts_turn_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

