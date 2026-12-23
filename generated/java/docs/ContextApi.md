# ContextApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**contextConfigureProviders**](ContextApi.md#contextConfigureProviders) | **POST** /v1/context/providers | Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only. |
| [**contextConfigureProvidersWithHttpInfo**](ContextApi.md#contextConfigureProvidersWithHttpInfo) | **POST** /v1/context/providers | Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only. |
| [**contextProfiles**](ContextApi.md#contextProfiles) | **GET** /v1/context/profiles | The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key. |
| [**contextProfilesWithHttpInfo**](ContextApi.md#contextProfilesWithHttpInfo) | **GET** /v1/context/profiles | The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key. |
| [**contextProviders**](ContextApi.md#contextProviders) | **GET** /v1/context/providers | The providers a context search can name — built in and configured — and how each is (never a key or a token). |
| [**contextProvidersWithHttpInfo**](ContextApi.md#contextProvidersWithHttpInfo) | **GET** /v1/context/providers | The providers a context search can name — built in and configured — and how each is (never a key or a token). |
| [**contextSearch**](ContextApi.md#contextSearch) | **POST** /v1/context | One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from. |
| [**contextSearchWithHttpInfo**](ContextApi.md#contextSearchWithHttpInfo) | **POST** /v1/context | One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from. |
| [**contextSyncBucket**](ContextApi.md#contextSyncBucket) | **POST** /v1/context/providers/{id}/sync | Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it. |
| [**contextSyncBucketWithHttpInfo**](ContextApi.md#contextSyncBucketWithHttpInfo) | **POST** /v1/context/providers/{id}/sync | Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it. |
| [**contextTestProvider**](ContextApi.md#contextTestProvider) | **POST** /v1/context/providers/{id}/test | One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word. |
| [**contextTestProviderWithHttpInfo**](ContextApi.md#contextTestProviderWithHttpInfo) | **POST** /v1/context/providers/{id}/test | One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word. |
| [**contextUploadToBucket**](ContextApi.md#contextUploadToBucket) | **POST** /v1/context/providers/{id}/upload | Put a document into a team bucket under its prefix (then a builder indexes it). |
| [**contextUploadToBucketWithHttpInfo**](ContextApi.md#contextUploadToBucketWithHttpInfo) | **POST** /v1/context/providers/{id}/upload | Put a document into a team bucket under its prefix (then a builder indexes it). |



## contextConfigureProviders

> ContextProviderList contextConfigureProviders(contextProviderEdit)

Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.

A list of edits, each naming an &#x60;id&#x60;; &#x60;{ id, remove: true }&#x60; drops one. A secret an edit leaves out (or sends empty) is kept, &#x60;null&#x60; clears it. A bad entry is a 400 and nothing changes. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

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

        ContextApi apiInstance = new ContextApi(defaultClient);
        List<ContextProviderEdit> contextProviderEdit = Arrays.asList(); // List<ContextProviderEdit> | 
        try {
            ContextProviderList result = apiInstance.contextConfigureProviders(contextProviderEdit);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextConfigureProviders");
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
| **contextProviderEdit** | [**List&lt;ContextProviderEdit&gt;**](ContextProviderEdit.md)|  | |

### Return type

[**ContextProviderList**](ContextProviderList.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The providers after the edit. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

## contextConfigureProvidersWithHttpInfo

> ApiResponse<ContextProviderList> contextConfigureProvidersWithHttpInfo(contextProviderEdit)

Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.

A list of edits, each naming an &#x60;id&#x60;; &#x60;{ id, remove: true }&#x60; drops one. A secret an edit leaves out (or sends empty) is kept, &#x60;null&#x60; clears it. A bad entry is a 400 and nothing changes. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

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

        ContextApi apiInstance = new ContextApi(defaultClient);
        List<ContextProviderEdit> contextProviderEdit = Arrays.asList(); // List<ContextProviderEdit> | 
        try {
            ApiResponse<ContextProviderList> response = apiInstance.contextConfigureProvidersWithHttpInfo(contextProviderEdit);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextConfigureProviders");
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
| **contextProviderEdit** | [**List&lt;ContextProviderEdit&gt;**](ContextProviderEdit.md)|  | |

### Return type

ApiResponse<[**ContextProviderList**](ContextProviderList.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The providers after the edit. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |


## contextProfiles

> CloudProfileList contextProfiles()

The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key.

Read from the shared credentials file (&#x60;~/.aws/credentials&#x60; + &#x60;~/.aws/config&#x60;, or &#x60;AWS_SHARED_CREDENTIALS_FILE&#x60; / &#x60;AWS_CONFIG_FILE&#x60;) and the OCI config (&#x60;~/.oci/config&#x60;, or &#x60;OCI_CLI_CONFIG_FILE&#x60;). A bucket or Bedrock source names one as &#x60;credentials: { profile, from }&#x60;; the gateway reads its keys from the file at each call. A profile that signs another way (SSO, &#x60;credential_process&#x60;, a role) is listed with &#x60;usable: false&#x60; and why. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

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

        ContextApi apiInstance = new ContextApi(defaultClient);
        try {
            CloudProfileList result = apiInstance.contextProfiles();
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextProfiles");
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

[**CloudProfileList**](CloudProfileList.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The profiles. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

## contextProfilesWithHttpInfo

> ApiResponse<CloudProfileList> contextProfilesWithHttpInfo()

The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key.

Read from the shared credentials file (&#x60;~/.aws/credentials&#x60; + &#x60;~/.aws/config&#x60;, or &#x60;AWS_SHARED_CREDENTIALS_FILE&#x60; / &#x60;AWS_CONFIG_FILE&#x60;) and the OCI config (&#x60;~/.oci/config&#x60;, or &#x60;OCI_CLI_CONFIG_FILE&#x60;). A bucket or Bedrock source names one as &#x60;credentials: { profile, from }&#x60;; the gateway reads its keys from the file at each call. A profile that signs another way (SSO, &#x60;credential_process&#x60;, a role) is listed with &#x60;usable: false&#x60; and why. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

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

        ContextApi apiInstance = new ContextApi(defaultClient);
        try {
            ApiResponse<CloudProfileList> response = apiInstance.contextProfilesWithHttpInfo();
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextProfiles");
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

ApiResponse<[**CloudProfileList**](CloudProfileList.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The profiles. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |


## contextProviders

> ContextProviderList contextProviders()

The providers a context search can name — built in and configured — and how each is (never a key or a token).

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        ContextApi apiInstance = new ContextApi(defaultClient);
        try {
            ContextProviderList result = apiInstance.contextProviders();
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextProviders");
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

[**ContextProviderList**](ContextProviderList.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The providers. |  -  |

## contextProvidersWithHttpInfo

> ApiResponse<ContextProviderList> contextProvidersWithHttpInfo()

The providers a context search can name — built in and configured — and how each is (never a key or a token).

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        ContextApi apiInstance = new ContextApi(defaultClient);
        try {
            ApiResponse<ContextProviderList> response = apiInstance.contextProvidersWithHttpInfo();
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextProviders");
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

ApiResponse<[**ContextProviderList**](ContextProviderList.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The providers. |  -  |


## contextSearch

> ContextResponse contextSearch(contextRequest, xChatPanelSources)

One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.

&#x60;sources&#x60; picks the providers: &#x60;kb:*&#x60; (every base, the default), &#x60;kb:&lt;id&gt;&#x60;, &#x60;web&#x60;, &#x60;web:&lt;api&gt;&#x60; (a search API the person added, e.g. &#x60;web:brave&#x60;), &#x60;bedrock:&lt;id&gt;&#x60;, &#x60;gw:&lt;id&gt;&#x60; (another ChatPanel gateway) or &#x60;gw:&lt;id&gt;:kb:&lt;base&gt;&#x60;. Every provider is asked in parallel with its own deadline; the answers are normalized, deduplicated, fused by rank across providers (their scores are not comparable), reordered by the gateway&#39;s reranker when it answers, and packed greedily to &#x60;max_tokens&#x60;. &#x60;providers&#x60; says, per provider, how long it took, how many passages it gave and why it did not answer. A REMOTE provider gets the query after the deterministic redaction and is not asked when redaction fails; a gateway the person marked &#x60;trusted&#x60; gets it as typed. A caller without the token reaches the bases its grants allow and the web search, never a provider that spends the person&#39;s cloud account.  Under \&quot;My material only\&quot; (gateway 0.245.0+, see &#x60;X-ChatPanel-Sources&#x60;) this route still answers 200 from the person&#39;s own bases: a web source (&#x60;web&#x60;, &#x60;web:&lt;api&gt;&#x60;) is not asked, gives no passage, and its row in &#x60;providers&#x60; carries the reason in &#x60;error&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        ContextApi apiInstance = new ContextApi(defaultClient);
        ContextRequest contextRequest = new ContextRequest(); // ContextRequest | 
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        try {
            ContextResponse result = apiInstance.contextSearch(contextRequest, xChatPanelSources);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextSearch");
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
| **contextRequest** | [**ContextRequest**](ContextRequest.md)|  | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |

### Return type

[**ContextResponse**](ContextResponse.md)


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The passages, best first, and each provider&#39;s row. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |

## contextSearchWithHttpInfo

> ApiResponse<ContextResponse> contextSearchWithHttpInfo(contextRequest, xChatPanelSources)

One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.

&#x60;sources&#x60; picks the providers: &#x60;kb:*&#x60; (every base, the default), &#x60;kb:&lt;id&gt;&#x60;, &#x60;web&#x60;, &#x60;web:&lt;api&gt;&#x60; (a search API the person added, e.g. &#x60;web:brave&#x60;), &#x60;bedrock:&lt;id&gt;&#x60;, &#x60;gw:&lt;id&gt;&#x60; (another ChatPanel gateway) or &#x60;gw:&lt;id&gt;:kb:&lt;base&gt;&#x60;. Every provider is asked in parallel with its own deadline; the answers are normalized, deduplicated, fused by rank across providers (their scores are not comparable), reordered by the gateway&#39;s reranker when it answers, and packed greedily to &#x60;max_tokens&#x60;. &#x60;providers&#x60; says, per provider, how long it took, how many passages it gave and why it did not answer. A REMOTE provider gets the query after the deterministic redaction and is not asked when redaction fails; a gateway the person marked &#x60;trusted&#x60; gets it as typed. A caller without the token reaches the bases its grants allow and the web search, never a provider that spends the person&#39;s cloud account.  Under \&quot;My material only\&quot; (gateway 0.245.0+, see &#x60;X-ChatPanel-Sources&#x60;) this route still answers 200 from the person&#39;s own bases: a web source (&#x60;web&#x60;, &#x60;web:&lt;api&gt;&#x60;) is not asked, gives no passage, and its row in &#x60;providers&#x60; carries the reason in &#x60;error&#x60;. 

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

public class Example {
    public static void main(String[] args) {
        ApiClient defaultClient = Configuration.getDefaultApiClient();
        defaultClient.setBasePath("http://127.0.0.1:4320");
        
        // Configure HTTP bearer authorization: gatewayToken
        HttpBearerAuth gatewayToken = (HttpBearerAuth) defaultClient.getAuthentication("gatewayToken");
        gatewayToken.setBearerToken("BEARER TOKEN");

        ContextApi apiInstance = new ContextApi(defaultClient);
        ContextRequest contextRequest = new ContextRequest(); // ContextRequest | 
        String xChatPanelSources = "mine-only"; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
        try {
            ApiResponse<ContextResponse> response = apiInstance.contextSearchWithHttpInfo(contextRequest, xChatPanelSources);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextSearch");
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
| **contextRequest** | [**ContextRequest**](ContextRequest.md)|  | |
| **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] [enum: mine-only, mine-first, web-first] |

### Return type

ApiResponse<[**ContextResponse**](ContextResponse.md)>


### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The passages, best first, and each provider&#39;s row. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |


## contextSyncBucket

> Map<String, Object> contextSyncBucket(id)

Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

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

        ContextApi apiInstance = new ContextApi(defaultClient);
        String id = "id_example"; // String | The provider id.
        try {
            Map<String, Object> result = apiInstance.contextSyncBucket(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextSyncBucket");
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
| **id** | **String**| The provider id. | |

### Return type

**Map&lt;String, Object&gt;**


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What the run did (&#x60;published&#x60;, &#x60;revision&#x60;, &#x60;add&#x60;/&#x60;change&#x60;/&#x60;remove&#x60; for a build; &#x60;revision&#x60;, &#x60;added&#x60;/&#x60;changed&#x60;/&#x60;removed&#x60; for a pull), or &#x60;{ error }&#x60;. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## contextSyncBucketWithHttpInfo

> ApiResponse<Map<String, Object>> contextSyncBucketWithHttpInfo(id)

Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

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

        ContextApi apiInstance = new ContextApi(defaultClient);
        String id = "id_example"; // String | The provider id.
        try {
            ApiResponse<Map<String, Object>> response = apiInstance.contextSyncBucketWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextSyncBucket");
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
| **id** | **String**| The provider id. | |

### Return type

ApiResponse<**Map&lt;String, Object&gt;**>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What the run did (&#x60;published&#x60;, &#x60;revision&#x60;, &#x60;add&#x60;/&#x60;change&#x60;/&#x60;remove&#x60; for a build; &#x60;revision&#x60;, &#x60;added&#x60;/&#x60;changed&#x60;/&#x60;removed&#x60; for a pull), or &#x60;{ error }&#x60;. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## contextTestProvider

> ContextTestProvider200Response contextTestProvider(id)

One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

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

        ContextApi apiInstance = new ContextApi(defaultClient);
        String id = "id_example"; // String | The provider id.
        try {
            ContextTestProvider200Response result = apiInstance.contextTestProvider(id);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextTestProvider");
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
| **id** | **String**| The provider id. | |

### Return type

[**ContextTestProvider200Response**](ContextTestProvider200Response.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | &#x60;{ ok: true, … }&#x60; or &#x60;{ ok: false, error, status? }&#x60;. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

## contextTestProviderWithHttpInfo

> ApiResponse<ContextTestProvider200Response> contextTestProviderWithHttpInfo(id)

One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word.

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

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

        ContextApi apiInstance = new ContextApi(defaultClient);
        String id = "id_example"; // String | The provider id.
        try {
            ApiResponse<ContextTestProvider200Response> response = apiInstance.contextTestProviderWithHttpInfo(id);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextTestProvider");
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
| **id** | **String**| The provider id. | |

### Return type

ApiResponse<[**ContextTestProvider200Response**](ContextTestProvider200Response.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | &#x60;{ ok: true, … }&#x60; or &#x60;{ ok: false, error, status? }&#x60;. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |


## contextUploadToBucket

> ContextUploadToBucket200Response contextUploadToBucket(id, contextUploadToBucketRequest)

Put a document into a team bucket under its prefix (then a builder indexes it).

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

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

        ContextApi apiInstance = new ContextApi(defaultClient);
        String id = "id_example"; // String | The provider id.
        ContextUploadToBucketRequest contextUploadToBucketRequest = new ContextUploadToBucketRequest(); // ContextUploadToBucketRequest | 
        try {
            ContextUploadToBucket200Response result = apiInstance.contextUploadToBucket(id, contextUploadToBucketRequest);
            System.out.println(result);
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextUploadToBucket");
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
| **id** | **String**| The provider id. | |
| **contextUploadToBucketRequest** | [**ContextUploadToBucketRequest**](ContextUploadToBucketRequest.md)|  | |

### Return type

[**ContextUploadToBucket200Response**](ContextUploadToBucket200Response.md)


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Stored. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **502** | An error, in the gateway&#39;s words. |  -  |

## contextUploadToBucketWithHttpInfo

> ApiResponse<ContextUploadToBucket200Response> contextUploadToBucketWithHttpInfo(id, contextUploadToBucketRequest)

Put a document into a team bucket under its prefix (then a builder indexes it).

### Example

```java
// Import classes:
import net.chatpanel.sdk.ApiClient;
import net.chatpanel.sdk.ApiException;
import net.chatpanel.sdk.ApiResponse;
import net.chatpanel.sdk.Configuration;
import net.chatpanel.sdk.auth.*;
import net.chatpanel.sdk.models.*;
import net.chatpanel.sdk.api.ContextApi;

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

        ContextApi apiInstance = new ContextApi(defaultClient);
        String id = "id_example"; // String | The provider id.
        ContextUploadToBucketRequest contextUploadToBucketRequest = new ContextUploadToBucketRequest(); // ContextUploadToBucketRequest | 
        try {
            ApiResponse<ContextUploadToBucket200Response> response = apiInstance.contextUploadToBucketWithHttpInfo(id, contextUploadToBucketRequest);
            System.out.println("Status code: " + response.getStatusCode());
            System.out.println("Response headers: " + response.getHeaders());
            System.out.println("Response body: " + response.getData());
        } catch (ApiException e) {
            System.err.println("Exception when calling ContextApi#contextUploadToBucket");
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
| **id** | **String**| The provider id. | |
| **contextUploadToBucketRequest** | [**ContextUploadToBucketRequest**](ContextUploadToBucketRequest.md)|  | |

### Return type

ApiResponse<[**ContextUploadToBucket200Response**](ContextUploadToBucket200Response.md)>


### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Stored. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **502** | An error, in the gateway&#39;s words. |  -  |

