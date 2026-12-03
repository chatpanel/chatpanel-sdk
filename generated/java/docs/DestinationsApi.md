# DestinationsApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**destinationsAdd**](DestinationsApi.md#destinationsAdd) | **POST** /v1/destinations | Add one destination. A name already in use is refused (409), never overwritten. |
| [**destinationsAddWithHttpInfo**](DestinationsApi.md#destinationsAddWithHttpInfo) | **POST** /v1/destinations | Add one destination. A name already in use is refused (409), never overwritten. |
| [**destinationsDelete**](DestinationsApi.md#destinationsDelete) | **DELETE** /v1/destinations/{id} | Remove one destination. |
| [**destinationsDeleteWithHttpInfo**](DestinationsApi.md#destinationsDeleteWithHttpInfo) | **DELETE** /v1/destinations/{id} | Remove one destination. |
| [**destinationsGet**](DestinationsApi.md#destinationsGet) | **GET** /v1/destinations/{id} | One destination. Never a key. |
| [**destinationsGetWithHttpInfo**](DestinationsApi.md#destinationsGetWithHttpInfo) | **GET** /v1/destinations/{id} | One destination. Never a key. |
| [**destinationsList**](DestinationsApi.md#destinationsList) | **GET** /v1/destinations | The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key. |
| [**destinationsListWithHttpInfo**](DestinationsApi.md#destinationsListWithHttpInfo) | **GET** /v1/destinations | The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key. |
| [**destinationsUpdate**](DestinationsApi.md#destinationsUpdate) | **PUT** /v1/destinations/{id} | Change one destination; an &#x60;id&#x60; in the body different from the path renames it. |
| [**destinationsUpdateWithHttpInfo**](DestinationsApi.md#destinationsUpdateWithHttpInfo) | **PUT** /v1/destinations/{id} | Change one destination; an &#x60;id&#x60; in the body different from the path renames it. |



## destinationsAdd

> DestinationSaved destinationsAdd(destinationInput)

Add one destination. A name already in use is refused (409), never overwritten.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.DestinationsApi;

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

        DestinationsApi apiInstance = new DestinationsApi(defaultClient);
        DestinationInput destinationInput = new DestinationInput(); // DestinationInput | 
        try {
            DestinationSaved result = apiInstance.destinationsAdd(destinationInput);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling DestinationsApi#destinationsAdd");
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
| **destinationInput** | [**DestinationInput**](DestinationInput.md)|  | |

### Return type

[**DestinationSaved**](DestinationSaved.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | The destination as saved. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |

## destinationsAddWithHttpInfo

> ApiResponse<DestinationSaved> destinationsAddWithHttpInfo(destinationInput)

Add one destination. A name already in use is refused (409), never overwritten.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.DestinationsApi;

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

        DestinationsApi apiInstance = new DestinationsApi(defaultClient);
        DestinationInput destinationInput = new DestinationInput(); // DestinationInput | 
        try {
            ApiResponse<DestinationSaved> response = apiInstance.destinationsAddWithHttpInfo(destinationInput);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling DestinationsApi#destinationsAdd");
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
| **destinationInput** | [**DestinationInput**](DestinationInput.md)|  | |

### Return type

ApiResponse<[**DestinationSaved**](DestinationSaved.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | The destination as saved. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |


## destinationsDelete

> DestinationsDelete200Response destinationsDelete(id)

Remove one destination.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.DestinationsApi;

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

        DestinationsApi apiInstance = new DestinationsApi(defaultClient);
        String id = "id_example"; // String | The destination's name, URL-encoded (\"Example%20AI\").
        try {
            DestinationsDelete200Response result = apiInstance.destinationsDelete(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling DestinationsApi#destinationsDelete");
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
| **id** | **String**| The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | |

### Return type

[**DestinationsDelete200Response**](DestinationsDelete200Response.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Removed. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## destinationsDeleteWithHttpInfo

> ApiResponse<DestinationsDelete200Response> destinationsDeleteWithHttpInfo(id)

Remove one destination.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.DestinationsApi;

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

        DestinationsApi apiInstance = new DestinationsApi(defaultClient);
        String id = "id_example"; // String | The destination's name, URL-encoded (\"Example%20AI\").
        try {
            ApiResponse<DestinationsDelete200Response> response = apiInstance.destinationsDeleteWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling DestinationsApi#destinationsDelete");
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
| **id** | **String**| The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | |

### Return type

ApiResponse<[**DestinationsDelete200Response**](DestinationsDelete200Response.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Removed. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## destinationsGet

> DestinationsGet200Response destinationsGet(id)

One destination. Never a key.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.DestinationsApi;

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

        DestinationsApi apiInstance = new DestinationsApi(defaultClient);
        String id = "id_example"; // String | The destination's name, URL-encoded (\"Example%20AI\").
        try {
            DestinationsGet200Response result = apiInstance.destinationsGet(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling DestinationsApi#destinationsGet");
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
| **id** | **String**| The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | |

### Return type

[**DestinationsGet200Response**](DestinationsGet200Response.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The destination. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## destinationsGetWithHttpInfo

> ApiResponse<DestinationsGet200Response> destinationsGetWithHttpInfo(id)

One destination. Never a key.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.DestinationsApi;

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

        DestinationsApi apiInstance = new DestinationsApi(defaultClient);
        String id = "id_example"; // String | The destination's name, URL-encoded (\"Example%20AI\").
        try {
            ApiResponse<DestinationsGet200Response> response = apiInstance.destinationsGetWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling DestinationsApi#destinationsGet");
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
| **id** | **String**| The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | |

### Return type

ApiResponse<[**DestinationsGet200Response**](DestinationsGet200Response.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The destination. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## destinationsList

> DestinationList destinationsList()

The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key.

Each API destination says &#x60;hasKey&#x60; in place of its key, which is write-only. Edit them one at a time with &#x60;PUT&#x60;/&#x60;DELETE /v1/destinations/{id}&#x60; — never by replacing the whole list, so a client never deletes what another added. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.DestinationsApi;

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

        DestinationsApi apiInstance = new DestinationsApi(defaultClient);
        try {
            DestinationList result = apiInstance.destinationsList();
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling DestinationsApi#destinationsList");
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

[**DestinationList**](DestinationList.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The destinations. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

## destinationsListWithHttpInfo

> ApiResponse<DestinationList> destinationsListWithHttpInfo()

The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key.

Each API destination says &#x60;hasKey&#x60; in place of its key, which is write-only. Edit them one at a time with &#x60;PUT&#x60;/&#x60;DELETE /v1/destinations/{id}&#x60; — never by replacing the whole list, so a client never deletes what another added. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.DestinationsApi;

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

        DestinationsApi apiInstance = new DestinationsApi(defaultClient);
        try {
            ApiResponse<DestinationList> response = apiInstance.destinationsListWithHttpInfo();
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling DestinationsApi#destinationsList");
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

ApiResponse<[**DestinationList**](DestinationList.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The destinations. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |


## destinationsUpdate

> DestinationSaved destinationsUpdate(id, destinationInput)

Change one destination; an &#x60;id&#x60; in the body different from the path renames it.

The saved key is kept across an edit or a rename only while the base URL is the same host and path. Point the destination at another address without a new &#x60;apiKey&#x60; and the key is dropped (&#x60;keyDropped: true&#x60;) — it was given for that host and is never sent to another. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.DestinationsApi;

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

        DestinationsApi apiInstance = new DestinationsApi(defaultClient);
        String id = "id_example"; // String | The destination's name, URL-encoded (\"Example%20AI\").
        DestinationInput destinationInput = new DestinationInput(); // DestinationInput | 
        try {
            DestinationSaved result = apiInstance.destinationsUpdate(id, destinationInput);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling DestinationsApi#destinationsUpdate");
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
| **id** | **String**| The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | |
| **destinationInput** | [**DestinationInput**](DestinationInput.md)|  | |

### Return type

[**DestinationSaved**](DestinationSaved.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The destination as saved. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |

## destinationsUpdateWithHttpInfo

> ApiResponse<DestinationSaved> destinationsUpdateWithHttpInfo(id, destinationInput)

Change one destination; an &#x60;id&#x60; in the body different from the path renames it.

The saved key is kept across an edit or a rename only while the base URL is the same host and path. Point the destination at another address without a new &#x60;apiKey&#x60; and the key is dropped (&#x60;keyDropped: true&#x60;) — it was given for that host and is never sent to another. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.DestinationsApi;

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

        DestinationsApi apiInstance = new DestinationsApi(defaultClient);
        String id = "id_example"; // String | The destination's name, URL-encoded (\"Example%20AI\").
        DestinationInput destinationInput = new DestinationInput(); // DestinationInput | 
        try {
            ApiResponse<DestinationSaved> response = apiInstance.destinationsUpdateWithHttpInfo(id, destinationInput);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling DestinationsApi#destinationsUpdate");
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
| **id** | **String**| The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | |
| **destinationInput** | [**DestinationInput**](DestinationInput.md)|  | |

### Return type

ApiResponse<[**DestinationSaved**](DestinationSaved.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The destination as saved. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |

