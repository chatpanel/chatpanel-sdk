# DestinationsApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**destinationsAdd**](DestinationsApi.md#destinationsAdd) | **POST** /v1/destinations | Add one destination. A name already in use is refused (409), never overwritten. |
| [**destinationsDelete**](DestinationsApi.md#destinationsDelete) | **DELETE** /v1/destinations/{id} | Remove one destination. |
| [**destinationsGet**](DestinationsApi.md#destinationsGet) | **GET** /v1/destinations/{id} | One destination. Never a key. |
| [**destinationsList**](DestinationsApi.md#destinationsList) | **GET** /v1/destinations | The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key. |
| [**destinationsUpdate**](DestinationsApi.md#destinationsUpdate) | **PUT** /v1/destinations/{id} | Change one destination; an &#x60;id&#x60; in the body different from the path renames it. |


<a id="destinationsAdd"></a>
# **destinationsAdd**
> DestinationSaved destinationsAdd(destinationInput)

Add one destination. A name already in use is refused (409), never overwritten.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = DestinationsApi()
val destinationInput : DestinationInput =  // DestinationInput | 
try {
    val result : DestinationSaved = apiInstance.destinationsAdd(destinationInput)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DestinationsApi#destinationsAdd")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DestinationsApi#destinationsAdd")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **destinationInput** | [**DestinationInput**](DestinationInput.md)|  | |

### Return type

[**DestinationSaved**](DestinationSaved.md)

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

<a id="destinationsDelete"></a>
# **destinationsDelete**
> DestinationsDelete200Response destinationsDelete(id)

Remove one destination.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = DestinationsApi()
val id : kotlin.String = id_example // kotlin.String | The destination's name, URL-encoded (\"Example%20AI\").
try {
    val result : DestinationsDelete200Response = apiInstance.destinationsDelete(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DestinationsApi#destinationsDelete")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DestinationsApi#destinationsDelete")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | |

### Return type

[**DestinationsDelete200Response**](DestinationsDelete200Response.md)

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

<a id="destinationsGet"></a>
# **destinationsGet**
> DestinationsGet200Response destinationsGet(id)

One destination. Never a key.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = DestinationsApi()
val id : kotlin.String = id_example // kotlin.String | The destination's name, URL-encoded (\"Example%20AI\").
try {
    val result : DestinationsGet200Response = apiInstance.destinationsGet(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DestinationsApi#destinationsGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DestinationsApi#destinationsGet")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | |

### Return type

[**DestinationsGet200Response**](DestinationsGet200Response.md)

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

<a id="destinationsList"></a>
# **destinationsList**
> DestinationList destinationsList()

The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key.

Each API destination says &#x60;hasKey&#x60; in place of its key, which is write-only. Edit them one at a time with &#x60;PUT&#x60;/&#x60;DELETE /v1/destinations/{id}&#x60; — never by replacing the whole list, so a client never deletes what another added. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = DestinationsApi()
try {
    val result : DestinationList = apiInstance.destinationsList()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DestinationsApi#destinationsList")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DestinationsApi#destinationsList")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**DestinationList**](DestinationList.md)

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

<a id="destinationsUpdate"></a>
# **destinationsUpdate**
> DestinationSaved destinationsUpdate(id, destinationInput)

Change one destination; an &#x60;id&#x60; in the body different from the path renames it.

The saved key is kept across an edit or a rename only while the base URL is the same host and path. Point the destination at another address without a new &#x60;apiKey&#x60; and the key is dropped (&#x60;keyDropped: true&#x60;) — it was given for that host and is never sent to another. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = DestinationsApi()
val id : kotlin.String = id_example // kotlin.String | The destination's name, URL-encoded (\"Example%20AI\").
val destinationInput : DestinationInput =  // DestinationInput | 
try {
    val result : DestinationSaved = apiInstance.destinationsUpdate(id, destinationInput)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DestinationsApi#destinationsUpdate")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DestinationsApi#destinationsUpdate")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | |
| **destinationInput** | [**DestinationInput**](DestinationInput.md)|  | |

### Return type

[**DestinationSaved**](DestinationSaved.md)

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

