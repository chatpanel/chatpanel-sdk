# ContextsApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**contextsCreate**](ContextsApi.md#contextsCreate) | **POST** /v1/contexts | Make a context. |
| [**contextsEdit**](ContextsApi.md#contextsEdit) | **PATCH** /v1/contexts/{contextId} | Rename a context, or change its colour, what it is about or its keywords. |
| [**contextsGet**](ContextsApi.md#contextsGet) | **GET** /v1/contexts/{contextId} | A context and what it holds — each item by id, kind and title, never its body. |
| [**contextsItems**](ContextsApi.md#contextsItems) | **POST** /v1/contexts/{contextId}/items | Put chats, notes or meetings in a context, or take them out — the items themselves are untouched. |
| [**contextsList**](ContextsApi.md#contextsList) | **GET** /v1/contexts | The person&#39;s contexts — what their chats, notes and meetings are about — with what each holds. |
| [**contextsPeople**](ContextsApi.md#contextsPeople) | **POST** /v1/contexts/{contextId}/people | Share a context with people or groups by role, or take them off (null). Needs the manage role. |
| [**contextsRemove**](ContextsApi.md#contextsRemove) | **DELETE** /v1/contexts/{contextId} | Delete a context. Its chats, notes and meetings stay. |
| [**contextsResources**](ContextsApi.md#contextsResources) | **POST** /v1/contexts/{contextId}/resources | Add or take out members and refs in one typed list — the industry&#39;s &#x60;resources&#x60; (a Copilot Space&#39;s, an Anthropic session&#39;s). |
| [**contextsScope**](ContextsApi.md#contextsScope) | **GET** /v1/contexts/{contextId}/scope | What a turn inside a context searches (its item ids) and the one line it is told. |
| [**contextsSuggest**](ContextsApi.md#contextsSuggest) | **POST** /v1/contexts/suggest | Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself. |
| [**contextsTurn**](ContextsApi.md#contextsTurn) | **GET** /v1/contexts/turn | What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders&#39; instructions, the knowledge bases its refs bring, the tools it narrows to. |


<a id="contextsCreate"></a>
# **contextsCreate**
> InlineObject contextsCreate(contextEdit)

Make a context.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextsApi()
val contextEdit : ContextEdit =  // ContextEdit | 
try {
    val result : InlineObject = apiInstance.contextsCreate(contextEdit)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextsApi#contextsCreate")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextsApi#contextsCreate")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **contextEdit** | [**ContextEdit**](ContextEdit.md)|  | |

### Return type

[**InlineObject**](InlineObject.md)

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

<a id="contextsEdit"></a>
# **contextsEdit**
> InlineObject contextsEdit(contextId, contextEdit)

Rename a context, or change its colour, what it is about or its keywords.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextsApi()
val contextId : kotlin.String = contextId_example // kotlin.String | 
val contextEdit : ContextEdit =  // ContextEdit | 
try {
    val result : InlineObject = apiInstance.contextsEdit(contextId, contextEdit)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextsApi#contextsEdit")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextsApi#contextsEdit")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **contextId** | **kotlin.String**|  | |
| **contextEdit** | [**ContextEdit**](ContextEdit.md)|  | |

### Return type

[**InlineObject**](InlineObject.md)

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

<a id="contextsGet"></a>
# **contextsGet**
> ContextsGet200Response contextsGet(contextId)

A context and what it holds — each item by id, kind and title, never its body.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextsApi()
val contextId : kotlin.String = contextId_example // kotlin.String | 
try {
    val result : ContextsGet200Response = apiInstance.contextsGet(contextId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextsApi#contextsGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextsApi#contextsGet")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **contextId** | **kotlin.String**|  | |

### Return type

[**ContextsGet200Response**](ContextsGet200Response.md)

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

<a id="contextsItems"></a>
# **contextsItems**
> InlineObject contextsItems(contextId, contextsItemsRequest)

Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.

One write to the context, never to the items; each item keeps its own clock there, so two devices filing at once both count. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextsApi()
val contextId : kotlin.String = contextId_example // kotlin.String | 
val contextsItemsRequest : ContextsItemsRequest =  // ContextsItemsRequest | 
try {
    val result : InlineObject = apiInstance.contextsItems(contextId, contextsItemsRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextsApi#contextsItems")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextsApi#contextsItems")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **contextId** | **kotlin.String**|  | |
| **contextsItemsRequest** | [**ContextsItemsRequest**](ContextsItemsRequest.md)|  | |

### Return type

[**InlineObject**](InlineObject.md)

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

<a id="contextsList"></a>
# **contextsList**
> ContextsList200Response contextsList()

The person&#39;s contexts — what their chats, notes and meetings are about — with what each holds.

A context groups chats, notes and meetings across kinds (\&quot;Product launch\&quot;, \&quot;Kitchen remodel\&quot;). It is a record in the library every client syncs, so one made here appears in the panel, the desktop and the phones on their next pull. Busiest first. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextsApi()
try {
    val result : ContextsList200Response = apiInstance.contextsList()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextsApi#contextsList")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextsApi#contextsList")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ContextsList200Response**](ContextsList200Response.md)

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

<a id="contextsPeople"></a>
# **contextsPeople**
> InlineObject contextsPeople(contextId, requestBody)

Share a context with people or groups by role, or take them off (null). Needs the manage role.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextsApi()
val contextId : kotlin.String = contextId_example // kotlin.String | 
val requestBody : kotlin.collections.Map<kotlin.String, kotlin.String?> = Object // kotlin.collections.Map<kotlin.String, kotlin.String?> | 
try {
    val result : InlineObject = apiInstance.contextsPeople(contextId, requestBody)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextsApi#contextsPeople")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextsApi#contextsPeople")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **contextId** | **kotlin.String**|  | |
| **requestBody** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.String?&gt;**](kotlin.String.md)|  | |

### Return type

[**InlineObject**](InlineObject.md)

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

<a id="contextsRemove"></a>
# **contextsRemove**
> ContextsRemove200Response contextsRemove(contextId)

Delete a context. Its chats, notes and meetings stay.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextsApi()
val contextId : kotlin.String = contextId_example // kotlin.String | 
try {
    val result : ContextsRemove200Response = apiInstance.contextsRemove(contextId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextsApi#contextsRemove")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextsApi#contextsRemove")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **contextId** | **kotlin.String**|  | |

### Return type

[**ContextsRemove200Response**](ContextsRemove200Response.md)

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

<a id="contextsResources"></a>
# **contextsResources**
> InlineObject contextsResources(contextId, contextsResourcesRequest)

Add or take out members and refs in one typed list — the industry&#39;s &#x60;resources&#x60; (a Copilot Space&#39;s, an Anthropic session&#39;s).

A string &#x60;chat:&#x60;/&#x60;note:&#x60;/&#x60;meeting:&#x60;/&#x60;brief:&#x60; is a member; &#x60;kb:&#x60;, &#x60;folder:&#x60;, &#x60;gw:&#x60;, &#x60;copilot-space:&#x60;, &#x60;vector-store:&#x60;, &#x60;file-search-store:&#x60;, &#x60;notebook:&#x60;, &#x60;bedrock:&#x60; or &#x60;mcp-resource:&#x60; is a ref, by reference — or &#x60;{ type, id, name, noAccess }&#x60;. Needs the edit role. Each item keeps its own clock, so two devices editing at once both count. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextsApi()
val contextId : kotlin.String = contextId_example // kotlin.String | 
val contextsResourcesRequest : ContextsResourcesRequest =  // ContextsResourcesRequest | 
try {
    val result : InlineObject = apiInstance.contextsResources(contextId, contextsResourcesRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextsApi#contextsResources")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextsApi#contextsResources")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **contextId** | **kotlin.String**|  | |
| **contextsResourcesRequest** | [**ContextsResourcesRequest**](ContextsResourcesRequest.md)|  | |

### Return type

[**InlineObject**](InlineObject.md)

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

<a id="contextsScope"></a>
# **contextsScope**
> ContextsScope200Response contextsScope(contextId)

What a turn inside a context searches (its item ids) and the one line it is told.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextsApi()
val contextId : kotlin.String = contextId_example // kotlin.String | 
try {
    val result : ContextsScope200Response = apiInstance.contextsScope(contextId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextsApi#contextsScope")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextsApi#contextsScope")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **contextId** | **kotlin.String**|  | |

### Return type

[**ContextsScope200Response**](ContextsScope200Response.md)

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

<a id="contextsSuggest"></a>
# **contextsSuggest**
> ContextsSuggest200Response contextsSuggest(contextsSuggestRequest)

Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.

By words — the item&#39;s title and text against each context&#39;s name, keywords and what it already holds. Pass an item&#39;s &#x60;id&#x60;, or a &#x60;title&#x60; and &#x60;text&#x60; for something not saved yet. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextsApi()
val contextsSuggestRequest : ContextsSuggestRequest =  // ContextsSuggestRequest | 
try {
    val result : ContextsSuggest200Response = apiInstance.contextsSuggest(contextsSuggestRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextsApi#contextsSuggest")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextsApi#contextsSuggest")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **contextsSuggestRequest** | [**ContextsSuggestRequest**](ContextsSuggestRequest.md)|  | |

### Return type

[**ContextsSuggest200Response**](ContextsSuggest200Response.md)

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

<a id="contextsTurn"></a>
# **contextsTurn**
> ContextsTurn200Response contextsTurn(chat, named, closed)

What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders&#39; instructions, the knowledge bases its refs bring, the tools it narrows to.

For a client that holds no records of its own (a CLI, a phone, an eval): the binders &#x60;chat&#x60; is filed in and those &#x60;named&#x60;, only the ones the caller may use. &#x60;turn&#x60; is null when the chat is in none. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextsApi()
val chat : kotlin.String = chat_example // kotlin.String | The chat's id (`chat:<id>` or the bare id).
val named : kotlin.String = named_example // kotlin.String | Binder (context) ids put on this turn, comma-separated.
val closed : kotlin.String = closed_example // kotlin.String | Folder refs (`folder:<id>`, comma-separated) the caller cannot open on its machine — left out of `folders` and named on the line as out of reach; `*` (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking.
try {
    val result : ContextsTurn200Response = apiInstance.contextsTurn(chat, named, closed)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextsApi#contextsTurn")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextsApi#contextsTurn")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **chat** | **kotlin.String**| The chat&#39;s id (&#x60;chat:&lt;id&gt;&#x60; or the bare id). | |
| **named** | **kotlin.String**| Binder (context) ids put on this turn, comma-separated. | [optional] |
| **closed** | **kotlin.String**| Folder refs (&#x60;folder:&lt;id&gt;&#x60;, comma-separated) the caller cannot open on its machine — left out of &#x60;folders&#x60; and named on the line as out of reach; &#x60;*&#x60; (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking. | [optional] |

### Return type

[**ContextsTurn200Response**](ContextsTurn200Response.md)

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

