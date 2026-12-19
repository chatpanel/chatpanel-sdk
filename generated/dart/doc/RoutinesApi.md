# chatpanel.api.RoutinesApi

## Load the API package
```dart
import 'package:chatpanel/api.dart';
```

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**routinesCreate**](RoutinesApi.md#routinescreate) | **POST** /v1/routines | Make a routine — a goal the task host starts as a fresh task on a schedule.
[**routinesDelete**](RoutinesApi.md#routinesdelete) | **DELETE** /v1/routines/{routineId} | Delete a routine. The tasks it started stay.
[**routinesGet**](RoutinesApi.md#routinesget) | **GET** /v1/routines/{routineId} | One routine, with its goal.
[**routinesList**](RoutinesApi.md#routineslist) | **GET** /v1/routines | Routines, oldest first, as list rows — no goal.
[**routinesRun**](RoutinesApi.md#routinesrun) | **POST** /v1/routines/{routineId}/run | Start a run now. The schedule stays where it was; a run still going is a 409.
[**routinesUpdate**](RoutinesApi.md#routinesupdate) | **POST** /v1/routines/{routineId} | Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.


# **routinesCreate**
> InlineObject1 routinesCreate(routineCreate)

Make a routine — a goal the task host starts as a fresh task on a schedule.

Each run is a new task (`from: schedule`) in the routine's approval mode, so its asks reach the person wherever task asks do. A routine runs at most every 15 minutes; a run whose last run is still going or waiting is skipped and the routine's `note` says so. Missed runs while the computer was off follow `onMissed`. At most 50 routines. 

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getRoutinesApi();
final RoutineCreate routineCreate = ; // RoutineCreate | 

try {
    final response = api.routinesCreate(routineCreate);
    print(response);
} on DioException catch (e) {
    print('Exception when calling RoutinesApi->routinesCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **routineCreate** | [**RoutineCreate**](RoutineCreate.md)|  | 

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **routinesDelete**
> PrefsDelete200Response routinesDelete(routineId)

Delete a routine. The tasks it started stay.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getRoutinesApi();
final String routineId = routineId_example; // String | 

try {
    final response = api.routinesDelete(routineId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling RoutinesApi->routinesDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **routineId** | **String**|  | 

### Return type

[**PrefsDelete200Response**](PrefsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **routinesGet**
> InlineObject1 routinesGet(routineId)

One routine, with its goal.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getRoutinesApi();
final String routineId = routineId_example; // String | 

try {
    final response = api.routinesGet(routineId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling RoutinesApi->routinesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **routineId** | **String**|  | 

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **routinesList**
> RoutinesList200Response routinesList()

Routines, oldest first, as list rows — no goal.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getRoutinesApi();

try {
    final response = api.routinesList();
    print(response);
} on DioException catch (e) {
    print('Exception when calling RoutinesApi->routinesList: $e\n');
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
> RoutinesRun200Response routinesRun(routineId)

Start a run now. The schedule stays where it was; a run still going is a 409.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getRoutinesApi();
final String routineId = routineId_example; // String | 

try {
    final response = api.routinesRun(routineId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling RoutinesApi->routinesRun: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **routineId** | **String**|  | 

### Return type

[**RoutinesRun200Response**](RoutinesRun200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **routinesUpdate**
> InlineObject1 routinesUpdate(routineId, routinePatch)

Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.

Switching one back on, or moving its schedule, starts it from now; the runs it missed while off are not owed.

### Example
```dart
import 'package:chatpanel/api.dart';
// TODO Configure API key authorization: tokenHeader
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('tokenHeader').apiKeyPrefix = 'Bearer';

final api = Chatpanel().getRoutinesApi();
final String routineId = routineId_example; // String | 
final RoutinePatch routinePatch = ; // RoutinePatch | 

try {
    final response = api.routinesUpdate(routineId, routinePatch);
    print(response);
} on DioException catch (e) {
    print('Exception when calling RoutinesApi->routinesUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **routineId** | **String**|  | 
 **routinePatch** | [**RoutinePatch**](RoutinePatch.md)|  | 

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

