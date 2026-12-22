# ChatPanel.Sdk.Api.ContextsApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**ContextsCreate**](ContextsApi.md#contextscreate) | **POST** /v1/contexts | Make a context. |
| [**ContextsEdit**](ContextsApi.md#contextsedit) | **PATCH** /v1/contexts/{contextId} | Rename a context, or change its colour, what it is about or its keywords. |
| [**ContextsGet**](ContextsApi.md#contextsget) | **GET** /v1/contexts/{contextId} | A context and what it holds — each item by id, kind and title, never its body. |
| [**ContextsItems**](ContextsApi.md#contextsitems) | **POST** /v1/contexts/{contextId}/items | Put chats, notes or meetings in a context, or take them out — the items themselves are untouched. |
| [**ContextsList**](ContextsApi.md#contextslist) | **GET** /v1/contexts | The person&#39;s contexts — what their chats, notes and meetings are about — with what each holds. |
| [**ContextsPeople**](ContextsApi.md#contextspeople) | **POST** /v1/contexts/{contextId}/people | Share a context with people or groups by role, or take them off (null). Needs the manage role. |
| [**ContextsRemove**](ContextsApi.md#contextsremove) | **DELETE** /v1/contexts/{contextId} | Delete a context. Its chats, notes and meetings stay. |
| [**ContextsResources**](ContextsApi.md#contextsresources) | **POST** /v1/contexts/{contextId}/resources | Add or take out members and refs in one typed list — the industry&#39;s &#x60;resources&#x60; (a Copilot Space&#39;s, an Anthropic session&#39;s). |
| [**ContextsScope**](ContextsApi.md#contextsscope) | **GET** /v1/contexts/{contextId}/scope | What a turn inside a context searches (its item ids) and the one line it is told. |
| [**ContextsSuggest**](ContextsApi.md#contextssuggest) | **POST** /v1/contexts/suggest | Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself. |
| [**ContextsTurn**](ContextsApi.md#contextsturn) | **GET** /v1/contexts/turn | What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders&#39; instructions, the knowledge bases its refs bring, the tools it narrows to. |

<a id="contextscreate"></a>
# **ContextsCreate**
> InlineObject ContextsCreate (ContextEdit contextEdit)

Make a context.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **contextEdit** | [**ContextEdit**](ContextEdit.md) |  |  |

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The context as it now stands. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextsedit"></a>
# **ContextsEdit**
> InlineObject ContextsEdit (string contextId, ContextEdit contextEdit)

Rename a context, or change its colour, what it is about or its keywords.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **contextId** | **string** |  |  |
| **contextEdit** | [**ContextEdit**](ContextEdit.md) |  |  |

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The context as it now stands. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextsget"></a>
# **ContextsGet**
> ContextsGet200Response ContextsGet (string contextId)

A context and what it holds — each item by id, kind and title, never its body.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **contextId** | **string** |  |  |

### Return type

[**ContextsGet200Response**](ContextsGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The context and its items, newest first. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextsitems"></a>
# **ContextsItems**
> InlineObject ContextsItems (string contextId, ContextsItemsRequest contextsItemsRequest)

Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.

One write to the context, never to the items; each item keeps its own clock there, so two devices filing at once both count. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **contextId** | **string** |  |  |
| **contextsItemsRequest** | [**ContextsItemsRequest**](ContextsItemsRequest.md) |  |  |

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The context as it now stands. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextslist"></a>
# **ContextsList**
> ContextsList200Response ContextsList ()

The person's contexts — what their chats, notes and meetings are about — with what each holds.

A context groups chats, notes and meetings across kinds (\"Product launch\", \"Kitchen remodel\"). It is a record in the library every client syncs, so one made here appears in the panel, the desktop and the phones on their next pull. Busiest first. 


### Parameters
This endpoint does not need any parameter.
### Return type

[**ContextsList200Response**](ContextsList200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The contexts. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextspeople"></a>
# **ContextsPeople**
> InlineObject ContextsPeople (string contextId, Dictionary<string, string> requestBody)

Share a context with people or groups by role, or take them off (null). Needs the manage role.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **contextId** | **string** |  |  |
| **requestBody** | [**Dictionary&lt;string, string&gt;**](string.md) |  |  |

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The context as it now stands. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextsremove"></a>
# **ContextsRemove**
> ContextsRemove200Response ContextsRemove (string contextId)

Delete a context. Its chats, notes and meetings stay.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **contextId** | **string** |  |  |

### Return type

[**ContextsRemove200Response**](ContextsRemove200Response.md)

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

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextsresources"></a>
# **ContextsResources**
> InlineObject ContextsResources (string contextId, ContextsResourcesRequest contextsResourcesRequest)

Add or take out members and refs in one typed list — the industry's `resources` (a Copilot Space's, an Anthropic session's).

A string `chat:`/`note:`/`meeting:`/`brief:` is a member; `kb:`, `folder:`, `gw:`, `copilot-space:`, `vector-store:`, `file-search-store:`, `notebook:`, `bedrock:` or `mcp-resource:` is a ref, by reference — or `{ type, id, name, noAccess }`. Needs the edit role. Each item keeps its own clock, so two devices editing at once both count. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **contextId** | **string** |  |  |
| **contextsResourcesRequest** | [**ContextsResourcesRequest**](ContextsResourcesRequest.md) |  |  |

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The context as it now stands. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextsscope"></a>
# **ContextsScope**
> ContextsScope200Response ContextsScope (string contextId)

What a turn inside a context searches (its item ids) and the one line it is told.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **contextId** | **string** |  |  |

### Return type

[**ContextsScope200Response**](ContextsScope200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The scope. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextssuggest"></a>
# **ContextsSuggest**
> ContextsSuggest200Response ContextsSuggest (ContextsSuggestRequest contextsSuggestRequest)

Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.

By words — the item's title and text against each context's name, keywords and what it already holds. Pass an item's `id`, or a `title` and `text` for something not saved yet. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **contextsSuggestRequest** | [**ContextsSuggestRequest**](ContextsSuggestRequest.md) |  |  |

### Return type

[**ContextsSuggest200Response**](ContextsSuggest200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The suggestions, best first. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextsturn"></a>
# **ContextsTurn**
> ContextsTurn200Response ContextsTurn (string chat, string named = null, string closed = null)

What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders' instructions, the knowledge bases its refs bring, the tools it narrows to.

For a client that holds no records of its own (a CLI, a phone, an eval): the binders `chat` is filed in and those `named`, only the ones the caller may use. `turn` is null when the chat is in none. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **chat** | **string** | The chat&#39;s id (&#x60;chat:&lt;id&gt;&#x60; or the bare id). |  |
| **named** | **string** | Binder (context) ids put on this turn, comma-separated. | [optional]  |
| **closed** | **string** | Folder refs (&#x60;folder:&lt;id&gt;&#x60;, comma-separated) the caller cannot open on its machine — left out of &#x60;folders&#x60; and named on the line as out of reach; &#x60;*&#x60; (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking. | [optional]  |

### Return type

[**ContextsTurn200Response**](ContextsTurn200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The turn, or null. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

