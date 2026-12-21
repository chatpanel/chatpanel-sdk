# TasksApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**tasksAnswer**](TasksApi.md#tasksAnswer) | **POST** /v1/tasks/{taskId}/answer | Answer what a task waits on — one of the choices its need lists. |
| [**tasksCreate**](TasksApi.md#tasksCreate) | **POST** /v1/tasks | Start a task — a goal the agent carries out on its own, in a browser of its own. |
| [**tasksDelete**](TasksApi.md#tasksDelete) | **DELETE** /v1/tasks/{taskId} | Remove a finished task; a live one is refused — stop it first. |
| [**tasksFollow**](TasksApi.md#tasksFollow) | **GET** /v1/tasks/{taskId}/events | Follow one task live — the whole record now, then again on every move. |
| [**tasksFollowUp**](TasksApi.md#tasksFollowUp) | **POST** /v1/tasks/{taskId}/follow-up | Follow up an ended task in the same task — it runs again with these words. |
| [**tasksGet**](TasksApi.md#tasksGet) | **GET** /v1/tasks/{taskId} | One task — the whole record — goal, step log, what it waits on, its result — and its list row. |
| [**tasksList**](TasksApi.md#tasksList) | **GET** /v1/tasks | Agent tasks, newest first, as list rows — no goal, no log. |
| [**tasksOpenBrowser**](TasksApi.md#tasksOpenBrowser) | **POST** /v1/tasks/browser/open | Open the tasks&#39; own browser on this screen, to sign in to sites. |
| [**tasksResume**](TasksApi.md#tasksResume) | **POST** /v1/tasks/{taskId}/resume | Let a paused task go on, optionally with more budget. |
| [**tasksScreen**](TasksApi.md#tasksScreen) | **GET** /v1/tasks/{taskId}/screen | Watch — a picture of the task&#39;s browser tab now. |
| [**tasksSetApprovals**](TasksApi.md#tasksSetApprovals) | **POST** /v1/tasks/{taskId}/approvals | Change who says yes to the task&#39;s commits — ask, auto or never — read at its next commit. |
| [**tasksShow**](TasksApi.md#tasksShow) | **POST** /v1/tasks/show | Show a task&#39;s browser window on this computer — never from another device. |
| [**tasksSteer**](TasksApi.md#tasksSteer) | **POST** /v1/tasks/{taskId}/steer | Tell a task something while it runs; it reads it at its next step. |
| [**tasksStop**](TasksApi.md#tasksStop) | **POST** /v1/tasks/{taskId}/stop | Stop a task, in any state that is not already final. |
| [**tasksStream**](TasksApi.md#tasksStream) | **GET** /v1/tasks/stream | Task changes, pushed — &#x60;hello&#x60; once, then a &#x60;task&#x60; notice whenever one is created, moves or is removed, and &#x60;text&#x60; while a task&#39;s model writes. |


<a id="tasksAnswer"></a>
# **tasksAnswer**
> InlineObject2 tasksAnswer(taskId, tasksAnswerRequest)

Answer what a task waits on — one of the choices its need lists.

&#x60;takeover&#x60; takes done, skip or stop; &#x60;approve&#x60; takes allow, deny or stop; &#x60;question&#x60; takes reply (with text) or stop. An ask answered elsewhere or expired is a 409. An ask nobody answers within 30 minutes pauses the task — silence approves nothing.  &#x60;via: channel&#x60; marks an answer relayed from a chat app (Telegram), which is not end-to-end encrypted: it may say no to anything, but &#x60;allow&#x60; on an approval whose &#x60;commit&#x60; is always asked (pay, book, delete, signin, account, publish) or unknown is a 400 — that yes is given only in ChatPanel itself. Since 0.189.0. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val taskId : kotlin.String = taskId_example // kotlin.String | 
val tasksAnswerRequest : TasksAnswerRequest =  // TasksAnswerRequest | 
try {
    val result : InlineObject2 = apiInstance.tasksAnswer(taskId, tasksAnswerRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksAnswer")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksAnswer")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **taskId** | **kotlin.String**|  | |
| **tasksAnswerRequest** | [**TasksAnswerRequest**](TasksAnswerRequest.md)|  | |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="tasksCreate"></a>
# **tasksCreate**
> InlineObject2 tasksCreate(taskCreate)

Start a task — a goal the agent carries out on its own, in a browser of its own.

Queued at once and picked up by the gateway&#39;s task host, which runs it with every window closed and resumes it after a restart. The model is the one named here, else the gateway&#39;s &#x60;tasks.model&#x60;. A payment, a booking or sending the person&#39;s details waits for their Allow; a sign-in or a bot check shows the browser window and waits for I&#39;m done. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val taskCreate : TaskCreate =  // TaskCreate | 
try {
    val result : InlineObject2 = apiInstance.tasksCreate(taskCreate)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksCreate")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksCreate")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **taskCreate** | [**TaskCreate**](TaskCreate.md)|  | |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="tasksDelete"></a>
# **tasksDelete**
> PrefsDelete200Response tasksDelete(taskId)

Remove a finished task; a live one is refused — stop it first.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val taskId : kotlin.String = taskId_example // kotlin.String | 
try {
    val result : PrefsDelete200Response = apiInstance.tasksDelete(taskId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksDelete")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksDelete")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **taskId** | **kotlin.String**|  | |

### Return type

[**PrefsDelete200Response**](PrefsDelete200Response.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="tasksFollow"></a>
# **tasksFollow**
> kotlin.String tasksFollow(taskId)

Follow one task live — the whole record now, then again on every move.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val taskId : kotlin.String = taskId_example // kotlin.String | 
try {
    val result : kotlin.String = apiInstance.tasksFollow(taskId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksFollow")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksFollow")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **taskId** | **kotlin.String**|  | |

### Return type

**kotlin.String**

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="tasksFollowUp"></a>
# **tasksFollowUp**
> InlineObject2 tasksFollowUp(taskId, tasksFollowUpRequest)

Follow up an ended task in the same task — it runs again with these words.

A done, failed or stopped task is reopened (events agent-task.js v6): the exchange it ended on moves to &#x60;turns&#x60;, &#x60;ask&#x60; holds the new words, and it runs on its own approvals with a fresh step and time budget, its model reading the earlier turns as the conversation. A task still running, waiting or paused answers 409 — steer, answer or resume it instead. A gateway from before this route answers 404 &#x60;no such task route&#x60;. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val taskId : kotlin.String = taskId_example // kotlin.String | 
val tasksFollowUpRequest : TasksFollowUpRequest =  // TasksFollowUpRequest | 
try {
    val result : InlineObject2 = apiInstance.tasksFollowUp(taskId, tasksFollowUpRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksFollowUp")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksFollowUp")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **taskId** | **kotlin.String**|  | |
| **tasksFollowUpRequest** | [**TasksFollowUpRequest**](TasksFollowUpRequest.md)|  | |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="tasksGet"></a>
# **tasksGet**
> TasksGet200Response tasksGet(taskId)

One task — the whole record — goal, step log, what it waits on, its result — and its list row.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val taskId : kotlin.String = taskId_example // kotlin.String | 
try {
    val result : TasksGet200Response = apiInstance.tasksGet(taskId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksGet")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **taskId** | **kotlin.String**|  | |

### Return type

[**TasksGet200Response**](TasksGet200Response.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="tasksList"></a>
# **tasksList**
> TasksList200Response tasksList(limit)

Agent tasks, newest first, as list rows — no goal, no log.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val limit : kotlin.Int = 56 // kotlin.Int | 
try {
    val result : TasksList200Response = apiInstance.tasksList(limit)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksList")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksList")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **limit** | **kotlin.Int**|  | [optional] [default to 50] |

### Return type

[**TasksList200Response**](TasksList200Response.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="tasksOpenBrowser"></a>
# **tasksOpenBrowser**
> TasksOpenBrowser200Response tasksOpenBrowser(tasksOpenBrowserRequest)

Open the tasks&#39; own browser on this screen, to sign in to sites.

Starts the gateway&#39;s separate Chrome profile SHOWN (not headless) on &#x60;url&#x60;, or a blank page, so the person signs in to the sites tasks will use; the cookies stay in that profile. No task is needed. A running task&#39;s tab is kept and reopened where it was. Local only: it acts on this computer&#39;s screen. &#x60;url&#x60; must be an http(s) address, as a task&#39;s own browser_open. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val tasksOpenBrowserRequest : TasksOpenBrowserRequest =  // TasksOpenBrowserRequest | 
try {
    val result : TasksOpenBrowser200Response = apiInstance.tasksOpenBrowser(tasksOpenBrowserRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksOpenBrowser")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksOpenBrowser")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **tasksOpenBrowserRequest** | [**TasksOpenBrowserRequest**](TasksOpenBrowserRequest.md)|  | [optional] |

### Return type

[**TasksOpenBrowser200Response**](TasksOpenBrowser200Response.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="tasksResume"></a>
# **tasksResume**
> InlineObject2 tasksResume(taskId, tasksResumeRequest)

Let a paused task go on, optionally with more budget.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val taskId : kotlin.String = taskId_example // kotlin.String | 
val tasksResumeRequest : TasksResumeRequest =  // TasksResumeRequest | 
try {
    val result : InlineObject2 = apiInstance.tasksResume(taskId, tasksResumeRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksResume")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksResume")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **taskId** | **kotlin.String**|  | |
| **tasksResumeRequest** | [**TasksResumeRequest**](TasksResumeRequest.md)|  | |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="tasksScreen"></a>
# **tasksScreen**
> java.io.File tasksScreen(taskId)

Watch — a picture of the task&#39;s browser tab now.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val taskId : kotlin.String = taskId_example // kotlin.String | 
try {
    val result : java.io.File = apiInstance.tasksScreen(taskId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksScreen")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksScreen")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **taskId** | **kotlin.String**|  | |

### Return type

[**java.io.File**](java.io.File.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="tasksSetApprovals"></a>
# **tasksSetApprovals**
> InlineObject2 tasksSetApprovals(taskId, tasksSetApprovalsRequest)

Change who says yes to the task&#39;s commits — ask, auto or never — read at its next commit.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val taskId : kotlin.String = taskId_example // kotlin.String | 
val tasksSetApprovalsRequest : TasksSetApprovalsRequest =  // TasksSetApprovalsRequest | 
try {
    val result : InlineObject2 = apiInstance.tasksSetApprovals(taskId, tasksSetApprovalsRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksSetApprovals")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksSetApprovals")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **taskId** | **kotlin.String**|  | |
| **tasksSetApprovalsRequest** | [**TasksSetApprovalsRequest**](TasksSetApprovalsRequest.md)|  | |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="tasksShow"></a>
# **tasksShow**
> InlineObject2 tasksShow(tasksShowRequest)

Show a task&#39;s browser window on this computer — never from another device.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val tasksShowRequest : TasksShowRequest =  // TasksShowRequest | 
try {
    val result : InlineObject2 = apiInstance.tasksShow(tasksShowRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksShow")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksShow")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **tasksShowRequest** | [**TasksShowRequest**](TasksShowRequest.md)|  | |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="tasksSteer"></a>
# **tasksSteer**
> InlineObject2 tasksSteer(taskId, tasksSteerRequest)

Tell a task something while it runs; it reads it at its next step.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val taskId : kotlin.String = taskId_example // kotlin.String | 
val tasksSteerRequest : TasksSteerRequest =  // TasksSteerRequest | 
try {
    val result : InlineObject2 = apiInstance.tasksSteer(taskId, tasksSteerRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksSteer")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksSteer")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **taskId** | **kotlin.String**|  | |
| **tasksSteerRequest** | [**TasksSteerRequest**](TasksSteerRequest.md)|  | |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="tasksStop"></a>
# **tasksStop**
> InlineObject2 tasksStop(taskId)

Stop a task, in any state that is not already final.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
val taskId : kotlin.String = taskId_example // kotlin.String | 
try {
    val result : InlineObject2 = apiInstance.tasksStop(taskId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksStop")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksStop")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **taskId** | **kotlin.String**|  | |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="tasksStream"></a>
# **tasksStream**
> kotlin.String tasksStream()

Task changes, pushed — &#x60;hello&#x60; once, then a &#x60;task&#x60; notice whenever one is created, moves or is removed, and &#x60;text&#x60; while a task&#39;s model writes.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = TasksApi()
try {
    val result : kotlin.String = apiInstance.tasksStream()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TasksApi#tasksStream")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TasksApi#tasksStream")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**kotlin.String**

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

