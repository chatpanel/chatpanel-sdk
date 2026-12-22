# ContextsAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**contextsCreate**](ContextsAPI.md#contextscreate) | **POST** /v1/contexts | Make a context.
[**contextsEdit**](ContextsAPI.md#contextsedit) | **PATCH** /v1/contexts/{contextId} | Rename a context, or change its colour, what it is about or its keywords.
[**contextsGet**](ContextsAPI.md#contextsget) | **GET** /v1/contexts/{contextId} | A context and what it holds — each item by id, kind and title, never its body.
[**contextsItems**](ContextsAPI.md#contextsitems) | **POST** /v1/contexts/{contextId}/items | Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.
[**contextsList**](ContextsAPI.md#contextslist) | **GET** /v1/contexts | The person&#39;s contexts — what their chats, notes and meetings are about — with what each holds.
[**contextsPeople**](ContextsAPI.md#contextspeople) | **POST** /v1/contexts/{contextId}/people | Share a context with people or groups by role, or take them off (null). Needs the manage role.
[**contextsRemove**](ContextsAPI.md#contextsremove) | **DELETE** /v1/contexts/{contextId} | Delete a context. Its chats, notes and meetings stay.
[**contextsResources**](ContextsAPI.md#contextsresources) | **POST** /v1/contexts/{contextId}/resources | Add or take out members and refs in one typed list — the industry&#39;s &#x60;resources&#x60; (a Copilot Space&#39;s, an Anthropic session&#39;s).
[**contextsScope**](ContextsAPI.md#contextsscope) | **GET** /v1/contexts/{contextId}/scope | What a turn inside a context searches (its item ids) and the one line it is told.
[**contextsSuggest**](ContextsAPI.md#contextssuggest) | **POST** /v1/contexts/suggest | Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.
[**contextsTurn**](ContextsAPI.md#contextsturn) | **GET** /v1/contexts/turn | What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders&#39; instructions, the knowledge bases its refs bring, the tools it narrows to.


# **contextsCreate**
```swift
    open class func contextsCreate(contextEdit: ContextEdit, completion: @escaping (_ data: InlineObject?, _ error: Error?) -> Void)
```

Make a context.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let contextEdit = ContextEdit(name: "name_example", color: "color_example", about: "about_example", keywords: ["keywords_example"], instructions: "instructions_example", mcpServers: ["mcpServers_example"], skills: ["skills_example"], noAccess: "noAccess_example", agents: ["agents_example"]) // ContextEdit | 

// Make a context.
ContextsAPI.contextsCreate(contextEdit: contextEdit) { (response, error) in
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
 **contextEdit** | [**ContextEdit**](ContextEdit.md) |  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsEdit**
```swift
    open class func contextsEdit(contextId: String, contextEdit: ContextEdit, completion: @escaping (_ data: InlineObject?, _ error: Error?) -> Void)
```

Rename a context, or change its colour, what it is about or its keywords.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let contextId = "contextId_example" // String | 
let contextEdit = ContextEdit(name: "name_example", color: "color_example", about: "about_example", keywords: ["keywords_example"], instructions: "instructions_example", mcpServers: ["mcpServers_example"], skills: ["skills_example"], noAccess: "noAccess_example", agents: ["agents_example"]) // ContextEdit | 

// Rename a context, or change its colour, what it is about or its keywords.
ContextsAPI.contextsEdit(contextId: contextId, contextEdit: contextEdit) { (response, error) in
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
 **contextId** | **String** |  | 
 **contextEdit** | [**ContextEdit**](ContextEdit.md) |  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsGet**
```swift
    open class func contextsGet(contextId: String, completion: @escaping (_ data: ContextsGet200Response?, _ error: Error?) -> Void)
```

A context and what it holds — each item by id, kind and title, never its body.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let contextId = "contextId_example" // String | 

// A context and what it holds — each item by id, kind and title, never its body.
ContextsAPI.contextsGet(contextId: contextId) { (response, error) in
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
 **contextId** | **String** |  | 

### Return type

[**ContextsGet200Response**](ContextsGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsItems**
```swift
    open class func contextsItems(contextId: String, contextsItemsRequest: ContextsItemsRequest, completion: @escaping (_ data: InlineObject?, _ error: Error?) -> Void)
```

Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.

One write to the context, never to the items; each item keeps its own clock there, so two devices filing at once both count. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let contextId = "contextId_example" // String | 
let contextsItemsRequest = contexts_items_request(add: ["add_example"], remove: ["remove_example"]) // ContextsItemsRequest | 

// Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.
ContextsAPI.contextsItems(contextId: contextId, contextsItemsRequest: contextsItemsRequest) { (response, error) in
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
 **contextId** | **String** |  | 
 **contextsItemsRequest** | [**ContextsItemsRequest**](ContextsItemsRequest.md) |  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsList**
```swift
    open class func contextsList(completion: @escaping (_ data: ContextsList200Response?, _ error: Error?) -> Void)
```

The person's contexts — what their chats, notes and meetings are about — with what each holds.

A context groups chats, notes and meetings across kinds (\"Product launch\", \"Kitchen remodel\"). It is a record in the library every client syncs, so one made here appears in the panel, the desktop and the phones on their next pull. Busiest first. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// The person's contexts — what their chats, notes and meetings are about — with what each holds.
ContextsAPI.contextsList() { (response, error) in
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
```swift
    open class func contextsPeople(contextId: String, requestBody: [String: String?], completion: @escaping (_ data: InlineObject?, _ error: Error?) -> Void)
```

Share a context with people or groups by role, or take them off (null). Needs the manage role.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let contextId = "contextId_example" // String | 
let requestBody = "TODO" // [String: String?] | 

// Share a context with people or groups by role, or take them off (null). Needs the manage role.
ContextsAPI.contextsPeople(contextId: contextId, requestBody: requestBody) { (response, error) in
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
 **contextId** | **String** |  | 
 **requestBody** | [**[String: String?]**](String.md) |  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsRemove**
```swift
    open class func contextsRemove(contextId: String, completion: @escaping (_ data: ContextsRemove200Response?, _ error: Error?) -> Void)
```

Delete a context. Its chats, notes and meetings stay.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let contextId = "contextId_example" // String | 

// Delete a context. Its chats, notes and meetings stay.
ContextsAPI.contextsRemove(contextId: contextId) { (response, error) in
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
 **contextId** | **String** |  | 

### Return type

[**ContextsRemove200Response**](ContextsRemove200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsResources**
```swift
    open class func contextsResources(contextId: String, contextsResourcesRequest: ContextsResourcesRequest, completion: @escaping (_ data: InlineObject?, _ error: Error?) -> Void)
```

Add or take out members and refs in one typed list — the industry's `resources` (a Copilot Space's, an Anthropic session's).

A string `chat:`/`note:`/`meeting:`/`brief:` is a member; `kb:`, `folder:`, `gw:`, `copilot-space:`, `vector-store:`, `file-search-store:`, `notebook:`, `bedrock:` or `mcp-resource:` is a ref, by reference — or `{ type, id, name, noAccess }`. Needs the edit role. Each item keeps its own clock, so two devices editing at once both count. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let contextId = "contextId_example" // String | 
let contextsResourcesRequest = contexts_resources_request(add: [contexts_resources_request_add_inner(key: "key_example", type: "type_example", id: "id_example", name: "name_example", provider: "provider_example", noAccess: "noAccess_example", locked: false, at: 123)], remove: [nil]) // ContextsResourcesRequest | 

// Add or take out members and refs in one typed list — the industry's `resources` (a Copilot Space's, an Anthropic session's).
ContextsAPI.contextsResources(contextId: contextId, contextsResourcesRequest: contextsResourcesRequest) { (response, error) in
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
 **contextId** | **String** |  | 
 **contextsResourcesRequest** | [**ContextsResourcesRequest**](ContextsResourcesRequest.md) |  | 

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsScope**
```swift
    open class func contextsScope(contextId: String, completion: @escaping (_ data: ContextsScope200Response?, _ error: Error?) -> Void)
```

What a turn inside a context searches (its item ids) and the one line it is told.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let contextId = "contextId_example" // String | 

// What a turn inside a context searches (its item ids) and the one line it is told.
ContextsAPI.contextsScope(contextId: contextId) { (response, error) in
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
 **contextId** | **String** |  | 

### Return type

[**ContextsScope200Response**](ContextsScope200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsSuggest**
```swift
    open class func contextsSuggest(contextsSuggestRequest: ContextsSuggestRequest, completion: @escaping (_ data: ContextsSuggest200Response?, _ error: Error?) -> Void)
```

Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.

By words — the item's title and text against each context's name, keywords and what it already holds. Pass an item's `id`, or a `title` and `text` for something not saved yet. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let contextsSuggestRequest = contexts_suggest_request(id: "id_example", title: "title_example", text: "text_example", limit: 123) // ContextsSuggestRequest | 

// Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.
ContextsAPI.contextsSuggest(contextsSuggestRequest: contextsSuggestRequest) { (response, error) in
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
 **contextsSuggestRequest** | [**ContextsSuggestRequest**](ContextsSuggestRequest.md) |  | 

### Return type

[**ContextsSuggest200Response**](ContextsSuggest200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextsTurn**
```swift
    open class func contextsTurn(chat: String, named: String? = nil, closed: String? = nil, completion: @escaping (_ data: ContextsTurn200Response?, _ error: Error?) -> Void)
```

What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders' instructions, the knowledge bases its refs bring, the tools it narrows to.

For a client that holds no records of its own (a CLI, a phone, an eval): the binders `chat` is filed in and those `named`, only the ones the caller may use. `turn` is null when the chat is in none. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let chat = "chat_example" // String | The chat's id (`chat:<id>` or the bare id).
let named = "named_example" // String | Binder (context) ids put on this turn, comma-separated. (optional)
let closed = "closed_example" // String | Folder refs (`folder:<id>`, comma-separated) the caller cannot open on its machine — left out of `folders` and named on the line as out of reach; `*` (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking. (optional)

// What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders' instructions, the knowledge bases its refs bring, the tools it narrows to.
ContextsAPI.contextsTurn(chat: chat, named: named, closed: closed) { (response, error) in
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
 **chat** | **String** | The chat&#39;s id (&#x60;chat:&lt;id&gt;&#x60; or the bare id). | 
 **named** | **String** | Binder (context) ids put on this turn, comma-separated. | [optional] 
 **closed** | **String** | Folder refs (&#x60;folder:&lt;id&gt;&#x60;, comma-separated) the caller cannot open on its machine — left out of &#x60;folders&#x60; and named on the line as out of reach; &#x60;*&#x60; (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking. | [optional] 

### Return type

[**ContextsTurn200Response**](ContextsTurn200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

