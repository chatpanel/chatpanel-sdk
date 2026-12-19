# ChatPanel.Sdk.Api.RoutinesApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**RoutinesCreate**](RoutinesApi.md#routinescreate) | **POST** /v1/routines | Make a routine — a goal the task host starts as a fresh task on a schedule. |
| [**RoutinesDelete**](RoutinesApi.md#routinesdelete) | **DELETE** /v1/routines/{routineId} | Delete a routine. The tasks it started stay. |
| [**RoutinesGet**](RoutinesApi.md#routinesget) | **GET** /v1/routines/{routineId} | One routine, with its goal. |
| [**RoutinesList**](RoutinesApi.md#routineslist) | **GET** /v1/routines | Routines, oldest first, as list rows — no goal. |
| [**RoutinesRun**](RoutinesApi.md#routinesrun) | **POST** /v1/routines/{routineId}/run | Start a run now. The schedule stays where it was; a run still going is a 409. |
| [**RoutinesUpdate**](RoutinesApi.md#routinesupdate) | **POST** /v1/routines/{routineId} | Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on. |

<a id="routinescreate"></a>
# **RoutinesCreate**
> InlineObject1 RoutinesCreate (RoutineCreate routineCreate)

Make a routine — a goal the task host starts as a fresh task on a schedule.

Each run is a new task (`from: schedule`) in the routine's approval mode, so its asks reach the person wherever task asks do. A routine runs at most every 15 minutes; a run whose last run is still going or waiting is skipped and the routine's `note` says so. Missed runs while the computer was off follow `onMissed`. At most 50 routines. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **routineCreate** | [**RoutineCreate**](RoutineCreate.md) |  |  |

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The routine. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="routinesdelete"></a>
# **RoutinesDelete**
> PrefsDelete200Response RoutinesDelete (string routineId)

Delete a routine. The tasks it started stay.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **routineId** | **string** |  |  |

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
| **200** | Removed. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="routinesget"></a>
# **RoutinesGet**
> InlineObject1 RoutinesGet (string routineId)

One routine, with its goal.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **routineId** | **string** |  |  |

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The routine. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="routineslist"></a>
# **RoutinesList**
> RoutinesList200Response RoutinesList ()

Routines, oldest first, as list rows — no goal.


### Parameters
This endpoint does not need any parameter.
### Return type

[**RoutinesList200Response**](RoutinesList200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Every routine. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="routinesrun"></a>
# **RoutinesRun**
> RoutinesRun200Response RoutinesRun (string routineId)

Start a run now. The schedule stays where it was; a run still going is a 409.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **routineId** | **string** |  |  |

### Return type

[**RoutinesRun200Response**](RoutinesRun200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The routine and the task it started. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **409** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="routinesupdate"></a>
# **RoutinesUpdate**
> InlineObject1 RoutinesUpdate (string routineId, RoutinePatch routinePatch)

Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.

Switching one back on, or moving its schedule, starts it from now; the runs it missed while off are not owed.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **routineId** | **string** |  |  |
| **routinePatch** | [**RoutinePatch**](RoutinePatch.md) |  |  |

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The routine. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

