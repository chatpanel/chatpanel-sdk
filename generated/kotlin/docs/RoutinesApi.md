# RoutinesApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**routinesCreate**](RoutinesApi.md#routinesCreate) | **POST** /v1/routines | Make a routine — a goal the task host starts as a fresh task on a schedule. |
| [**routinesDelete**](RoutinesApi.md#routinesDelete) | **DELETE** /v1/routines/{routineId} | Delete a routine. The tasks it started stay. |
| [**routinesGet**](RoutinesApi.md#routinesGet) | **GET** /v1/routines/{routineId} | One routine, with its goal. |
| [**routinesList**](RoutinesApi.md#routinesList) | **GET** /v1/routines | Routines, oldest first, as list rows — no goal. |
| [**routinesRun**](RoutinesApi.md#routinesRun) | **POST** /v1/routines/{routineId}/run | Start a run now. The schedule stays where it was; a run still going is a 409. |
| [**routinesUpdate**](RoutinesApi.md#routinesUpdate) | **POST** /v1/routines/{routineId} | Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on. |


<a id="routinesCreate"></a>
# **routinesCreate**
> InlineObject1 routinesCreate(routineCreate)

Make a routine — a goal the task host starts as a fresh task on a schedule.

Each run is a new task (&#x60;from: schedule&#x60;) in the routine&#39;s approval mode, so its asks reach the person wherever task asks do. A routine runs at most every 15 minutes; a run whose last run is still going or waiting is skipped and the routine&#39;s &#x60;note&#x60; says so. Missed runs while the computer was off follow &#x60;onMissed&#x60;. At most 50 routines. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RoutinesApi()
val routineCreate : RoutineCreate =  // RoutineCreate | 
try {
    val result : InlineObject1 = apiInstance.routinesCreate(routineCreate)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RoutinesApi#routinesCreate")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RoutinesApi#routinesCreate")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **routineCreate** | [**RoutineCreate**](RoutineCreate.md)|  | |

### Return type

[**InlineObject1**](InlineObject1.md)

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

<a id="routinesDelete"></a>
# **routinesDelete**
> PrefsDelete200Response routinesDelete(routineId)

Delete a routine. The tasks it started stay.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RoutinesApi()
val routineId : kotlin.String = routineId_example // kotlin.String | 
try {
    val result : PrefsDelete200Response = apiInstance.routinesDelete(routineId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RoutinesApi#routinesDelete")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RoutinesApi#routinesDelete")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **routineId** | **kotlin.String**|  | |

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

<a id="routinesGet"></a>
# **routinesGet**
> InlineObject1 routinesGet(routineId)

One routine, with its goal.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RoutinesApi()
val routineId : kotlin.String = routineId_example // kotlin.String | 
try {
    val result : InlineObject1 = apiInstance.routinesGet(routineId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RoutinesApi#routinesGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RoutinesApi#routinesGet")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **routineId** | **kotlin.String**|  | |

### Return type

[**InlineObject1**](InlineObject1.md)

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

<a id="routinesList"></a>
# **routinesList**
> RoutinesList200Response routinesList()

Routines, oldest first, as list rows — no goal.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RoutinesApi()
try {
    val result : RoutinesList200Response = apiInstance.routinesList()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RoutinesApi#routinesList")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RoutinesApi#routinesList")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**RoutinesList200Response**](RoutinesList200Response.md)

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

<a id="routinesRun"></a>
# **routinesRun**
> RoutinesRun200Response routinesRun(routineId)

Start a run now. The schedule stays where it was; a run still going is a 409.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RoutinesApi()
val routineId : kotlin.String = routineId_example // kotlin.String | 
try {
    val result : RoutinesRun200Response = apiInstance.routinesRun(routineId)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RoutinesApi#routinesRun")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RoutinesApi#routinesRun")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **routineId** | **kotlin.String**|  | |

### Return type

[**RoutinesRun200Response**](RoutinesRun200Response.md)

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

<a id="routinesUpdate"></a>
# **routinesUpdate**
> InlineObject1 routinesUpdate(routineId, routinePatch)

Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.

Switching one back on, or moving its schedule, starts it from now; the runs it missed while off are not owed.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RoutinesApi()
val routineId : kotlin.String = routineId_example // kotlin.String | 
val routinePatch : RoutinePatch =  // RoutinePatch | 
try {
    val result : InlineObject1 = apiInstance.routinesUpdate(routineId, routinePatch)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RoutinesApi#routinesUpdate")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RoutinesApi#routinesUpdate")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **routineId** | **kotlin.String**|  | |
| **routinePatch** | [**RoutinePatch**](RoutinePatch.md)|  | |

### Return type

[**InlineObject1**](InlineObject1.md)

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

