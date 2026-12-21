# \TasksApi

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**tasks_answer**](TasksApi.md#tasks_answer) | **POST** /v1/tasks/{taskId}/answer | Answer what a task waits on — one of the choices its need lists.
[**tasks_create**](TasksApi.md#tasks_create) | **POST** /v1/tasks | Start a task — a goal the agent carries out on its own, in a browser of its own.
[**tasks_delete**](TasksApi.md#tasks_delete) | **DELETE** /v1/tasks/{taskId} | Remove a finished task; a live one is refused — stop it first.
[**tasks_follow**](TasksApi.md#tasks_follow) | **GET** /v1/tasks/{taskId}/events | Follow one task live — the whole record now, then again on every move.
[**tasks_follow_up**](TasksApi.md#tasks_follow_up) | **POST** /v1/tasks/{taskId}/follow-up | Follow up an ended task in the same task — it runs again with these words.
[**tasks_get**](TasksApi.md#tasks_get) | **GET** /v1/tasks/{taskId} | One task — the whole record — goal, step log, what it waits on, its result — and its list row.
[**tasks_list**](TasksApi.md#tasks_list) | **GET** /v1/tasks | Agent tasks, newest first, as list rows — no goal, no log.
[**tasks_open_browser**](TasksApi.md#tasks_open_browser) | **POST** /v1/tasks/browser/open | Open the tasks' own browser on this screen, to sign in to sites.
[**tasks_resume**](TasksApi.md#tasks_resume) | **POST** /v1/tasks/{taskId}/resume | Let a paused task go on, optionally with more budget.
[**tasks_screen**](TasksApi.md#tasks_screen) | **GET** /v1/tasks/{taskId}/screen | Watch — a picture of the task's browser tab now.
[**tasks_set_approvals**](TasksApi.md#tasks_set_approvals) | **POST** /v1/tasks/{taskId}/approvals | Change who says yes to the task's commits — ask, auto or never — read at its next commit.
[**tasks_show**](TasksApi.md#tasks_show) | **POST** /v1/tasks/show | Show a task's browser window on this computer — never from another device.
[**tasks_steer**](TasksApi.md#tasks_steer) | **POST** /v1/tasks/{taskId}/steer | Tell a task something while it runs; it reads it at its next step.
[**tasks_stop**](TasksApi.md#tasks_stop) | **POST** /v1/tasks/{taskId}/stop | Stop a task, in any state that is not already final.
[**tasks_stream**](TasksApi.md#tasks_stream) | **GET** /v1/tasks/stream | Task changes, pushed — `hello` once, then a `task` notice whenever one is created, moves or is removed, and `text` while a task's model writes.



## tasks_answer

> models::InlineObject2 tasks_answer(task_id, tasks_answer_request)
Answer what a task waits on — one of the choices its need lists.

`takeover` takes done, skip or stop; `approve` takes allow, deny or stop; `question` takes reply (with text) or stop. An ask answered elsewhere or expired is a 409. An ask nobody answers within 30 minutes pauses the task — silence approves nothing.  `via: channel` marks an answer relayed from a chat app (Telegram), which is not end-to-end encrypted: it may say no to anything, but `allow` on an approval whose `commit` is always asked (pay, book, delete, signin, account, publish) or unknown is a 400 — that yes is given only in ChatPanel itself. Since 0.189.0. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**task_id** | **String** |  | [required] |
**tasks_answer_request** | [**TasksAnswerRequest**](TasksAnswerRequest.md) |  | [required] |

### Return type

[**models::InlineObject2**](inline_object_2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_create

> models::InlineObject2 tasks_create(task_create)
Start a task — a goal the agent carries out on its own, in a browser of its own.

Queued at once and picked up by the gateway's task host, which runs it with every window closed and resumes it after a restart. The model is the one named here, else the gateway's `tasks.model`. A payment, a booking or sending the person's details waits for their Allow; a sign-in or a bot check shows the browser window and waits for I'm done. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**task_create** | [**TaskCreate**](TaskCreate.md) |  | [required] |

### Return type

[**models::InlineObject2**](inline_object_2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_delete

> models::PrefsDelete200Response tasks_delete(task_id)
Remove a finished task; a live one is refused — stop it first.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**task_id** | **String** |  | [required] |

### Return type

[**models::PrefsDelete200Response**](prefs_delete_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_follow

> String tasks_follow(task_id)
Follow one task live — the whole record now, then again on every move.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**task_id** | **String** |  | [required] |

### Return type

**String**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/event-stream, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_follow_up

> models::InlineObject2 tasks_follow_up(task_id, tasks_follow_up_request)
Follow up an ended task in the same task — it runs again with these words.

A done, failed or stopped task is reopened (events agent-task.js v6): the exchange it ended on moves to `turns`, `ask` holds the new words, and it runs on its own approvals with a fresh step and time budget, its model reading the earlier turns as the conversation. A task still running, waiting or paused answers 409 — steer, answer or resume it instead. A gateway from before this route answers 404 `no such task route`. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**task_id** | **String** |  | [required] |
**tasks_follow_up_request** | [**TasksFollowUpRequest**](TasksFollowUpRequest.md) |  | [required] |

### Return type

[**models::InlineObject2**](inline_object_2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_get

> models::TasksGet200Response tasks_get(task_id)
One task — the whole record — goal, step log, what it waits on, its result — and its list row.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**task_id** | **String** |  | [required] |

### Return type

[**models::TasksGet200Response**](tasks_get_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_list

> models::TasksList200Response tasks_list(limit)
Agent tasks, newest first, as list rows — no goal, no log.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**limit** | Option<**i32**> |  |  |[default to 50]

### Return type

[**models::TasksList200Response**](tasks_list_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_open_browser

> models::TasksOpenBrowser200Response tasks_open_browser(tasks_open_browser_request)
Open the tasks' own browser on this screen, to sign in to sites.

Starts the gateway's separate Chrome profile SHOWN (not headless) on `url`, or a blank page, so the person signs in to the sites tasks will use; the cookies stay in that profile. No task is needed. A running task's tab is kept and reopened where it was. Local only: it acts on this computer's screen. `url` must be an http(s) address, as a task's own browser_open. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**tasks_open_browser_request** | Option<[**TasksOpenBrowserRequest**](TasksOpenBrowserRequest.md)> |  |  |

### Return type

[**models::TasksOpenBrowser200Response**](tasks_openBrowser_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_resume

> models::InlineObject2 tasks_resume(task_id, tasks_resume_request)
Let a paused task go on, optionally with more budget.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**task_id** | **String** |  | [required] |
**tasks_resume_request** | [**TasksResumeRequest**](TasksResumeRequest.md) |  | [required] |

### Return type

[**models::InlineObject2**](inline_object_2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_screen

> std::path::PathBuf tasks_screen(task_id)
Watch — a picture of the task's browser tab now.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**task_id** | **String** |  | [required] |

### Return type

[**std::path::PathBuf**](std::path::PathBuf.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: image/jpeg, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_set_approvals

> models::InlineObject2 tasks_set_approvals(task_id, tasks_set_approvals_request)
Change who says yes to the task's commits — ask, auto or never — read at its next commit.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**task_id** | **String** |  | [required] |
**tasks_set_approvals_request** | [**TasksSetApprovalsRequest**](TasksSetApprovalsRequest.md) |  | [required] |

### Return type

[**models::InlineObject2**](inline_object_2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_show

> models::InlineObject2 tasks_show(tasks_show_request)
Show a task's browser window on this computer — never from another device.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**tasks_show_request** | [**TasksShowRequest**](TasksShowRequest.md) |  | [required] |

### Return type

[**models::InlineObject2**](inline_object_2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_steer

> models::InlineObject2 tasks_steer(task_id, tasks_steer_request)
Tell a task something while it runs; it reads it at its next step.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**task_id** | **String** |  | [required] |
**tasks_steer_request** | [**TasksSteerRequest**](TasksSteerRequest.md) |  | [required] |

### Return type

[**models::InlineObject2**](inline_object_2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_stop

> models::InlineObject2 tasks_stop(task_id)
Stop a task, in any state that is not already final.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**task_id** | **String** |  | [required] |

### Return type

[**models::InlineObject2**](inline_object_2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## tasks_stream

> String tasks_stream()
Task changes, pushed — `hello` once, then a `task` notice whenever one is created, moves or is removed, and `text` while a task's model writes.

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

