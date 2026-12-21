# ChatPanelSdk\TasksApi

Agent tasks — goals the agent carries out on its own, in a browser of its own, waiting on its person for sign-ins and payments.

All URIs are relative to http://127.0.0.1:4320, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**tasksAnswer()**](TasksApi.md#tasksAnswer) | **POST** /v1/tasks/{taskId}/answer | Answer what a task waits on — one of the choices its need lists. |
| [**tasksCreate()**](TasksApi.md#tasksCreate) | **POST** /v1/tasks | Start a task — a goal the agent carries out on its own, in a browser of its own. |
| [**tasksDelete()**](TasksApi.md#tasksDelete) | **DELETE** /v1/tasks/{taskId} | Remove a finished task; a live one is refused — stop it first. |
| [**tasksFollow()**](TasksApi.md#tasksFollow) | **GET** /v1/tasks/{taskId}/events | Follow one task live — the whole record now, then again on every move. |
| [**tasksFollowUp()**](TasksApi.md#tasksFollowUp) | **POST** /v1/tasks/{taskId}/follow-up | Follow up an ended task in the same task — it runs again with these words. |
| [**tasksGet()**](TasksApi.md#tasksGet) | **GET** /v1/tasks/{taskId} | One task — the whole record — goal, step log, what it waits on, its result — and its list row. |
| [**tasksList()**](TasksApi.md#tasksList) | **GET** /v1/tasks | Agent tasks, newest first, as list rows — no goal, no log. |
| [**tasksOpenBrowser()**](TasksApi.md#tasksOpenBrowser) | **POST** /v1/tasks/browser/open | Open the tasks&#39; own browser on this screen, to sign in to sites. |
| [**tasksResume()**](TasksApi.md#tasksResume) | **POST** /v1/tasks/{taskId}/resume | Let a paused task go on, optionally with more budget. |
| [**tasksScreen()**](TasksApi.md#tasksScreen) | **GET** /v1/tasks/{taskId}/screen | Watch — a picture of the task&#39;s browser tab now. |
| [**tasksSetApprovals()**](TasksApi.md#tasksSetApprovals) | **POST** /v1/tasks/{taskId}/approvals | Change who says yes to the task&#39;s commits — ask, auto or never — read at its next commit. |
| [**tasksShow()**](TasksApi.md#tasksShow) | **POST** /v1/tasks/show | Show a task&#39;s browser window on this computer — never from another device. |
| [**tasksSteer()**](TasksApi.md#tasksSteer) | **POST** /v1/tasks/{taskId}/steer | Tell a task something while it runs; it reads it at its next step. |
| [**tasksStop()**](TasksApi.md#tasksStop) | **POST** /v1/tasks/{taskId}/stop | Stop a task, in any state that is not already final. |
| [**tasksStream()**](TasksApi.md#tasksStream) | **GET** /v1/tasks/stream | Task changes, pushed — &#x60;hello&#x60; once, then a &#x60;task&#x60; notice whenever one is created, moves or is removed, and &#x60;text&#x60; while a task&#39;s model writes. |


## `tasksAnswer()`

```php
tasksAnswer($task_id, $tasks_answer_request): \ChatPanelSdk\Model\InlineObject2
```

Answer what a task waits on — one of the choices its need lists.

`takeover` takes done, skip or stop; `approve` takes allow, deny or stop; `question` takes reply (with text) or stop. An ask answered elsewhere or expired is a 409. An ask nobody answers within 30 minutes pauses the task — silence approves nothing.  `via: channel` marks an answer relayed from a chat app (Telegram), which is not end-to-end encrypted: it may say no to anything, but `allow` on an approval whose `commit` is always asked (pay, book, delete, signin, account, publish) or unknown is a 400 — that yes is given only in ChatPanel itself. Since 0.189.0.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$task_id = 'task_id_example'; // string
$tasks_answer_request = new \ChatPanelSdk\Model\TasksAnswerRequest(); // \ChatPanelSdk\Model\TasksAnswerRequest

try {
    $result = $apiInstance->tasksAnswer($task_id, $tasks_answer_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksAnswer: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **task_id** | **string**|  | |
| **tasks_answer_request** | [**\ChatPanelSdk\Model\TasksAnswerRequest**](../Model/TasksAnswerRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\InlineObject2**](../Model/InlineObject2.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksCreate()`

```php
tasksCreate($task_create): \ChatPanelSdk\Model\InlineObject2
```

Start a task — a goal the agent carries out on its own, in a browser of its own.

Queued at once and picked up by the gateway's task host, which runs it with every window closed and resumes it after a restart. The model is the one named here, else the gateway's `tasks.model`. A payment, a booking or sending the person's details waits for their Allow; a sign-in or a bot check shows the browser window and waits for I'm done.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$task_create = new \ChatPanelSdk\Model\TaskCreate(); // \ChatPanelSdk\Model\TaskCreate

try {
    $result = $apiInstance->tasksCreate($task_create);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksCreate: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **task_create** | [**\ChatPanelSdk\Model\TaskCreate**](../Model/TaskCreate.md)|  | |

### Return type

[**\ChatPanelSdk\Model\InlineObject2**](../Model/InlineObject2.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksDelete()`

```php
tasksDelete($task_id): \ChatPanelSdk\Model\PrefsDelete200Response
```

Remove a finished task; a live one is refused — stop it first.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$task_id = 'task_id_example'; // string

try {
    $result = $apiInstance->tasksDelete($task_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksDelete: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **task_id** | **string**|  | |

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

## `tasksFollow()`

```php
tasksFollow($task_id): string
```

Follow one task live — the whole record now, then again on every move.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$task_id = 'task_id_example'; // string

try {
    $result = $apiInstance->tasksFollow($task_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksFollow: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **task_id** | **string**|  | |

### Return type

**string**

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `text/event-stream`, `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksFollowUp()`

```php
tasksFollowUp($task_id, $tasks_follow_up_request): \ChatPanelSdk\Model\InlineObject2
```

Follow up an ended task in the same task — it runs again with these words.

A done, failed or stopped task is reopened (events agent-task.js v6): the exchange it ended on moves to `turns`, `ask` holds the new words, and it runs on its own approvals with a fresh step and time budget, its model reading the earlier turns as the conversation. A task still running, waiting or paused answers 409 — steer, answer or resume it instead. A gateway from before this route answers 404 `no such task route`.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$task_id = 'task_id_example'; // string
$tasks_follow_up_request = new \ChatPanelSdk\Model\TasksFollowUpRequest(); // \ChatPanelSdk\Model\TasksFollowUpRequest

try {
    $result = $apiInstance->tasksFollowUp($task_id, $tasks_follow_up_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksFollowUp: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **task_id** | **string**|  | |
| **tasks_follow_up_request** | [**\ChatPanelSdk\Model\TasksFollowUpRequest**](../Model/TasksFollowUpRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\InlineObject2**](../Model/InlineObject2.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksGet()`

```php
tasksGet($task_id): \ChatPanelSdk\Model\TasksGet200Response
```

One task — the whole record — goal, step log, what it waits on, its result — and its list row.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$task_id = 'task_id_example'; // string

try {
    $result = $apiInstance->tasksGet($task_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksGet: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **task_id** | **string**|  | |

### Return type

[**\ChatPanelSdk\Model\TasksGet200Response**](../Model/TasksGet200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksList()`

```php
tasksList($limit): \ChatPanelSdk\Model\TasksList200Response
```

Agent tasks, newest first, as list rows — no goal, no log.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$limit = 50; // int

try {
    $result = $apiInstance->tasksList($limit);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **limit** | **int**|  | [optional] [default to 50] |

### Return type

[**\ChatPanelSdk\Model\TasksList200Response**](../Model/TasksList200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksOpenBrowser()`

```php
tasksOpenBrowser($tasks_open_browser_request): \ChatPanelSdk\Model\TasksOpenBrowser200Response
```

Open the tasks' own browser on this screen, to sign in to sites.

Starts the gateway's separate Chrome profile SHOWN (not headless) on `url`, or a blank page, so the person signs in to the sites tasks will use; the cookies stay in that profile. No task is needed. A running task's tab is kept and reopened where it was. Local only: it acts on this computer's screen. `url` must be an http(s) address, as a task's own browser_open.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$tasks_open_browser_request = new \ChatPanelSdk\Model\TasksOpenBrowserRequest(); // \ChatPanelSdk\Model\TasksOpenBrowserRequest

try {
    $result = $apiInstance->tasksOpenBrowser($tasks_open_browser_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksOpenBrowser: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **tasks_open_browser_request** | [**\ChatPanelSdk\Model\TasksOpenBrowserRequest**](../Model/TasksOpenBrowserRequest.md)|  | [optional] |

### Return type

[**\ChatPanelSdk\Model\TasksOpenBrowser200Response**](../Model/TasksOpenBrowser200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksResume()`

```php
tasksResume($task_id, $tasks_resume_request): \ChatPanelSdk\Model\InlineObject2
```

Let a paused task go on, optionally with more budget.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$task_id = 'task_id_example'; // string
$tasks_resume_request = new \ChatPanelSdk\Model\TasksResumeRequest(); // \ChatPanelSdk\Model\TasksResumeRequest

try {
    $result = $apiInstance->tasksResume($task_id, $tasks_resume_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksResume: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **task_id** | **string**|  | |
| **tasks_resume_request** | [**\ChatPanelSdk\Model\TasksResumeRequest**](../Model/TasksResumeRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\InlineObject2**](../Model/InlineObject2.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksScreen()`

```php
tasksScreen($task_id): \SplFileObject
```

Watch — a picture of the task's browser tab now.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$task_id = 'task_id_example'; // string

try {
    $result = $apiInstance->tasksScreen($task_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksScreen: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **task_id** | **string**|  | |

### Return type

**\SplFileObject**

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `image/jpeg`, `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksSetApprovals()`

```php
tasksSetApprovals($task_id, $tasks_set_approvals_request): \ChatPanelSdk\Model\InlineObject2
```

Change who says yes to the task's commits — ask, auto or never — read at its next commit.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$task_id = 'task_id_example'; // string
$tasks_set_approvals_request = new \ChatPanelSdk\Model\TasksSetApprovalsRequest(); // \ChatPanelSdk\Model\TasksSetApprovalsRequest

try {
    $result = $apiInstance->tasksSetApprovals($task_id, $tasks_set_approvals_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksSetApprovals: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **task_id** | **string**|  | |
| **tasks_set_approvals_request** | [**\ChatPanelSdk\Model\TasksSetApprovalsRequest**](../Model/TasksSetApprovalsRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\InlineObject2**](../Model/InlineObject2.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksShow()`

```php
tasksShow($tasks_show_request): \ChatPanelSdk\Model\InlineObject2
```

Show a task's browser window on this computer — never from another device.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$tasks_show_request = new \ChatPanelSdk\Model\TasksShowRequest(); // \ChatPanelSdk\Model\TasksShowRequest

try {
    $result = $apiInstance->tasksShow($tasks_show_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksShow: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **tasks_show_request** | [**\ChatPanelSdk\Model\TasksShowRequest**](../Model/TasksShowRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\InlineObject2**](../Model/InlineObject2.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksSteer()`

```php
tasksSteer($task_id, $tasks_steer_request): \ChatPanelSdk\Model\InlineObject2
```

Tell a task something while it runs; it reads it at its next step.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$task_id = 'task_id_example'; // string
$tasks_steer_request = new \ChatPanelSdk\Model\TasksSteerRequest(); // \ChatPanelSdk\Model\TasksSteerRequest

try {
    $result = $apiInstance->tasksSteer($task_id, $tasks_steer_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksSteer: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **task_id** | **string**|  | |
| **tasks_steer_request** | [**\ChatPanelSdk\Model\TasksSteerRequest**](../Model/TasksSteerRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\InlineObject2**](../Model/InlineObject2.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksStop()`

```php
tasksStop($task_id): \ChatPanelSdk\Model\InlineObject2
```

Stop a task, in any state that is not already final.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$task_id = 'task_id_example'; // string

try {
    $result = $apiInstance->tasksStop($task_id);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksStop: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **task_id** | **string**|  | |

### Return type

[**\ChatPanelSdk\Model\InlineObject2**](../Model/InlineObject2.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `tasksStream()`

```php
tasksStream(): string
```

Task changes, pushed — `hello` once, then a `task` notice whenever one is created, moves or is removed, and `text` while a task's model writes.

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


$apiInstance = new ChatPanelSdk\Api\TasksApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->tasksStream();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TasksApi->tasksStream: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

**string**

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `text/event-stream`, `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
