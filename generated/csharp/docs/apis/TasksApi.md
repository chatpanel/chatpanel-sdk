# ChatPanel.Sdk.Api.TasksApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**TasksAnswer**](TasksApi.md#tasksanswer) | **POST** /v1/tasks/{taskId}/answer | Answer what a task waits on — one of the choices its need lists. |
| [**TasksCreate**](TasksApi.md#taskscreate) | **POST** /v1/tasks | Start a task — a goal the agent carries out on its own, in a browser of its own. |
| [**TasksDelete**](TasksApi.md#tasksdelete) | **DELETE** /v1/tasks/{taskId} | Remove a finished task; a live one is refused — stop it first. |
| [**TasksFollow**](TasksApi.md#tasksfollow) | **GET** /v1/tasks/{taskId}/events | Follow one task live — the whole record now, then again on every move. |
| [**TasksFollowUp**](TasksApi.md#tasksfollowup) | **POST** /v1/tasks/{taskId}/follow-up | Follow up an ended task in the same task — it runs again with these words. |
| [**TasksGet**](TasksApi.md#tasksget) | **GET** /v1/tasks/{taskId} | One task — the whole record — goal, step log, what it waits on, its result — and its list row. |
| [**TasksList**](TasksApi.md#taskslist) | **GET** /v1/tasks | Agent tasks, newest first, as list rows — no goal, no log. |
| [**TasksOpenBrowser**](TasksApi.md#tasksopenbrowser) | **POST** /v1/tasks/browser/open | Open the tasks&#39; own browser on this screen, to sign in to sites. |
| [**TasksResume**](TasksApi.md#tasksresume) | **POST** /v1/tasks/{taskId}/resume | Let a paused task go on, optionally with more budget. |
| [**TasksScreen**](TasksApi.md#tasksscreen) | **GET** /v1/tasks/{taskId}/screen | Watch — a picture of the task&#39;s browser tab now. |
| [**TasksSetApprovals**](TasksApi.md#taskssetapprovals) | **POST** /v1/tasks/{taskId}/approvals | Change who says yes to the task&#39;s commits — ask, auto or never — read at its next commit. |
| [**TasksShow**](TasksApi.md#tasksshow) | **POST** /v1/tasks/show | Show a task&#39;s browser window on this computer — never from another device. |
| [**TasksSteer**](TasksApi.md#taskssteer) | **POST** /v1/tasks/{taskId}/steer | Tell a task something while it runs; it reads it at its next step. |
| [**TasksStop**](TasksApi.md#tasksstop) | **POST** /v1/tasks/{taskId}/stop | Stop a task, in any state that is not already final. |
| [**TasksStream**](TasksApi.md#tasksstream) | **GET** /v1/tasks/stream | Task changes, pushed — &#x60;hello&#x60; once, then a &#x60;task&#x60; notice whenever one is created, moves or is removed, and &#x60;text&#x60; while a task&#39;s model writes. |

<a id="tasksanswer"></a>
# **TasksAnswer**
> InlineObject2 TasksAnswer (string taskId, TasksAnswerRequest tasksAnswerRequest)

Answer what a task waits on — one of the choices its need lists.

`takeover` takes done, skip or stop; `approve` takes allow, deny or stop; `question` takes reply (with text) or stop. An ask answered elsewhere or expired is a 409. An ask nobody answers within 30 minutes pauses the task — silence approves nothing.  `via: channel` marks an answer relayed from a chat app (Telegram), which is not end-to-end encrypted: it may say no to anything, but `allow` on an approval whose `commit` is always asked (pay, book, delete, signin, account, publish) or unknown is a 400 — that yes is given only in ChatPanel itself. Since 0.189.0. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **taskId** | **string** |  |  |
| **tasksAnswerRequest** | [**TasksAnswerRequest**](TasksAnswerRequest.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The task&#39;s list row after the change. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="taskscreate"></a>
# **TasksCreate**
> InlineObject2 TasksCreate (TaskCreate taskCreate)

Start a task — a goal the agent carries out on its own, in a browser of its own.

Queued at once and picked up by the gateway's task host, which runs it with every window closed and resumes it after a restart. The model is the one named here, else the gateway's `tasks.model`. A payment, a booking or sending the person's details waits for their Allow; a sign-in or a bot check shows the browser window and waits for I'm done. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **taskCreate** | [**TaskCreate**](TaskCreate.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The task&#39;s list row after the change. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="tasksdelete"></a>
# **TasksDelete**
> PrefsDelete200Response TasksDelete (string taskId)

Remove a finished task; a live one is refused — stop it first.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **taskId** | **string** |  |  |

### Return type

[**PrefsDelete200Response**](PrefsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Whether the record existed. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="tasksfollow"></a>
# **TasksFollow**
> string TasksFollow (string taskId)

Follow one task live — the whole record now, then again on every move.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **taskId** | **string** |  |  |

### Return type

**string**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/event-stream, application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | &#x60;data: { type: task, task, summary }&#x60; per move; a comment ping every 25 s. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="tasksfollowup"></a>
# **TasksFollowUp**
> InlineObject2 TasksFollowUp (string taskId, TasksFollowUpRequest tasksFollowUpRequest)

Follow up an ended task in the same task — it runs again with these words.

A done, failed or stopped task is reopened (events agent-task.js v6): the exchange it ended on moves to `turns`, `ask` holds the new words, and it runs on its own approvals with a fresh step and time budget, its model reading the earlier turns as the conversation. A task still running, waiting or paused answers 409 — steer, answer or resume it instead. A gateway from before this route answers 404 `no such task route`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **taskId** | **string** |  |  |
| **tasksFollowUpRequest** | [**TasksFollowUpRequest**](TasksFollowUpRequest.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The task&#39;s list row after the change. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="tasksget"></a>
# **TasksGet**
> TasksGet200Response TasksGet (string taskId)

One task — the whole record — goal, step log, what it waits on, its result — and its list row.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **taskId** | **string** |  |  |

### Return type

[**TasksGet200Response**](TasksGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The task. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="taskslist"></a>
# **TasksList**
> TasksList200Response TasksList (int limit = null)

Agent tasks, newest first, as list rows — no goal, no log.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **limit** | **int** |  | [optional] [default to 50] |

### Return type

[**TasksList200Response**](TasksList200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Tasks, and whether the agent browser is there to run them. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="tasksopenbrowser"></a>
# **TasksOpenBrowser**
> TasksOpenBrowser200Response TasksOpenBrowser (TasksOpenBrowserRequest tasksOpenBrowserRequest = null)

Open the tasks' own browser on this screen, to sign in to sites.

Starts the gateway's separate Chrome profile SHOWN (not headless) on `url`, or a blank page, so the person signs in to the sites tasks will use; the cookies stay in that profile. No task is needed. A running task's tab is kept and reopened where it was. Local only: it acts on this computer's screen. `url` must be an http(s) address, as a task's own browser_open. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **tasksOpenBrowserRequest** | [**TasksOpenBrowserRequest**](TasksOpenBrowserRequest.md) |  | [optional]  |

### Return type

[**TasksOpenBrowser200Response**](TasksOpenBrowser200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The window is open. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="tasksresume"></a>
# **TasksResume**
> InlineObject2 TasksResume (string taskId, TasksResumeRequest tasksResumeRequest)

Let a paused task go on, optionally with more budget.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **taskId** | **string** |  |  |
| **tasksResumeRequest** | [**TasksResumeRequest**](TasksResumeRequest.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The task&#39;s list row after the change. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="tasksscreen"></a>
# **TasksScreen**
> System.IO.Stream TasksScreen (string taskId)

Watch — a picture of the task's browser tab now.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **taskId** | **string** |  |  |

### Return type

**System.IO.Stream**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: image/jpeg, application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | A JPEG of the tab. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="taskssetapprovals"></a>
# **TasksSetApprovals**
> InlineObject2 TasksSetApprovals (string taskId, TasksSetApprovalsRequest tasksSetApprovalsRequest)

Change who says yes to the task's commits — ask, auto or never — read at its next commit.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **taskId** | **string** |  |  |
| **tasksSetApprovalsRequest** | [**TasksSetApprovalsRequest**](TasksSetApprovalsRequest.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The task&#39;s list row after the change. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="tasksshow"></a>
# **TasksShow**
> InlineObject2 TasksShow (TasksShowRequest tasksShowRequest)

Show a task's browser window on this computer — never from another device.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **tasksShowRequest** | [**TasksShowRequest**](TasksShowRequest.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The task&#39;s list row after the change. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="taskssteer"></a>
# **TasksSteer**
> InlineObject2 TasksSteer (string taskId, TasksSteerRequest tasksSteerRequest)

Tell a task something while it runs; it reads it at its next step.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **taskId** | **string** |  |  |
| **tasksSteerRequest** | [**TasksSteerRequest**](TasksSteerRequest.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The task&#39;s list row after the change. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="tasksstop"></a>
# **TasksStop**
> InlineObject2 TasksStop (string taskId)

Stop a task, in any state that is not already final.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **taskId** | **string** |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The task&#39;s list row after the change. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="tasksstream"></a>
# **TasksStream**
> string TasksStream ()

Task changes, pushed — `hello` once, then a `task` notice whenever one is created, moves or is removed, and `text` while a task's model writes.


### Parameters
This endpoint does not need any parameter.
### Return type

**string**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/event-stream, application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | &#x60;data: { type: hello, at }&#x60;, then &#x60;data: { type: task, id, removed }&#x60; per change and &#x60;data: { type: text, id, text }&#x60; while a task&#39;s model writes (0.191.0+); a comment ping every 25 s. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

