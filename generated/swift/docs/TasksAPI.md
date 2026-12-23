# TasksAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**tasksAnswer**](TasksAPI.md#tasksanswer) | **POST** /v1/tasks/{taskId}/answer | Answer what a task waits on — one of the choices its need lists.
[**tasksCreate**](TasksAPI.md#taskscreate) | **POST** /v1/tasks | Start a task — a goal the agent carries out on its own, in a browser of its own.
[**tasksDelete**](TasksAPI.md#tasksdelete) | **DELETE** /v1/tasks/{taskId} | Remove a finished task; a live one is refused — stop it first.
[**tasksFollow**](TasksAPI.md#tasksfollow) | **GET** /v1/tasks/{taskId}/events | Follow one task live — the whole record now, then again on every move.
[**tasksFollowUp**](TasksAPI.md#tasksfollowup) | **POST** /v1/tasks/{taskId}/follow-up | Follow up an ended task in the same task — it runs again with these words.
[**tasksGet**](TasksAPI.md#tasksget) | **GET** /v1/tasks/{taskId} | One task — the whole record — goal, step log, what it waits on, its result — and its list row.
[**tasksList**](TasksAPI.md#taskslist) | **GET** /v1/tasks | Agent tasks, newest first, as list rows — no goal, no log.
[**tasksOpenBrowser**](TasksAPI.md#tasksopenbrowser) | **POST** /v1/tasks/browser/open | Open the tasks&#39; own browser on this screen, to sign in to sites.
[**tasksResume**](TasksAPI.md#tasksresume) | **POST** /v1/tasks/{taskId}/resume | Let a paused task go on, optionally with more budget.
[**tasksScreen**](TasksAPI.md#tasksscreen) | **GET** /v1/tasks/{taskId}/screen | Watch — a picture of the task&#39;s browser tab now.
[**tasksSetApprovals**](TasksAPI.md#taskssetapprovals) | **POST** /v1/tasks/{taskId}/approvals | Change who says yes to the task&#39;s commits — ask, auto or never — read at its next commit.
[**tasksShow**](TasksAPI.md#tasksshow) | **POST** /v1/tasks/show | Show a task&#39;s browser window on this computer — never from another device.
[**tasksSteer**](TasksAPI.md#taskssteer) | **POST** /v1/tasks/{taskId}/steer | Tell a task something while it runs; it reads it at its next step.
[**tasksStop**](TasksAPI.md#tasksstop) | **POST** /v1/tasks/{taskId}/stop | Stop a task, in any state that is not already final.
[**tasksStream**](TasksAPI.md#tasksstream) | **GET** /v1/tasks/stream | Task changes, pushed — &#x60;hello&#x60; once, then a &#x60;task&#x60; notice whenever one is created, moves or is removed, and &#x60;text&#x60; while a task&#39;s model writes.


# **tasksAnswer**
```swift
    open class func tasksAnswer(taskId: String, tasksAnswerRequest: TasksAnswerRequest, completion: @escaping (_ data: InlineObject2?, _ error: Error?) -> Void)
```

Answer what a task waits on — one of the choices its need lists.

`takeover` takes done, skip or stop; `approve` takes allow, deny or stop; `question` takes reply (with text) or stop. An ask answered elsewhere or expired is a 409. An ask nobody answers within 30 minutes pauses the task — silence approves nothing.  `via: channel` marks an answer relayed from a chat app (Telegram), which is not end-to-end encrypted: it may say no to anything, but `allow` on an approval whose `commit` is always asked (pay, book, delete, signin, account, publish) or unknown is a 400 — that yes is given only in ChatPanel itself. Since 0.189.0. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let taskId = "taskId_example" // String | 
let tasksAnswerRequest = tasks_answer_request(needId: "needId_example", choice: "choice_example", text: "text_example", via: "via_example") // TasksAnswerRequest | 

// Answer what a task waits on — one of the choices its need lists.
TasksAPI.tasksAnswer(taskId: taskId, tasksAnswerRequest: tasksAnswerRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String** |  | 
 **tasksAnswerRequest** | [**TasksAnswerRequest**](TasksAnswerRequest.md) |  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksCreate**
```swift
    open class func tasksCreate(taskCreate: TaskCreate, completion: @escaping (_ data: InlineObject2?, _ error: Error?) -> Void)
```

Start a task — a goal the agent carries out on its own, in a browser of its own.

Queued at once and picked up by the gateway's task host, which runs it with every window closed and resumes it after a restart. The model is the one named here, else the gateway's `tasks.model`. A payment, a booking or sending the person's details waits for their Allow; a sign-in or a bot check shows the browser window and waits for I'm done. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let taskCreate = TaskCreate(goal: "goal_example", model: "model_example", from: "from_example", approvals: TaskApprovals(), browser: TaskBrowser(), sources: "sources_example", budget: TaskCreate_budget(steps: 123, minutes: 123)) // TaskCreate | 

// Start a task — a goal the agent carries out on its own, in a browser of its own.
TasksAPI.tasksCreate(taskCreate: taskCreate) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskCreate** | [**TaskCreate**](TaskCreate.md) |  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksDelete**
```swift
    open class func tasksDelete(taskId: String, completion: @escaping (_ data: PrefsDelete200Response?, _ error: Error?) -> Void)
```

Remove a finished task; a live one is refused — stop it first.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let taskId = "taskId_example" // String | 

// Remove a finished task; a live one is refused — stop it first.
TasksAPI.tasksDelete(taskId: taskId) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String** |  | 

### Return type

[**PrefsDelete200Response**](PrefsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksFollow**
```swift
    open class func tasksFollow(taskId: String, completion: @escaping (_ data: String?, _ error: Error?) -> Void)
```

Follow one task live — the whole record now, then again on every move.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let taskId = "taskId_example" // String | 

// Follow one task live — the whole record now, then again on every move.
TasksAPI.tasksFollow(taskId: taskId) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String** |  | 

### Return type

**String**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/event-stream, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksFollowUp**
```swift
    open class func tasksFollowUp(taskId: String, tasksFollowUpRequest: TasksFollowUpRequest, completion: @escaping (_ data: InlineObject2?, _ error: Error?) -> Void)
```

Follow up an ended task in the same task — it runs again with these words.

A done, failed or stopped task is reopened (events agent-task.js v6): the exchange it ended on moves to `turns`, `ask` holds the new words, and it runs on its own approvals with a fresh step and time budget, its model reading the earlier turns as the conversation. A task still running, waiting or paused answers 409 — steer, answer or resume it instead. A gateway from before this route answers 404 `no such task route`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let taskId = "taskId_example" // String | 
let tasksFollowUpRequest = tasks_followUp_request(text: "text_example", model: "model_example", budget: tasks_followUp_request_budget(steps: 123, minutes: 123)) // TasksFollowUpRequest | 

// Follow up an ended task in the same task — it runs again with these words.
TasksAPI.tasksFollowUp(taskId: taskId, tasksFollowUpRequest: tasksFollowUpRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String** |  | 
 **tasksFollowUpRequest** | [**TasksFollowUpRequest**](TasksFollowUpRequest.md) |  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksGet**
```swift
    open class func tasksGet(taskId: String, completion: @escaping (_ data: TasksGet200Response?, _ error: Error?) -> Void)
```

One task — the whole record — goal, step log, what it waits on, its result — and its list row.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let taskId = "taskId_example" // String | 

// One task — the whole record — goal, step log, what it waits on, its result — and its list row.
TasksAPI.tasksGet(taskId: taskId) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String** |  | 

### Return type

[**TasksGet200Response**](TasksGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksList**
```swift
    open class func tasksList(limit: Int? = nil, completion: @escaping (_ data: TasksList200Response?, _ error: Error?) -> Void)
```

Agent tasks, newest first, as list rows — no goal, no log.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let limit = 987 // Int |  (optional) (default to 50)

// Agent tasks, newest first, as list rows — no goal, no log.
TasksAPI.tasksList(limit: limit) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **Int** |  | [optional] [default to 50]

### Return type

[**TasksList200Response**](TasksList200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksOpenBrowser**
```swift
    open class func tasksOpenBrowser(tasksOpenBrowserRequest: TasksOpenBrowserRequest? = nil, completion: @escaping (_ data: TasksOpenBrowser200Response?, _ error: Error?) -> Void)
```

Open the tasks' own browser on this screen, to sign in to sites.

Starts the gateway's separate Chrome profile SHOWN (not headless) on `url`, or a blank page, so the person signs in to the sites tasks will use; the cookies stay in that profile. No task is needed. A running task's tab is kept and reopened where it was. Local only: it acts on this computer's screen. `url` must be an http(s) address, as a task's own browser_open. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let tasksOpenBrowserRequest = tasks_openBrowser_request(url: "url_example") // TasksOpenBrowserRequest |  (optional)

// Open the tasks' own browser on this screen, to sign in to sites.
TasksAPI.tasksOpenBrowser(tasksOpenBrowserRequest: tasksOpenBrowserRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tasksOpenBrowserRequest** | [**TasksOpenBrowserRequest**](TasksOpenBrowserRequest.md) |  | [optional] 

### Return type

[**TasksOpenBrowser200Response**](TasksOpenBrowser200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksResume**
```swift
    open class func tasksResume(taskId: String, tasksResumeRequest: TasksResumeRequest, completion: @escaping (_ data: InlineObject2?, _ error: Error?) -> Void)
```

Let a paused task go on, optionally with more budget.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let taskId = "taskId_example" // String | 
let tasksResumeRequest = tasks_resume_request(addSteps: 123, addMinutes: 123) // TasksResumeRequest | 

// Let a paused task go on, optionally with more budget.
TasksAPI.tasksResume(taskId: taskId, tasksResumeRequest: tasksResumeRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String** |  | 
 **tasksResumeRequest** | [**TasksResumeRequest**](TasksResumeRequest.md) |  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksScreen**
```swift
    open class func tasksScreen(taskId: String, completion: @escaping (_ data: URL?, _ error: Error?) -> Void)
```

Watch — a picture of the task's browser tab now.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let taskId = "taskId_example" // String | 

// Watch — a picture of the task's browser tab now.
TasksAPI.tasksScreen(taskId: taskId) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String** |  | 

### Return type

**URL**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: image/jpeg, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksSetApprovals**
```swift
    open class func tasksSetApprovals(taskId: String, tasksSetApprovalsRequest: TasksSetApprovalsRequest, completion: @escaping (_ data: InlineObject2?, _ error: Error?) -> Void)
```

Change who says yes to the task's commits — ask, auto or never — read at its next commit.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let taskId = "taskId_example" // String | 
let tasksSetApprovalsRequest = tasks_setApprovals_request(mode: TaskApprovals()) // TasksSetApprovalsRequest | 

// Change who says yes to the task's commits — ask, auto or never — read at its next commit.
TasksAPI.tasksSetApprovals(taskId: taskId, tasksSetApprovalsRequest: tasksSetApprovalsRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String** |  | 
 **tasksSetApprovalsRequest** | [**TasksSetApprovalsRequest**](TasksSetApprovalsRequest.md) |  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksShow**
```swift
    open class func tasksShow(tasksShowRequest: TasksShowRequest, completion: @escaping (_ data: InlineObject2?, _ error: Error?) -> Void)
```

Show a task's browser window on this computer — never from another device.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let tasksShowRequest = tasks_show_request(id: "id_example") // TasksShowRequest | 

// Show a task's browser window on this computer — never from another device.
TasksAPI.tasksShow(tasksShowRequest: tasksShowRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tasksShowRequest** | [**TasksShowRequest**](TasksShowRequest.md) |  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksSteer**
```swift
    open class func tasksSteer(taskId: String, tasksSteerRequest: TasksSteerRequest, completion: @escaping (_ data: InlineObject2?, _ error: Error?) -> Void)
```

Tell a task something while it runs; it reads it at its next step.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let taskId = "taskId_example" // String | 
let tasksSteerRequest = tasks_steer_request(text: "text_example") // TasksSteerRequest | 

// Tell a task something while it runs; it reads it at its next step.
TasksAPI.tasksSteer(taskId: taskId, tasksSteerRequest: tasksSteerRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String** |  | 
 **tasksSteerRequest** | [**TasksSteerRequest**](TasksSteerRequest.md) |  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksStop**
```swift
    open class func tasksStop(taskId: String, completion: @escaping (_ data: InlineObject2?, _ error: Error?) -> Void)
```

Stop a task, in any state that is not already final.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let taskId = "taskId_example" // String | 

// Stop a task, in any state that is not already final.
TasksAPI.tasksStop(taskId: taskId) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **taskId** | **String** |  | 

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tasksStream**
```swift
    open class func tasksStream(completion: @escaping (_ data: String?, _ error: Error?) -> Void)
```

Task changes, pushed — `hello` once, then a `task` notice whenever one is created, moves or is removed, and `text` while a task's model writes.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// Task changes, pushed — `hello` once, then a `task` notice whenever one is created, moves or is removed, and `text` while a task's model writes.
TasksAPI.tasksStream() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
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

