# chatpanel.api.TasksApi

## Load the API package
```dart
import 'package:chatpanel/api.dart';
```

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**tasksAnswer**](TasksApi.md#tasksanswer) | **POST** /v1/tasks/{taskId}/answer | Answer what a task waits on — one of the choices its need lists.
[**tasksCreate**](TasksApi.md#taskscreate) | **POST** /v1/tasks | Start a task — a goal the agent carries out on its own, in a browser of its own.
[**tasksDelete**](TasksApi.md#tasksdelete) | **DELETE** /v1/tasks/{taskId} | Remove a finished task; a live one is refused — stop it first.
[**tasksFollow**](TasksApi.md#tasksfollow) | **GET** /v1/tasks/{taskId}/events | Follow one task live — the whole record now, then again on every move.
[**tasksFollowUp**](TasksApi.md#tasksfollowup) | **POST** /v1/tasks/{taskId}/follow-up | Follow up an ended task in the same task — it runs again with these words.
[**tasksGet**](TasksApi.md#tasksget) | **GET** /v1/tasks/{taskId} | One task — the whole record — goal, step log, what it waits on, its result — and its list row.
[**tasksList**](TasksApi.md#taskslist) | **GET** /v1/tasks | Agent tasks, newest first, as list rows — no goal, no log.
[**tasksOpenBrowser**](TasksApi.md#tasksopenbrowser) | **POST** /v1/tasks/browser/open | Open the tasks&#39; own browser on this screen, to sign in to sites.
[**tasksResume**](TasksApi.md#tasksresume) | **POST** /v1/tasks/{taskId}/resume | Let a paused task go on, optionally with more budget.
[**tasksScreen**](TasksApi.md#tasksscreen) | **GET** /v1/tasks/{taskId}/screen | Watch — a picture of the task&#39;s browser tab now.
[**tasksSetApprovals**](TasksApi.md#taskssetapprovals) | **POST** /v1/tasks/{taskId}/approvals | Change who says yes to the task&#39;s commits — ask, auto or never — read at its next commit.
[**tasksShow**](TasksApi.md#tasksshow) | **POST** /v1/tasks/show | Show a task&#39;s browser window on this computer — never from another device.
[**tasksSteer**](TasksApi.md#taskssteer) | **POST** /v1/tasks/{taskId}/steer | Tell a task something while it runs; it reads it at its next step.
[**tasksStop**](TasksApi.md#tasksstop) | **POST** /v1/tasks/{taskId}/stop | Stop a task, in any state that is not already final.
[**tasksStream**](TasksApi.md#tasksstream) | **GET** /v1/tasks/stream | Task changes, pushed — &#x60;hello&#x60; once, then a &#x60;task&#x60; notice whenever one is created, moves or is removed, and &#x60;text&#x60; while a task&#39;s model writes.


# **tasksAnswer**
> InlineObject2 tasksAnswer(taskId, tasksAnswerRequest)

Answer what a task waits on — one of the choices its need lists.

`takeover` takes done, skip or stop; `approve` takes allow, deny or stop; `question` takes reply (with text) or stop. An ask answered elsewhere or expired is a 409. An ask nobody answers within 30 minutes pauses the task — silence approves nothing.  `via: channel` marks an answer relayed from a chat app (Telegram), which is not end-to-end encrypted: it may say no to anything, but `allow` on an approval whose `commit` is always asked (pay, book, delete, signin, account, publish) or unknown is a 400 — that yes is given only in ChatPanel itself. Since 0.189.0. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final String taskId = taskId_example; // String | 
final TasksAnswerRequest tasksAnswerRequest = ; // TasksAnswerRequest | 

try {
    final response = api.tasksAnswer(taskId, tasksAnswerRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksAnswer: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String**|  | 
 **tasksAnswerRequest** | [**TasksAnswerRequest**](TasksAnswerRequest.md)|  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksCreate**
> InlineObject2 tasksCreate(taskCreate)

Start a task — a goal the agent carries out on its own, in a browser of its own.

Queued at once and picked up by the gateway's task host, which runs it with every window closed and resumes it after a restart. The model is the one named here, else the gateway's `tasks.model`. A payment, a booking or sending the person's details waits for their Allow; a sign-in or a bot check shows the browser window and waits for I'm done. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final TaskCreate taskCreate = ; // TaskCreate | 

try {
    final response = api.tasksCreate(taskCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskCreate** | [**TaskCreate**](TaskCreate.md)|  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksDelete**
> PrefsDelete200Response tasksDelete(taskId)

Remove a finished task; a live one is refused — stop it first.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final String taskId = taskId_example; // String | 

try {
    final response = api.tasksDelete(taskId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String**|  | 

### Return type

[**PrefsDelete200Response**](PrefsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksFollow**
> String tasksFollow(taskId)

Follow one task live — the whole record now, then again on every move.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final String taskId = taskId_example; // String | 

try {
    final response = api.tasksFollow(taskId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksFollow: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String**|  | 

### Return type

**String**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/event-stream, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksFollowUp**
> InlineObject2 tasksFollowUp(taskId, tasksFollowUpRequest)

Follow up an ended task in the same task — it runs again with these words.

A done, failed or stopped task is reopened (events agent-task.js v6): the exchange it ended on moves to `turns`, `ask` holds the new words, and it runs on its own approvals with a fresh step and time budget, its model reading the earlier turns as the conversation. A task still running, waiting or paused answers 409 — steer, answer or resume it instead. A gateway from before this route answers 404 `no such task route`. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final String taskId = taskId_example; // String | 
final TasksFollowUpRequest tasksFollowUpRequest = ; // TasksFollowUpRequest | 

try {
    final response = api.tasksFollowUp(taskId, tasksFollowUpRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksFollowUp: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String**|  | 
 **tasksFollowUpRequest** | [**TasksFollowUpRequest**](TasksFollowUpRequest.md)|  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksGet**
> TasksGet200Response tasksGet(taskId)

One task — the whole record — goal, step log, what it waits on, its result — and its list row.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final String taskId = taskId_example; // String | 

try {
    final response = api.tasksGet(taskId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String**|  | 

### Return type

[**TasksGet200Response**](TasksGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksList**
> TasksList200Response tasksList(limit)

Agent tasks, newest first, as list rows — no goal, no log.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final int limit = 56; // int | 

try {
    final response = api.tasksList(limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**|  | [optional] [default to 50]

### Return type

[**TasksList200Response**](TasksList200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksOpenBrowser**
> TasksOpenBrowser200Response tasksOpenBrowser(tasksOpenBrowserRequest)

Open the tasks' own browser on this screen, to sign in to sites.

Starts the gateway's separate Chrome profile SHOWN (not headless) on `url`, or a blank page, so the person signs in to the sites tasks will use; the cookies stay in that profile. No task is needed. A running task's tab is kept and reopened where it was. Local only: it acts on this computer's screen. `url` must be an http(s) address, as a task's own browser_open. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final TasksOpenBrowserRequest tasksOpenBrowserRequest = ; // TasksOpenBrowserRequest | 

try {
    final response = api.tasksOpenBrowser(tasksOpenBrowserRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksOpenBrowser: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tasksOpenBrowserRequest** | [**TasksOpenBrowserRequest**](TasksOpenBrowserRequest.md)|  | [optional] 

### Return type

[**TasksOpenBrowser200Response**](TasksOpenBrowser200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksResume**
> InlineObject2 tasksResume(taskId, tasksResumeRequest)

Let a paused task go on, optionally with more budget.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final String taskId = taskId_example; // String | 
final TasksResumeRequest tasksResumeRequest = ; // TasksResumeRequest | 

try {
    final response = api.tasksResume(taskId, tasksResumeRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksResume: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String**|  | 
 **tasksResumeRequest** | [**TasksResumeRequest**](TasksResumeRequest.md)|  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksScreen**
> Uint8List tasksScreen(taskId)

Watch — a picture of the task's browser tab now.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final String taskId = taskId_example; // String | 

try {
    final response = api.tasksScreen(taskId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksScreen: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String**|  | 

### Return type

[**Uint8List**](Uint8List.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: image/jpeg, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksSetApprovals**
> InlineObject2 tasksSetApprovals(taskId, tasksSetApprovalsRequest)

Change who says yes to the task's commits — ask, auto or never — read at its next commit.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final String taskId = taskId_example; // String | 
final TasksSetApprovalsRequest tasksSetApprovalsRequest = ; // TasksSetApprovalsRequest | 

try {
    final response = api.tasksSetApprovals(taskId, tasksSetApprovalsRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksSetApprovals: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String**|  | 
 **tasksSetApprovalsRequest** | [**TasksSetApprovalsRequest**](TasksSetApprovalsRequest.md)|  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksShow**
> InlineObject2 tasksShow(tasksShowRequest)

Show a task's browser window on this computer — never from another device.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final TasksShowRequest tasksShowRequest = ; // TasksShowRequest | 

try {
    final response = api.tasksShow(tasksShowRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksShow: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tasksShowRequest** | [**TasksShowRequest**](TasksShowRequest.md)|  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksSteer**
> InlineObject2 tasksSteer(taskId, tasksSteerRequest)

Tell a task something while it runs; it reads it at its next step.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final String taskId = taskId_example; // String | 
final TasksSteerRequest tasksSteerRequest = ; // TasksSteerRequest | 

try {
    final response = api.tasksSteer(taskId, tasksSteerRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksSteer: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String**|  | 
 **tasksSteerRequest** | [**TasksSteerRequest**](TasksSteerRequest.md)|  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksStop**
> InlineObject2 tasksStop(taskId)

Stop a task, in any state that is not already final.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();
final String taskId = taskId_example; // String | 

try {
    final response = api.tasksStop(taskId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksStop: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String**|  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksStream**
> String tasksStream()

Task changes, pushed — `hello` once, then a `task` notice whenever one is created, moves or is removed, and `text` while a task's model writes.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getTasksApi();

try {
    final response = api.tasksStream();
    print(response);
} on DioException catch (e) {
    print('Exception when calling TasksApi->tasksStream: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**String**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/event-stream, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

