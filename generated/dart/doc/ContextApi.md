# chatpanel.api.ContextApi

## Load the API package
```dart
import 'package:chatpanel/api.dart';
```

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**contextConfigureProviders**](ContextApi.md#contextconfigureproviders) | **POST** /v1/context/providers | Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.
[**contextProfiles**](ContextApi.md#contextprofiles) | **GET** /v1/context/profiles | The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key.
[**contextProviders**](ContextApi.md#contextproviders) | **GET** /v1/context/providers | The providers a context search can name — built in and configured — and how each is (never a key or a token).
[**contextSearch**](ContextApi.md#contextsearch) | **POST** /v1/context | One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.
[**contextSyncBucket**](ContextApi.md#contextsyncbucket) | **POST** /v1/context/providers/{id}/sync | Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.
[**contextTestProvider**](ContextApi.md#contexttestprovider) | **POST** /v1/context/providers/{id}/test | One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word.
[**contextUploadToBucket**](ContextApi.md#contextuploadtobucket) | **POST** /v1/context/providers/{id}/upload | Put a document into a team bucket under its prefix (then a builder indexes it).


# **contextConfigureProviders**
> ContextProviderList contextConfigureProviders(contextProviderEdit)

Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.

A list of edits, each naming an `id`; `{ id, remove: true }` drops one. A secret an edit leaves out (or sends empty) is kept, `null` clears it. A bad entry is a 400 and nothing changes. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextApi();
final BuiltList<ContextProviderEdit> contextProviderEdit = ; // BuiltList<ContextProviderEdit> | 

try {
    final response = api.contextConfigureProviders(contextProviderEdit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextApi->contextConfigureProviders: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextProviderEdit** | [**BuiltList&lt;ContextProviderEdit&gt;**](ContextProviderEdit.md)|  | 

### Return type

[**ContextProviderList**](ContextProviderList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextProfiles**
> CloudProfileList contextProfiles()

The cloud profiles on the gateway's computer a source can sign with — names, never a key.

Read from the shared credentials file (`~/.aws/credentials` + `~/.aws/config`, or `AWS_SHARED_CREDENTIALS_FILE` / `AWS_CONFIG_FILE`) and the OCI config (`~/.oci/config`, or `OCI_CLI_CONFIG_FILE`). A bucket or Bedrock source names one as `credentials: { profile, from }`; the gateway reads its keys from the file at each call. A profile that signs another way (SSO, `credential_process`, a role) is listed with `usable: false` and why. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextApi();

try {
    final response = api.contextProfiles();
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextApi->contextProfiles: $e\n');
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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextProviders**
> ContextProviderList contextProviders()

The providers a context search can name — built in and configured — and how each is (never a key or a token).

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getContextApi();

try {
    final response = api.contextProviders();
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextApi->contextProviders: $e\n');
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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextSearch**
> ContextResponse contextSearch(contextRequest, xChatPanelSources)

One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.

`sources` picks the providers: `kb:*` (every base, the default), `kb:<id>`, `web`, `web:<api>` (a search API the person added, e.g. `web:brave`), `bedrock:<id>`, `gw:<id>` (another ChatPanel gateway) or `gw:<id>:kb:<base>`. Every provider is asked in parallel with its own deadline; the answers are normalized, deduplicated, fused by rank across providers (their scores are not comparable), reordered by the gateway's reranker when it answers, and packed greedily to `max_tokens`. `providers` says, per provider, how long it took, how many passages it gave and why it did not answer. A REMOTE provider gets the query after the deterministic redaction and is not asked when redaction fails; a gateway the person marked `trusted` gets it as typed. A caller without the token reaches the bases its grants allow and the web search, never a provider that spends the person's cloud account.  Under \"My material only\" (gateway 0.245.0+, see `X-ChatPanel-Sources`) this route still answers 200 from the person's own bases: a web source (`web`, `web:<api>`) is not asked, gives no passage, and its row in `providers` carries the reason in `error`. 

### Example
```dart
import 'package:chatpanel/api.dart';

final api = Chatpanel().getContextApi();
final ContextRequest contextRequest = ; // ContextRequest | 
final String xChatPanelSources = xChatPanelSources_example; // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.

try {
    final response = api.contextSearch(contextRequest, xChatPanelSources);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextApi->contextSearch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contextRequest** | [**ContextRequest**](ContextRequest.md)|  | 
 **xChatPanelSources** | **String**| Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. | [optional] 

### Return type

[**ContextResponse**](ContextResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextSyncBucket**
> BuiltMap<String, JsonObject> contextSyncBucket(id)

Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextApi();
final String id = id_example; // String | The provider id.

try {
    final response = api.contextSyncBucket(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextApi->contextSyncBucket: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The provider id. | 

### Return type

[**BuiltMap&lt;String, JsonObject&gt;**](JsonObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextTestProvider**
> ContextTestProvider200Response contextTestProvider(id)

One cheap call to a configured provider — a page of a bucket's listing, a gateway's base list, a Retrieve — with its own error word for word.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextApi();
final String id = id_example; // String | The provider id.

try {
    final response = api.contextTestProvider(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextApi->contextTestProvider: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The provider id. | 

### Return type

[**ContextTestProvider200Response**](ContextTestProvider200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextUploadToBucket**
> ContextUploadToBucket200Response contextUploadToBucket(id, contextUploadToBucketRequest)

Put a document into a team bucket under its prefix (then a builder indexes it).

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getContextApi();
final String id = id_example; // String | The provider id.
final ContextUploadToBucketRequest contextUploadToBucketRequest = ; // ContextUploadToBucketRequest | 

try {
    final response = api.contextUploadToBucket(id, contextUploadToBucketRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling ContextApi->contextUploadToBucket: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| The provider id. | 
 **contextUploadToBucketRequest** | [**ContextUploadToBucketRequest**](ContextUploadToBucketRequest.md)|  | 

### Return type

[**ContextUploadToBucket200Response**](ContextUploadToBucket200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

