# ChatPanelSdk\RoutinesApi

Routines — a task that starts itself on a schedule, from the gateway, with every window closed.

All URIs are relative to http://127.0.0.1:4320, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**routinesCreate()**](RoutinesApi.md#routinesCreate) | **POST** /v1/routines | Make a routine — a goal the task host starts as a fresh task on a schedule. |
| [**routinesDelete()**](RoutinesApi.md#routinesDelete) | **DELETE** /v1/routines/{routineId} | Delete a routine. The tasks it started stay. |
| [**routinesGet()**](RoutinesApi.md#routinesGet) | **GET** /v1/routines/{routineId} | One routine, with its goal. |
| [**routinesList()**](RoutinesApi.md#routinesList) | **GET** /v1/routines | Routines, oldest first, as list rows — no goal. |
| [**routinesRun()**](RoutinesApi.md#routinesRun) | **POST** /v1/routines/{routineId}/run | Start a run now. The schedule stays where it was; a run still going is a 409. |
| [**routinesUpdate()**](RoutinesApi.md#routinesUpdate) | **POST** /v1/routines/{routineId} | Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on. |


## `routinesCreate()`

```php
routinesCreate($routine_create): \ChatPanelSdk\Model\InlineObject1
```

Make a routine — a goal the task host starts as a fresh task on a schedule.

Each run is a new task (`from: schedule`) in the routine's approval mode, so its asks reach the person wherever task asks do. A routine runs at most every 15 minutes; a run whose last run is still going or waiting is skipped and the routine's `note` says so. Missed runs while the computer was off follow `onMissed`. At most 50 routines.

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


$apiInstance = new ChatPanelSdk\Api\RoutinesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$routine_create = new \ChatPanelSdk\Model\RoutineCreate(); // \ChatPanelSdk\Model\RoutineCreate

try {
    $result = $apiInstance->routinesCreate($routine_create);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling RoutinesApi->routinesCreate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **routine_create** | [**\ChatPanelSdk\Model\RoutineCreate**](../Model/RoutineCreate.md)|  | |

### Return type

[**\ChatPanelSdk\Model\InlineObject1**](../Model/InlineObject1.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `routinesDelete()`

```php
routinesDelete($routine_id): \ChatPanelSdk\Model\PrefsDelete200Response
```

Delete a routine. The tasks it started stay.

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


$apiInstance = new ChatPanelSdk\Api\RoutinesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$routine_id = 'routine_id_example'; // string

try {
    $result = $apiInstance->routinesDelete($routine_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling RoutinesApi->routinesDelete: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **routine_id** | **string**|  | |

### Return type

[**\ChatPanelSdk\Model\PrefsDelete200Response**](../Model/PrefsDelete200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `routinesGet()`

```php
routinesGet($routine_id): \ChatPanelSdk\Model\InlineObject1
```

One routine, with its goal.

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


$apiInstance = new ChatPanelSdk\Api\RoutinesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$routine_id = 'routine_id_example'; // string

try {
    $result = $apiInstance->routinesGet($routine_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling RoutinesApi->routinesGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **routine_id** | **string**|  | |

### Return type

[**\ChatPanelSdk\Model\InlineObject1**](../Model/InlineObject1.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `routinesList()`

```php
routinesList(): \ChatPanelSdk\Model\RoutinesList200Response
```

Routines, oldest first, as list rows — no goal.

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


$apiInstance = new ChatPanelSdk\Api\RoutinesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->routinesList();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling RoutinesApi->routinesList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\ChatPanelSdk\Model\RoutinesList200Response**](../Model/RoutinesList200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `routinesRun()`

```php
routinesRun($routine_id): \ChatPanelSdk\Model\RoutinesRun200Response
```

Start a run now. The schedule stays where it was; a run still going is a 409.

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


$apiInstance = new ChatPanelSdk\Api\RoutinesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$routine_id = 'routine_id_example'; // string

try {
    $result = $apiInstance->routinesRun($routine_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling RoutinesApi->routinesRun: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **routine_id** | **string**|  | |

### Return type

[**\ChatPanelSdk\Model\RoutinesRun200Response**](../Model/RoutinesRun200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `routinesUpdate()`

```php
routinesUpdate($routine_id, $routine_patch): \ChatPanelSdk\Model\InlineObject1
```

Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.

Switching one back on, or moving its schedule, starts it from now; the runs it missed while off are not owed.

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


$apiInstance = new ChatPanelSdk\Api\RoutinesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$routine_id = 'routine_id_example'; // string
$routine_patch = new \ChatPanelSdk\Model\RoutinePatch(); // \ChatPanelSdk\Model\RoutinePatch

try {
    $result = $apiInstance->routinesUpdate($routine_id, $routine_patch);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling RoutinesApi->routinesUpdate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **routine_id** | **string**|  | |
| **routine_patch** | [**\ChatPanelSdk\Model\RoutinePatch**](../Model/RoutinePatch.md)|  | |

### Return type

[**\ChatPanelSdk\Model\InlineObject1**](../Model/InlineObject1.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
