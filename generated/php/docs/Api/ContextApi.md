# ChatPanelSdk\ContextApi

The Context API — one search across every knowledge provider at once (this gateway&#39;s bases, team bases replicated from a bucket, the web search, a cloud knowledge base the person brought, other ChatPanel gateways), ranked across sources and packed to a token budget; a remote provider is asked only with the redacted query.

All URIs are relative to http://127.0.0.1:4320, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**contextConfigureProviders()**](ContextApi.md#contextConfigureProviders) | **POST** /v1/context/providers | Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only. |
| [**contextProfiles()**](ContextApi.md#contextProfiles) | **GET** /v1/context/profiles | The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key. |
| [**contextProviders()**](ContextApi.md#contextProviders) | **GET** /v1/context/providers | The providers a context search can name — built in and configured — and how each is (never a key or a token). |
| [**contextSearch()**](ContextApi.md#contextSearch) | **POST** /v1/context | One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from. |
| [**contextSyncBucket()**](ContextApi.md#contextSyncBucket) | **POST** /v1/context/providers/{id}/sync | Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it. |
| [**contextTestProvider()**](ContextApi.md#contextTestProvider) | **POST** /v1/context/providers/{id}/test | One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word. |
| [**contextUploadToBucket()**](ContextApi.md#contextUploadToBucket) | **POST** /v1/context/providers/{id}/upload | Put a document into a team bucket under its prefix (then a builder indexes it). |


## `contextConfigureProviders()`

```php
contextConfigureProviders($context_provider_edit): \ChatPanelSdk\Model\ContextProviderList
```

Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.

A list of edits, each naming an `id`; `{ id, remove: true }` drops one. A secret an edit leaves out (or sends empty) is kept, `null` clears it. A bad entry is a 400 and nothing changes.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: tokenHeader
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKey('X-ChatPanel-Token', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-ChatPanel-Token', 'Bearer');

// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\ContextApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$context_provider_edit = array(new \ChatPanelSdk\Model\ContextProviderEdit()); // \ChatPanelSdk\Model\ContextProviderEdit[]

try {
    $result = $apiInstance->contextConfigureProviders($context_provider_edit);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContextApi->contextConfigureProviders: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **context_provider_edit** | [**\ChatPanelSdk\Model\ContextProviderEdit[]**](../Model/ContextProviderEdit.md)|  | |

### Return type

[**\ChatPanelSdk\Model\ContextProviderList**](../Model/ContextProviderList.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `contextProfiles()`

```php
contextProfiles(): \ChatPanelSdk\Model\CloudProfileList
```

The cloud profiles on the gateway's computer a source can sign with — names, never a key.

Read from the shared credentials file (`~/.aws/credentials` + `~/.aws/config`, or `AWS_SHARED_CREDENTIALS_FILE` / `AWS_CONFIG_FILE`) and the OCI config (`~/.oci/config`, or `OCI_CLI_CONFIG_FILE`). A bucket or Bedrock source names one as `credentials: { profile, from }`; the gateway reads its keys from the file at each call. A profile that signs another way (SSO, `credential_process`, a role) is listed with `usable: false` and why.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: tokenHeader
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKey('X-ChatPanel-Token', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-ChatPanel-Token', 'Bearer');

// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\ContextApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->contextProfiles();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContextApi->contextProfiles: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\ChatPanelSdk\Model\CloudProfileList**](../Model/CloudProfileList.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `contextProviders()`

```php
contextProviders(): \ChatPanelSdk\Model\ContextProviderList
```

The providers a context search can name — built in and configured — and how each is (never a key or a token).

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\ContextApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->contextProviders();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContextApi->contextProviders: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\ChatPanelSdk\Model\ContextProviderList**](../Model/ContextProviderList.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `contextSearch()`

```php
contextSearch($context_request): \ChatPanelSdk\Model\ContextResponse
```

One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.

`sources` picks the providers: `kb:*` (every base, the default), `kb:<id>`, `web`, `web:<api>` (a search API the person added, e.g. `web:brave`), `bedrock:<id>`, `gw:<id>` (another ChatPanel gateway) or `gw:<id>:kb:<base>`. Every provider is asked in parallel with its own deadline; the answers are normalized, deduplicated, fused by rank across providers (their scores are not comparable), reordered by the gateway's reranker when it answers, and packed greedily to `max_tokens`. `providers` says, per provider, how long it took, how many passages it gave and why it did not answer. A REMOTE provider gets the query after the deterministic redaction and is not asked when redaction fails; a gateway the person marked `trusted` gets it as typed. A caller without the token reaches the bases its grants allow and the web search, never a provider that spends the person's cloud account.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\ContextApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$context_request = new \ChatPanelSdk\Model\ContextRequest(); // \ChatPanelSdk\Model\ContextRequest

try {
    $result = $apiInstance->contextSearch($context_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContextApi->contextSearch: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **context_request** | [**\ChatPanelSdk\Model\ContextRequest**](../Model/ContextRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\ContextResponse**](../Model/ContextResponse.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `contextSyncBucket()`

```php
contextSyncBucket($id): array<string,mixed>
```

Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: tokenHeader
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKey('X-ChatPanel-Token', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-ChatPanel-Token', 'Bearer');

// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\ContextApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The provider id.

try {
    $result = $apiInstance->contextSyncBucket($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContextApi->contextSyncBucket: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The provider id. | |

### Return type

**array<string,mixed>**

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `contextTestProvider()`

```php
contextTestProvider($id): \ChatPanelSdk\Model\ContextTestProvider200Response
```

One cheap call to a configured provider — a page of a bucket's listing, a gateway's base list, a Retrieve — with its own error word for word.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: tokenHeader
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKey('X-ChatPanel-Token', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-ChatPanel-Token', 'Bearer');

// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\ContextApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The provider id.

try {
    $result = $apiInstance->contextTestProvider($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContextApi->contextTestProvider: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The provider id. | |

### Return type

[**\ChatPanelSdk\Model\ContextTestProvider200Response**](../Model/ContextTestProvider200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `contextUploadToBucket()`

```php
contextUploadToBucket($id, $context_upload_to_bucket_request): \ChatPanelSdk\Model\ContextUploadToBucket200Response
```

Put a document into a team bucket under its prefix (then a builder indexes it).

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: tokenHeader
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKey('X-ChatPanel-Token', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-ChatPanel-Token', 'Bearer');

// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\ContextApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The provider id.
$context_upload_to_bucket_request = new \ChatPanelSdk\Model\ContextUploadToBucketRequest(); // \ChatPanelSdk\Model\ContextUploadToBucketRequest

try {
    $result = $apiInstance->contextUploadToBucket($id, $context_upload_to_bucket_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling ContextApi->contextUploadToBucket: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The provider id. | |
| **context_upload_to_bucket_request** | [**\ChatPanelSdk\Model\ContextUploadToBucketRequest**](../Model/ContextUploadToBucketRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\ContextUploadToBucket200Response**](../Model/ContextUploadToBucket200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
