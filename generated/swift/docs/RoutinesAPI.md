# RoutinesAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**routinesCreate**](RoutinesAPI.md#routinescreate) | **POST** /v1/routines | Make a routine — a goal the task host starts as a fresh task on a schedule.
[**routinesDelete**](RoutinesAPI.md#routinesdelete) | **DELETE** /v1/routines/{routineId} | Delete a routine. The tasks it started stay.
[**routinesGet**](RoutinesAPI.md#routinesget) | **GET** /v1/routines/{routineId} | One routine, with its goal.
[**routinesList**](RoutinesAPI.md#routineslist) | **GET** /v1/routines | Routines, oldest first, as list rows — no goal.
[**routinesRun**](RoutinesAPI.md#routinesrun) | **POST** /v1/routines/{routineId}/run | Start a run now. The schedule stays where it was; a run still going is a 409.
[**routinesUpdate**](RoutinesAPI.md#routinesupdate) | **POST** /v1/routines/{routineId} | Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.


# **routinesCreate**
```swift
    open class func routinesCreate(routineCreate: RoutineCreate, completion: @escaping (_ data: InlineObject1?, _ error: Error?) -> Void)
```

Make a routine — a goal the task host starts as a fresh task on a schedule.

Each run is a new task (`from: schedule`) in the routine's approval mode, so its asks reach the person wherever task asks do. A routine runs at most every 15 minutes; a run whose last run is still going or waiting is skipped and the routine's `note` says so. Missed runs while the computer was off follow `onMissed`. At most 50 routines. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let routineCreate = RoutineCreate(goal: "goal_example", schedule: Schedule(kind: "kind_example", at: 123, everyMs: 123, hour: 123, minute: 123, weekday: 123, weekdaysOnly: false, expr: "expr_example"), approvals: TaskApprovals(), model: "model_example", onMissed: "onMissed_example", budget: tasks_followUp_request_budget(steps: 123, minutes: 123)) // RoutineCreate | 

// Make a routine — a goal the task host starts as a fresh task on a schedule.
RoutinesAPI.routinesCreate(routineCreate: routineCreate) { (response, error) in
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
 **routineCreate** | [**RoutineCreate**](RoutineCreate.md) |  | 

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **routinesDelete**
```swift
    open class func routinesDelete(routineId: String, completion: @escaping (_ data: PrefsDelete200Response?, _ error: Error?) -> Void)
```

Delete a routine. The tasks it started stay.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let routineId = "routineId_example" // String | 

// Delete a routine. The tasks it started stay.
RoutinesAPI.routinesDelete(routineId: routineId) { (response, error) in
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
 **routineId** | **String** |  | 

### Return type

[**PrefsDelete200Response**](PrefsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **routinesGet**
```swift
    open class func routinesGet(routineId: String, completion: @escaping (_ data: InlineObject1?, _ error: Error?) -> Void)
```

One routine, with its goal.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let routineId = "routineId_example" // String | 

// One routine, with its goal.
RoutinesAPI.routinesGet(routineId: routineId) { (response, error) in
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
 **routineId** | **String** |  | 

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **routinesList**
```swift
    open class func routinesList(completion: @escaping (_ data: RoutinesList200Response?, _ error: Error?) -> Void)
```

Routines, oldest first, as list rows — no goal.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// Routines, oldest first, as list rows — no goal.
RoutinesAPI.routinesList() { (response, error) in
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

[**RoutinesList200Response**](RoutinesList200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **routinesRun**
```swift
    open class func routinesRun(routineId: String, completion: @escaping (_ data: RoutinesRun200Response?, _ error: Error?) -> Void)
```

Start a run now. The schedule stays where it was; a run still going is a 409.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let routineId = "routineId_example" // String | 

// Start a run now. The schedule stays where it was; a run still going is a 409.
RoutinesAPI.routinesRun(routineId: routineId) { (response, error) in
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
 **routineId** | **String** |  | 

### Return type

[**RoutinesRun200Response**](RoutinesRun200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **routinesUpdate**
```swift
    open class func routinesUpdate(routineId: String, routinePatch: RoutinePatch, completion: @escaping (_ data: InlineObject1?, _ error: Error?) -> Void)
```

Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.

Switching one back on, or moving its schedule, starts it from now; the runs it missed while off are not owed.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let routineId = "routineId_example" // String | 
let routinePatch = RoutinePatch(goal: "goal_example", schedule: Schedule(kind: "kind_example", at: 123, everyMs: 123, hour: 123, minute: 123, weekday: 123, weekdaysOnly: false, expr: "expr_example"), approvals: TaskApprovals(), model: "model_example", onMissed: "onMissed_example", enabled: false, budget: tasks_followUp_request_budget(steps: 123, minutes: 123)) // RoutinePatch | 

// Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.
RoutinesAPI.routinesUpdate(routineId: routineId, routinePatch: routinePatch) { (response, error) in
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
 **routineId** | **String** |  | 
 **routinePatch** | [**RoutinePatch**](RoutinePatch.md) |  | 

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

