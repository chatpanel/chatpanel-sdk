# chatpanel.api.ContextsApi

## Load the API package
```dart
import 'package:chatpanel/api.dart';
```

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**contextsCreate**](ContextsApi.md#contextscreate) | **POST** /v1/contexts | Make a context.
[**contextsEdit**](ContextsApi.md#contextsedit) | **PATCH** /v1/contexts/{contextId} | Rename a context, or change its colour, what it is about or its keywords.
[**contextsGet**](ContextsApi.md#contextsget) | **GET** /v1/contexts/{contextId} | A context and what it holds — each item by id, kind and title, never its body.
[**contextsItems**](ContextsApi.md#contextsitems) | **POST** /v1/contexts/{contextId}/items | Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.
[**contextsList**](ContextsApi.md#contextslist) | **GET** /v1/contexts | The person&#39;s contexts — what their chats, notes and meetings are about — with what each holds.
[**contextsPeople**](ContextsApi.md#contextspeople) | **POST** /v1/contexts/{contextId}/people | Share a context with people or groups by role, or take them off (null). Needs the manage role.
[**contextsRemove**](ContextsApi.md#contextsremove) | **DELETE** /v1/contexts/{contextId} | Delete a context. Its chats, notes and meetings stay.
[**contextsResources**](ContextsApi.md#contextsresources) | **POST** /v1/contexts/{contextId}/resources | Add or take out members and refs in one typed list — the industry&#39;s &#x60;resources&#x60; (a Copilot Space&#39;s, an Anthropic session&#39;s).
[**contextsScope**](ContextsApi.md#contextsscope) | **GET** /v1/contexts/{contextId}/scope | What a turn inside a context searches (its item ids) and the one line it is told.
[**contextsSuggest**](ContextsApi.md#contextssuggest) | **POST** /v1/contexts/suggest | Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.
[**contextsTurn**](ContextsApi.md#contextsturn) | **GET** /v1/contexts/turn | What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders&#39; instructions, the knowledge bases its refs bring, the tools it narrows to.


# **contextsCreate**
> InlineObject contextsCreate(contextEdit)

Make a context.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextsApi();
final ContextEdit contextEdit = ; // ContextEdit | 

try {
    final response = api.contextsCreate(contextEdit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextsApi->contextsCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextEdit** | [**ContextEdit**](ContextEdit.md)|  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsEdit**
> InlineObject contextsEdit(contextId, contextEdit)

Rename a context, or change its colour, what it is about or its keywords.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextsApi();
final String contextId = contextId_example; // String | 
final ContextEdit contextEdit = ; // ContextEdit | 

try {
    final response = api.contextsEdit(contextId, contextEdit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextsApi->contextsEdit: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextId** | **String**|  | 
 **contextEdit** | [**ContextEdit**](ContextEdit.md)|  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsGet**
> ContextsGet200Response contextsGet(contextId)

A context and what it holds — each item by id, kind and title, never its body.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextsApi();
final String contextId = contextId_example; // String | 

try {
    final response = api.contextsGet(contextId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextsApi->contextsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextId** | **String**|  | 

### Return type

[**ContextsGet200Response**](ContextsGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsItems**
> InlineObject contextsItems(contextId, contextsItemsRequest)

Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.

One write to the context, never to the items; each item keeps its own clock there, so two devices filing at once both count. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextsApi();
final String contextId = contextId_example; // String | 
final ContextsItemsRequest contextsItemsRequest = ; // ContextsItemsRequest | 

try {
    final response = api.contextsItems(contextId, contextsItemsRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextsApi->contextsItems: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextId** | **String**|  | 
 **contextsItemsRequest** | [**ContextsItemsRequest**](ContextsItemsRequest.md)|  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsList**
> ContextsList200Response contextsList()

The person's contexts — what their chats, notes and meetings are about — with what each holds.

A context groups chats, notes and meetings across kinds (\"Product launch\", \"Kitchen remodel\"). It is a record in the library every client syncs, so one made here appears in the panel, the desktop and the phones on their next pull. Busiest first. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextsApi();

try {
    final response = api.contextsList();
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextsApi->contextsList: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ContextsList200Response**](ContextsList200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsPeople**
> InlineObject contextsPeople(contextId, requestBody)

Share a context with people or groups by role, or take them off (null). Needs the manage role.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextsApi();
final String contextId = contextId_example; // String | 
final BuiltMap<String, String?> requestBody = Object; // BuiltMap<String, String?> | 

try {
    final response = api.contextsPeople(contextId, requestBody);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextsApi->contextsPeople: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextId** | **String**|  | 
 **requestBody** | [**BuiltMap&lt;String, String?&gt;**](String.md)|  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsRemove**
> ContextsRemove200Response contextsRemove(contextId)

Delete a context. Its chats, notes and meetings stay.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextsApi();
final String contextId = contextId_example; // String | 

try {
    final response = api.contextsRemove(contextId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextsApi->contextsRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextId** | **String**|  | 

### Return type

[**ContextsRemove200Response**](ContextsRemove200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsResources**
> InlineObject contextsResources(contextId, contextsResourcesRequest)

Add or take out members and refs in one typed list — the industry's `resources` (a Copilot Space's, an Anthropic session's).

A string `chat:`/`note:`/`meeting:`/`brief:` is a member; `kb:`, `folder:`, `gw:`, `copilot-space:`, `vector-store:`, `file-search-store:`, `notebook:`, `bedrock:` or `mcp-resource:` is a ref, by reference — or `{ type, id, name, noAccess }`. Needs the edit role. Each item keeps its own clock, so two devices editing at once both count. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextsApi();
final String contextId = contextId_example; // String | 
final ContextsResourcesRequest contextsResourcesRequest = ; // ContextsResourcesRequest | 

try {
    final response = api.contextsResources(contextId, contextsResourcesRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextsApi->contextsResources: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextId** | **String**|  | 
 **contextsResourcesRequest** | [**ContextsResourcesRequest**](ContextsResourcesRequest.md)|  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsScope**
> ContextsScope200Response contextsScope(contextId)

What a turn inside a context searches (its item ids) and the one line it is told.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextsApi();
final String contextId = contextId_example; // String | 

try {
    final response = api.contextsScope(contextId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextsApi->contextsScope: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextId** | **String**|  | 

### Return type

[**ContextsScope200Response**](ContextsScope200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsSuggest**
> ContextsSuggest200Response contextsSuggest(contextsSuggestRequest)

Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.

By words — the item's title and text against each context's name, keywords and what it already holds. Pass an item's `id`, or a `title` and `text` for something not saved yet. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextsApi();
final ContextsSuggestRequest contextsSuggestRequest = ; // ContextsSuggestRequest | 

try {
    final response = api.contextsSuggest(contextsSuggestRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextsApi->contextsSuggest: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextsSuggestRequest** | [**ContextsSuggestRequest**](ContextsSuggestRequest.md)|  | 

### Return type

[**ContextsSuggest200Response**](ContextsSuggest200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsTurn**
> ContextsTurn200Response contextsTurn(chat, named, closed)

What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders' instructions, the knowledge bases its refs bring, the tools it narrows to.

For a client that holds no records of its own (a CLI, a phone, an eval): the binders `chat` is filed in and those `named`, only the ones the caller may use. `turn` is null when the chat is in none. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextsApi();
final String chat = chat_example; // String | The chat's id (`chat:<id>` or the bare id).
final String named = named_example; // String | Binder (context) ids put on this turn, comma-separated.
final String closed = closed_example; // String | Folder refs (`folder:<id>`, comma-separated) the caller cannot open on its machine — left out of `folders` and named on the line as out of reach; `*` (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking.

try {
    final response = api.contextsTurn(chat, named, closed);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextsApi->contextsTurn: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **chat** | **String**| The chat's id (`chat:<id>` or the bare id). | 
 **named** | **String**| Binder (context) ids put on this turn, comma-separated. | [optional] 
 **closed** | **String**| Folder refs (`folder:<id>`, comma-separated) the caller cannot open on its machine — left out of `folders` and named on the line as out of reach; `*` (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking. | [optional] 

### Return type

[**ContextsTurn200Response**](ContextsTurn200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

