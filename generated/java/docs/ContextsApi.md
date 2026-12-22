# ContextsApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**contextsCreate**](ContextsApi.md#contextsCreate) | **POST** /v1/contexts | Make a context. |
| [**contextsCreateWithHttpInfo**](ContextsApi.md#contextsCreateWithHttpInfo) | **POST** /v1/contexts | Make a context. |
| [**contextsEdit**](ContextsApi.md#contextsEdit) | **PATCH** /v1/contexts/{contextId} | Rename a context, or change its colour, what it is about or its keywords. |
| [**contextsEditWithHttpInfo**](ContextsApi.md#contextsEditWithHttpInfo) | **PATCH** /v1/contexts/{contextId} | Rename a context, or change its colour, what it is about or its keywords. |
| [**contextsGet**](ContextsApi.md#contextsGet) | **GET** /v1/contexts/{contextId} | A context and what it holds — each item by id, kind and title, never its body. |
| [**contextsGetWithHttpInfo**](ContextsApi.md#contextsGetWithHttpInfo) | **GET** /v1/contexts/{contextId} | A context and what it holds — each item by id, kind and title, never its body. |
| [**contextsItems**](ContextsApi.md#contextsItems) | **POST** /v1/contexts/{contextId}/items | Put chats, notes or meetings in a context, or take them out — the items themselves are untouched. |
| [**contextsItemsWithHttpInfo**](ContextsApi.md#contextsItemsWithHttpInfo) | **POST** /v1/contexts/{contextId}/items | Put chats, notes or meetings in a context, or take them out — the items themselves are untouched. |
| [**contextsList**](ContextsApi.md#contextsList) | **GET** /v1/contexts | The person&#39;s contexts — what their chats, notes and meetings are about — with what each holds. |
| [**contextsListWithHttpInfo**](ContextsApi.md#contextsListWithHttpInfo) | **GET** /v1/contexts | The person&#39;s contexts — what their chats, notes and meetings are about — with what each holds. |
| [**contextsPeople**](ContextsApi.md#contextsPeople) | **POST** /v1/contexts/{contextId}/people | Share a context with people or groups by role, or take them off (null). Needs the manage role. |
| [**contextsPeopleWithHttpInfo**](ContextsApi.md#contextsPeopleWithHttpInfo) | **POST** /v1/contexts/{contextId}/people | Share a context with people or groups by role, or take them off (null). Needs the manage role. |
| [**contextsRemove**](ContextsApi.md#contextsRemove) | **DELETE** /v1/contexts/{contextId} | Delete a context. Its chats, notes and meetings stay. |
| [**contextsRemoveWithHttpInfo**](ContextsApi.md#contextsRemoveWithHttpInfo) | **DELETE** /v1/contexts/{contextId} | Delete a context. Its chats, notes and meetings stay. |
| [**contextsResources**](ContextsApi.md#contextsResources) | **POST** /v1/contexts/{contextId}/resources | Add or take out members and refs in one typed list — the industry&#39;s &#x60;resources&#x60; (a Copilot Space&#39;s, an Anthropic session&#39;s). |
| [**contextsResourcesWithHttpInfo**](ContextsApi.md#contextsResourcesWithHttpInfo) | **POST** /v1/contexts/{contextId}/resources | Add or take out members and refs in one typed list — the industry&#39;s &#x60;resources&#x60; (a Copilot Space&#39;s, an Anthropic session&#39;s). |
| [**contextsScope**](ContextsApi.md#contextsScope) | **GET** /v1/contexts/{contextId}/scope | What a turn inside a context searches (its item ids) and the one line it is told. |
| [**contextsScopeWithHttpInfo**](ContextsApi.md#contextsScopeWithHttpInfo) | **GET** /v1/contexts/{contextId}/scope | What a turn inside a context searches (its item ids) and the one line it is told. |
| [**contextsSuggest**](ContextsApi.md#contextsSuggest) | **POST** /v1/contexts/suggest | Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself. |
| [**contextsSuggestWithHttpInfo**](ContextsApi.md#contextsSuggestWithHttpInfo) | **POST** /v1/contexts/suggest | Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself. |
| [**contextsTurn**](ContextsApi.md#contextsTurn) | **GET** /v1/contexts/turn | What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders&#39; instructions, the knowledge bases its refs bring, the tools it narrows to. |
| [**contextsTurnWithHttpInfo**](ContextsApi.md#contextsTurnWithHttpInfo) | **GET** /v1/contexts/turn | What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders&#39; instructions, the knowledge bases its refs bring, the tools it narrows to. |



## contextsCreate

> InlineObject contextsCreate(contextEdit)

Make a context.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        ContextEdit contextEdit = new ContextEdit(); // ContextEdit | 
        try {
            InlineObject result = apiInstance.contextsCreate(contextEdit);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsCreate");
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
| **contextEdit** | [**ContextEdit**](ContextEdit.md)|  | |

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

## contextsCreateWithHttpInfo

> ApiResponse<InlineObject> contextsCreateWithHttpInfo(contextEdit)

Make a context.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        ContextEdit contextEdit = new ContextEdit(); // ContextEdit | 
        try {
            ApiResponse<InlineObject> response = apiInstance.contextsCreateWithHttpInfo(contextEdit);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsCreate");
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
| **contextEdit** | [**ContextEdit**](ContextEdit.md)|  | |

### Return type

ApiResponse<[**InlineObject**](InlineObject.md)>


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


## contextsEdit

> InlineObject contextsEdit(contextId, contextEdit)

Rename a context, or change its colour, what it is about or its keywords.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        ContextEdit contextEdit = new ContextEdit(); // ContextEdit | 
        try {
            InlineObject result = apiInstance.contextsEdit(contextId, contextEdit);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsEdit");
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
| **contextId** | **String**|  | |
| **contextEdit** | [**ContextEdit**](ContextEdit.md)|  | |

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

## contextsEditWithHttpInfo

> ApiResponse<InlineObject> contextsEditWithHttpInfo(contextId, contextEdit)

Rename a context, or change its colour, what it is about or its keywords.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        ContextEdit contextEdit = new ContextEdit(); // ContextEdit | 
        try {
            ApiResponse<InlineObject> response = apiInstance.contextsEditWithHttpInfo(contextId, contextEdit);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsEdit");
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
| **contextId** | **String**|  | |
| **contextEdit** | [**ContextEdit**](ContextEdit.md)|  | |

### Return type

ApiResponse<[**InlineObject**](InlineObject.md)>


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


## contextsGet

> ContextsGet200Response contextsGet(contextId)

A context and what it holds — each item by id, kind and title, never its body.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        try {
            ContextsGet200Response result = apiInstance.contextsGet(contextId);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsGet");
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
| **contextId** | **String**|  | |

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

## contextsGetWithHttpInfo

> ApiResponse<ContextsGet200Response> contextsGetWithHttpInfo(contextId)

A context and what it holds — each item by id, kind and title, never its body.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        try {
            ApiResponse<ContextsGet200Response> response = apiInstance.contextsGetWithHttpInfo(contextId);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsGet");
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
| **contextId** | **String**|  | |

### Return type

ApiResponse<[**ContextsGet200Response**](ContextsGet200Response.md)>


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


## contextsItems

> InlineObject contextsItems(contextId, contextsItemsRequest)

Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.

One write to the context, never to the items; each item keeps its own clock there, so two devices filing at once both count. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        ContextsItemsRequest contextsItemsRequest = new ContextsItemsRequest(); // ContextsItemsRequest | 
        try {
            InlineObject result = apiInstance.contextsItems(contextId, contextsItemsRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsItems");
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
| **contextId** | **String**|  | |
| **contextsItemsRequest** | [**ContextsItemsRequest**](ContextsItemsRequest.md)|  | |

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

## contextsItemsWithHttpInfo

> ApiResponse<InlineObject> contextsItemsWithHttpInfo(contextId, contextsItemsRequest)

Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.

One write to the context, never to the items; each item keeps its own clock there, so two devices filing at once both count. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        ContextsItemsRequest contextsItemsRequest = new ContextsItemsRequest(); // ContextsItemsRequest | 
        try {
            ApiResponse<InlineObject> response = apiInstance.contextsItemsWithHttpInfo(contextId, contextsItemsRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsItems");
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
| **contextId** | **String**|  | |
| **contextsItemsRequest** | [**ContextsItemsRequest**](ContextsItemsRequest.md)|  | |

### Return type

ApiResponse<[**InlineObject**](InlineObject.md)>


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


## contextsList

> ContextsList200Response contextsList()

The person&#39;s contexts — what their chats, notes and meetings are about — with what each holds.

A context groups chats, notes and meetings across kinds (\&quot;Product launch\&quot;, \&quot;Kitchen remodel\&quot;). It is a record in the library every client syncs, so one made here appears in the panel, the desktop and the phones on their next pull. Busiest first. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        try {
            ContextsList200Response result = apiInstance.contextsList();
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsList");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Reason: " + e.getResponseBody());
            System.err.println("Response headers: " + e.getResponseHeaders());
            e.printStackTrace();
        }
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

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The contexts. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

## contextsListWithHttpInfo

> ApiResponse<ContextsList200Response> contextsListWithHttpInfo()

The person&#39;s contexts — what their chats, notes and meetings are about — with what each holds.

A context groups chats, notes and meetings across kinds (\&quot;Product launch\&quot;, \&quot;Kitchen remodel\&quot;). It is a record in the library every client syncs, so one made here appears in the panel, the desktop and the phones on their next pull. Busiest first. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        try {
            ApiResponse<ContextsList200Response> response = apiInstance.contextsListWithHttpInfo();
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsList");
            System.err.println("Status code: " + e.getCode());
            System.err.println("Response headers: " + e.getResponseHeaders());
            System.err.println("Reason: " + e.getResponseBody());
            e.printStackTrace();
        }
    }
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

ApiResponse<[**ContextsList200Response**](ContextsList200Response.md)>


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


## contextsPeople

> InlineObject contextsPeople(contextId, requestBody)

Share a context with people or groups by role, or take them off (null). Needs the manage role.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        Map<String, String> requestBody = new HashMap(); // Map<String, String> | 
        try {
            InlineObject result = apiInstance.contextsPeople(contextId, requestBody);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsPeople");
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
| **contextId** | **String**|  | |
| **requestBody** | [**Map&lt;String, String&gt;**](String.md)|  | |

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

## contextsPeopleWithHttpInfo

> ApiResponse<InlineObject> contextsPeopleWithHttpInfo(contextId, requestBody)

Share a context with people or groups by role, or take them off (null). Needs the manage role.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        Map<String, String> requestBody = new HashMap(); // Map<String, String> | 
        try {
            ApiResponse<InlineObject> response = apiInstance.contextsPeopleWithHttpInfo(contextId, requestBody);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsPeople");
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
| **contextId** | **String**|  | |
| **requestBody** | [**Map&lt;String, String&gt;**](String.md)|  | |

### Return type

ApiResponse<[**InlineObject**](InlineObject.md)>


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


## contextsRemove

> ContextsRemove200Response contextsRemove(contextId)

Delete a context. Its chats, notes and meetings stay.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        try {
            ContextsRemove200Response result = apiInstance.contextsRemove(contextId);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsRemove");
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
| **contextId** | **String**|  | |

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

## contextsRemoveWithHttpInfo

> ApiResponse<ContextsRemove200Response> contextsRemoveWithHttpInfo(contextId)

Delete a context. Its chats, notes and meetings stay.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        try {
            ApiResponse<ContextsRemove200Response> response = apiInstance.contextsRemoveWithHttpInfo(contextId);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsRemove");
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
| **contextId** | **String**|  | |

### Return type

ApiResponse<[**ContextsRemove200Response**](ContextsRemove200Response.md)>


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


## contextsResources

> InlineObject contextsResources(contextId, contextsResourcesRequest)

Add or take out members and refs in one typed list — the industry&#39;s &#x60;resources&#x60; (a Copilot Space&#39;s, an Anthropic session&#39;s).

A string &#x60;chat:&#x60;/&#x60;note:&#x60;/&#x60;meeting:&#x60;/&#x60;brief:&#x60; is a member; &#x60;kb:&#x60;, &#x60;folder:&#x60;, &#x60;gw:&#x60;, &#x60;copilot-space:&#x60;, &#x60;vector-store:&#x60;, &#x60;file-search-store:&#x60;, &#x60;notebook:&#x60;, &#x60;bedrock:&#x60; or &#x60;mcp-resource:&#x60; is a ref, by reference — or &#x60;{ type, id, name, noAccess }&#x60;. Needs the edit role. Each item keeps its own clock, so two devices editing at once both count. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        ContextsResourcesRequest contextsResourcesRequest = new ContextsResourcesRequest(); // ContextsResourcesRequest | 
        try {
            InlineObject result = apiInstance.contextsResources(contextId, contextsResourcesRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsResources");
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
| **contextId** | **String**|  | |
| **contextsResourcesRequest** | [**ContextsResourcesRequest**](ContextsResourcesRequest.md)|  | |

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

## contextsResourcesWithHttpInfo

> ApiResponse<InlineObject> contextsResourcesWithHttpInfo(contextId, contextsResourcesRequest)

Add or take out members and refs in one typed list — the industry&#39;s &#x60;resources&#x60; (a Copilot Space&#39;s, an Anthropic session&#39;s).

A string &#x60;chat:&#x60;/&#x60;note:&#x60;/&#x60;meeting:&#x60;/&#x60;brief:&#x60; is a member; &#x60;kb:&#x60;, &#x60;folder:&#x60;, &#x60;gw:&#x60;, &#x60;copilot-space:&#x60;, &#x60;vector-store:&#x60;, &#x60;file-search-store:&#x60;, &#x60;notebook:&#x60;, &#x60;bedrock:&#x60; or &#x60;mcp-resource:&#x60; is a ref, by reference — or &#x60;{ type, id, name, noAccess }&#x60;. Needs the edit role. Each item keeps its own clock, so two devices editing at once both count. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        ContextsResourcesRequest contextsResourcesRequest = new ContextsResourcesRequest(); // ContextsResourcesRequest | 
        try {
            ApiResponse<InlineObject> response = apiInstance.contextsResourcesWithHttpInfo(contextId, contextsResourcesRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsResources");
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
| **contextId** | **String**|  | |
| **contextsResourcesRequest** | [**ContextsResourcesRequest**](ContextsResourcesRequest.md)|  | |

### Return type

ApiResponse<[**InlineObject**](InlineObject.md)>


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


## contextsScope

> ContextsScope200Response contextsScope(contextId)

What a turn inside a context searches (its item ids) and the one line it is told.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        try {
            ContextsScope200Response result = apiInstance.contextsScope(contextId);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsScope");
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
| **contextId** | **String**|  | |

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

## contextsScopeWithHttpInfo

> ApiResponse<ContextsScope200Response> contextsScopeWithHttpInfo(contextId)

What a turn inside a context searches (its item ids) and the one line it is told.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String contextId = "contextId_example"; // String | 
        try {
            ApiResponse<ContextsScope200Response> response = apiInstance.contextsScopeWithHttpInfo(contextId);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsScope");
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
| **contextId** | **String**|  | |

### Return type

ApiResponse<[**ContextsScope200Response**](ContextsScope200Response.md)>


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


## contextsSuggest

> ContextsSuggest200Response contextsSuggest(contextsSuggestRequest)

Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.

By words — the item&#39;s title and text against each context&#39;s name, keywords and what it already holds. Pass an item&#39;s &#x60;id&#x60;, or a &#x60;title&#x60; and &#x60;text&#x60; for something not saved yet. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        ContextsSuggestRequest contextsSuggestRequest = new ContextsSuggestRequest(); // ContextsSuggestRequest | 
        try {
            ContextsSuggest200Response result = apiInstance.contextsSuggest(contextsSuggestRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsSuggest");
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
| **contextsSuggestRequest** | [**ContextsSuggestRequest**](ContextsSuggestRequest.md)|  | |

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

## contextsSuggestWithHttpInfo

> ApiResponse<ContextsSuggest200Response> contextsSuggestWithHttpInfo(contextsSuggestRequest)

Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.

By words — the item&#39;s title and text against each context&#39;s name, keywords and what it already holds. Pass an item&#39;s &#x60;id&#x60;, or a &#x60;title&#x60; and &#x60;text&#x60; for something not saved yet. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        ContextsSuggestRequest contextsSuggestRequest = new ContextsSuggestRequest(); // ContextsSuggestRequest | 
        try {
            ApiResponse<ContextsSuggest200Response> response = apiInstance.contextsSuggestWithHttpInfo(contextsSuggestRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsSuggest");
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
| **contextsSuggestRequest** | [**ContextsSuggestRequest**](ContextsSuggestRequest.md)|  | |

### Return type

ApiResponse<[**ContextsSuggest200Response**](ContextsSuggest200Response.md)>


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


## contextsTurn

> ContextsTurn200Response contextsTurn(chat, named, closed)

What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders&#39; instructions, the knowledge bases its refs bring, the tools it narrows to.

For a client that holds no records of its own (a CLI, a phone, an eval): the binders &#x60;chat&#x60; is filed in and those &#x60;named&#x60;, only the ones the caller may use. &#x60;turn&#x60; is null when the chat is in none. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String chat = "chat_example"; // String | The chat's id (`chat:<id>` or the bare id).
        String named = "named_example"; // String | Binder (context) ids put on this turn, comma-separated.
        String closed = "closed_example"; // String | Folder refs (`folder:<id>`, comma-separated) the caller cannot open on its machine — left out of `folders` and named on the line as out of reach; `*` (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking.
        try {
            ContextsTurn200Response result = apiInstance.contextsTurn(chat, named, closed);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsTurn");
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
| **chat** | **String**| The chat&#39;s id (&#x60;chat:&lt;id&gt;&#x60; or the bare id). | |
| **named** | **String**| Binder (context) ids put on this turn, comma-separated. | [optional] |
| **closed** | **String**| Folder refs (&#x60;folder:&lt;id&gt;&#x60;, comma-separated) the caller cannot open on its machine — left out of &#x60;folders&#x60; and named on the line as out of reach; &#x60;*&#x60; (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking. | [optional] |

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

## contextsTurnWithHttpInfo

> ApiResponse<ContextsTurn200Response> contextsTurnWithHttpInfo(chat, named, closed)

What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders&#39; instructions, the knowledge bases its refs bring, the tools it narrows to.

For a client that holds no records of its own (a CLI, a phone, an eval): the binders &#x60;chat&#x60; is filed in and those &#x60;named&#x60;, only the ones the caller may use. &#x60;turn&#x60; is null when the chat is in none. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextsApi;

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

        ContextsApi apiInstance = new ContextsApi(defaultClient);
        String chat = "chat_example"; // String | The chat's id (`chat:<id>` or the bare id).
        String named = "named_example"; // String | Binder (context) ids put on this turn, comma-separated.
        String closed = "closed_example"; // String | Folder refs (`folder:<id>`, comma-separated) the caller cannot open on its machine — left out of `folders` and named on the line as out of reach; `*` (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking.
        try {
            ApiResponse<ContextsTurn200Response> response = apiInstance.contextsTurnWithHttpInfo(chat, named, closed);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextsApi#contextsTurn");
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
| **chat** | **String**| The chat&#39;s id (&#x60;chat:&lt;id&gt;&#x60; or the bare id). | |
| **named** | **String**| Binder (context) ids put on this turn, comma-separated. | [optional] |
| **closed** | **String**| Folder refs (&#x60;folder:&lt;id&gt;&#x60;, comma-separated) the caller cannot open on its machine — left out of &#x60;folders&#x60; and named on the line as out of reach; &#x60;*&#x60; (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking. | [optional] |

### Return type

ApiResponse<[**ContextsTurn200Response**](ContextsTurn200Response.md)>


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

