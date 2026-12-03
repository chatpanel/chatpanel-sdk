# ChatPanelSdk\DestinationsApi

The gateway&#39;s own models — API providers and local agents it routes to — listed and edited one at a time.

All URIs are relative to http://127.0.0.1:4320, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**destinationsAdd()**](DestinationsApi.md#destinationsAdd) | **POST** /v1/destinations | Add one destination. A name already in use is refused (409), never overwritten. |
| [**destinationsDelete()**](DestinationsApi.md#destinationsDelete) | **DELETE** /v1/destinations/{id} | Remove one destination. |
| [**destinationsGet()**](DestinationsApi.md#destinationsGet) | **GET** /v1/destinations/{id} | One destination. Never a key. |
| [**destinationsList()**](DestinationsApi.md#destinationsList) | **GET** /v1/destinations | The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key. |
| [**destinationsUpdate()**](DestinationsApi.md#destinationsUpdate) | **PUT** /v1/destinations/{id} | Change one destination; an &#x60;id&#x60; in the body different from the path renames it. |


## `destinationsAdd()`

```php
destinationsAdd($destination_input): \ChatPanelSdk\Model\DestinationSaved
```

Add one destination. A name already in use is refused (409), never overwritten.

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


$apiInstance = new ChatPanelSdk\Api\DestinationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$destination_input = new \ChatPanelSdk\Model\DestinationInput(); // \ChatPanelSdk\Model\DestinationInput

try {
    $result = $apiInstance->destinationsAdd($destination_input);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling DestinationsApi->destinationsAdd: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **destination_input** | [**\ChatPanelSdk\Model\DestinationInput**](../Model/DestinationInput.md)|  | |

### Return type

[**\ChatPanelSdk\Model\DestinationSaved**](../Model/DestinationSaved.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `destinationsDelete()`

```php
destinationsDelete($id): \ChatPanelSdk\Model\DestinationsDelete200Response
```

Remove one destination.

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


$apiInstance = new ChatPanelSdk\Api\DestinationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The destination's name, URL-encoded (\"Example%20AI\").

try {
    $result = $apiInstance->destinationsDelete($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling DestinationsApi->destinationsDelete: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | |

### Return type

[**\ChatPanelSdk\Model\DestinationsDelete200Response**](../Model/DestinationsDelete200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `destinationsGet()`

```php
destinationsGet($id): \ChatPanelSdk\Model\DestinationsGet200Response
```

One destination. Never a key.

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


$apiInstance = new ChatPanelSdk\Api\DestinationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The destination's name, URL-encoded (\"Example%20AI\").

try {
    $result = $apiInstance->destinationsGet($id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling DestinationsApi->destinationsGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | |

### Return type

[**\ChatPanelSdk\Model\DestinationsGet200Response**](../Model/DestinationsGet200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `destinationsList()`

```php
destinationsList(): \ChatPanelSdk\Model\DestinationList
```

The gateway's own models — every API provider and local agent it can route a turn to. Never a key.

Each API destination says `hasKey` in place of its key, which is write-only. Edit them one at a time with `PUT`/`DELETE /v1/destinations/{id}` — never by replacing the whole list, so a client never deletes what another added.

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


$apiInstance = new ChatPanelSdk\Api\DestinationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->destinationsList();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling DestinationsApi->destinationsList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\ChatPanelSdk\Model\DestinationList**](../Model/DestinationList.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `destinationsUpdate()`

```php
destinationsUpdate($id, $destination_input): \ChatPanelSdk\Model\DestinationSaved
```

Change one destination; an `id` in the body different from the path renames it.

The saved key is kept across an edit or a rename only while the base URL is the same host and path. Point the destination at another address without a new `apiKey` and the key is dropped (`keyDropped: true`) — it was given for that host and is never sent to another.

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


$apiInstance = new ChatPanelSdk\Api\DestinationsApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$id = 'id_example'; // string | The destination's name, URL-encoded (\"Example%20AI\").
$destination_input = new \ChatPanelSdk\Model\DestinationInput(); // \ChatPanelSdk\Model\DestinationInput

try {
    $result = $apiInstance->destinationsUpdate($id, $destination_input);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling DestinationsApi->destinationsUpdate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **string**| The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). | |
| **destination_input** | [**\ChatPanelSdk\Model\DestinationInput**](../Model/DestinationInput.md)|  | |

### Return type

[**\ChatPanelSdk\Model\DestinationSaved**](../Model/DestinationSaved.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
