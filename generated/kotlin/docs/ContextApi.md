# ContextApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**contextConfigureProviders**](ContextApi.md#contextConfigureProviders) | **POST** /v1/context/providers | Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only. |
| [**contextProfiles**](ContextApi.md#contextProfiles) | **GET** /v1/context/profiles | The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key. |
| [**contextProviders**](ContextApi.md#contextProviders) | **GET** /v1/context/providers | The providers a context search can name — built in and configured — and how each is (never a key or a token). |
| [**contextSearch**](ContextApi.md#contextSearch) | **POST** /v1/context | One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from. |
| [**contextSyncBucket**](ContextApi.md#contextSyncBucket) | **POST** /v1/context/providers/{id}/sync | Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it. |
| [**contextTestProvider**](ContextApi.md#contextTestProvider) | **POST** /v1/context/providers/{id}/test | One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word. |
| [**contextUploadToBucket**](ContextApi.md#contextUploadToBucket) | **POST** /v1/context/providers/{id}/upload | Put a document into a team bucket under its prefix (then a builder indexes it). |


<a id="contextConfigureProviders"></a>
# **contextConfigureProviders**
> ContextProviderList contextConfigureProviders(contextProviderEdit)

Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.

A list of edits, each naming an &#x60;id&#x60;; &#x60;{ id, remove: true }&#x60; drops one. A secret an edit leaves out (or sends empty) is kept, &#x60;null&#x60; clears it. A bad entry is a 400 and nothing changes. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextApi()
val contextProviderEdit : kotlin.collections.List<ContextProviderEdit> =  // kotlin.collections.List<ContextProviderEdit> | 
try {
    val result : ContextProviderList = apiInstance.contextConfigureProviders(contextProviderEdit)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextApi#contextConfigureProviders")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextApi#contextConfigureProviders")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **contextProviderEdit** | [**kotlin.collections.List&lt;ContextProviderEdit&gt;**](ContextProviderEdit.md)|  | |

### Return type

[**ContextProviderList**](ContextProviderList.md)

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

<a id="contextProfiles"></a>
# **contextProfiles**
> CloudProfileList contextProfiles()

The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key.

Read from the shared credentials file (&#x60;~/.aws/credentials&#x60; + &#x60;~/.aws/config&#x60;, or &#x60;AWS_SHARED_CREDENTIALS_FILE&#x60; / &#x60;AWS_CONFIG_FILE&#x60;) and the OCI config (&#x60;~/.oci/config&#x60;, or &#x60;OCI_CLI_CONFIG_FILE&#x60;). A bucket or Bedrock source names one as &#x60;credentials: { profile, from }&#x60;; the gateway reads its keys from the file at each call. A profile that signs another way (SSO, &#x60;credential_process&#x60;, a role) is listed with &#x60;usable: false&#x60; and why. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextApi()
try {
    val result : CloudProfileList = apiInstance.contextProfiles()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextApi#contextProfiles")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextApi#contextProfiles")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CloudProfileList**](CloudProfileList.md)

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

<a id="contextProviders"></a>
# **contextProviders**
> ContextProviderList contextProviders()

The providers a context search can name — built in and configured — and how each is (never a key or a token).

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextApi()
try {
    val result : ContextProviderList = apiInstance.contextProviders()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextApi#contextProviders")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextApi#contextProviders")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ContextProviderList**](ContextProviderList.md)

### Authorization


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

<a id="contextSearch"></a>
# **contextSearch**
> ContextResponse contextSearch(contextRequest, xChatPanelSources)

One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.

&#x60;sources&#x60; picks the providers: &#x60;kb:*&#x60; (every base, the default), &#x60;kb:&lt;id&gt;&#x60;, &#x60;web&#x60;, &#x60;web:&lt;api&gt;&#x60; (a search API the person added, e.g. &#x60;web:brave&#x60;), &#x60;bedrock:&lt;id&gt;&#x60;, &#x60;gw:&lt;id&gt;&#x60; (another ChatPanel gateway) or &#x60;gw:&lt;id&gt;:kb:&lt;base&gt;&#x60;. Every provider is asked in parallel with its own deadline; the answers are normalized, deduplicated, fused by rank across providers (their scores are not comparable), reordered by the gateway&#39;s reranker when it answers, and packed greedily to &#x60;max_tokens&#x60;. &#x60;providers&#x60; says, per provider, how long it took, how many passages it gave and why it did not answer. A REMOTE provider gets the query after the deterministic redaction and is not asked when redaction fails; a gateway the person marked &#x60;trusted&#x60; gets it as typed. A caller without the token reaches the bases its grants allow and the web search, never a provider that spends the person&#39;s cloud account.  Under \&quot;My material only\&quot; (gateway 0.245.0+, see &#x60;X-ChatPanel-Sources&#x60;) this route still answers 200 from the person&#39;s own bases: a web source (&#x60;web&#x60;, &#x60;web:&lt;api&gt;&#x60;) is not asked, gives no passage, and its row in &#x60;providers&#x60; carries the reason in &#x60;error&#x60;. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextApi()
val contextRequest : ContextRequest =  // ContextRequest | 
val xChatPanelSources : kotlin.String = xChatPanelSources_example // kotlin.String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
try {
    val result : ContextResponse = apiInstance.contextSearch(contextRequest, xChatPanelSources)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextApi#contextSearch")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextApi#contextSearch")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **contextRequest** | [**ContextRequest**](ContextRequest.md)|  | |
| **xChatPanelSources** | **kotlin.String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |

### Return type

[**ContextResponse**](ContextResponse.md)

### Authorization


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

<a id="contextSyncBucket"></a>
# **contextSyncBucket**
> kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt; contextSyncBucket(id)

Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextApi()
val id : kotlin.String = id_example // kotlin.String | The provider id.
try {
    val result : kotlin.collections.Map<kotlin.String, kotlin.Any> = apiInstance.contextSyncBucket(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextApi#contextSyncBucket")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextApi#contextSyncBucket")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The provider id. | |

### Return type

[**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md)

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

<a id="contextTestProvider"></a>
# **contextTestProvider**
> ContextTestProvider200Response contextTestProvider(id)

One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextApi()
val id : kotlin.String = id_example // kotlin.String | The provider id.
try {
    val result : ContextTestProvider200Response = apiInstance.contextTestProvider(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextApi#contextTestProvider")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextApi#contextTestProvider")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The provider id. | |

### Return type

[**ContextTestProvider200Response**](ContextTestProvider200Response.md)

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

<a id="contextUploadToBucket"></a>
# **contextUploadToBucket**
> ContextUploadToBucket200Response contextUploadToBucket(id, contextUploadToBucketRequest)

Put a document into a team bucket under its prefix (then a builder indexes it).

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = ContextApi()
val id : kotlin.String = id_example // kotlin.String | The provider id.
val contextUploadToBucketRequest : ContextUploadToBucketRequest =  // ContextUploadToBucketRequest | 
try {
    val result : ContextUploadToBucket200Response = apiInstance.contextUploadToBucket(id, contextUploadToBucketRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling ContextApi#contextUploadToBucket")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling ContextApi#contextUploadToBucket")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| The provider id. | |
| **contextUploadToBucketRequest** | [**ContextUploadToBucketRequest**](ContextUploadToBucketRequest.md)|  | |

### Return type

[**ContextUploadToBucket200Response**](ContextUploadToBucket200Response.md)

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

