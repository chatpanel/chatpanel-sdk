# \RoutinesApi

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**routines_create**](RoutinesApi.md#routines_create) | **POST** /v1/routines | Make a routine — a goal the task host starts as a fresh task on a schedule.
[**routines_delete**](RoutinesApi.md#routines_delete) | **DELETE** /v1/routines/{routineId} | Delete a routine. The tasks it started stay.
[**routines_get**](RoutinesApi.md#routines_get) | **GET** /v1/routines/{routineId} | One routine, with its goal.
[**routines_list**](RoutinesApi.md#routines_list) | **GET** /v1/routines | Routines, oldest first, as list rows — no goal.
[**routines_run**](RoutinesApi.md#routines_run) | **POST** /v1/routines/{routineId}/run | Start a run now. The schedule stays where it was; a run still going is a 409.
[**routines_update**](RoutinesApi.md#routines_update) | **POST** /v1/routines/{routineId} | Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.



## routines_create

> models::InlineObject1 routines_create(routine_create)
Make a routine — a goal the task host starts as a fresh task on a schedule.

Each run is a new task (`from: schedule`) in the routine's approval mode, so its asks reach the person wherever task asks do. A routine runs at most every 15 minutes; a run whose last run is still going or waiting is skipped and the routine's `note` says so. Missed runs while the computer was off follow `onMissed`. At most 50 routines. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**routine_create** | [**RoutineCreate**](RoutineCreate.md) |  | [required] |

### Return type

[**models::InlineObject1**](inline_object_1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## routines_delete

> models::PrefsDelete200Response routines_delete(routine_id)
Delete a routine. The tasks it started stay.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**routine_id** | **String** |  | [required] |

### Return type

[**models::PrefsDelete200Response**](prefs_delete_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## routines_get

> models::InlineObject1 routines_get(routine_id)
One routine, with its goal.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**routine_id** | **String** |  | [required] |

### Return type

[**models::InlineObject1**](inline_object_1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## routines_list

> models::RoutinesList200Response routines_list()
Routines, oldest first, as list rows — no goal.

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::RoutinesList200Response**](routines_list_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## routines_run

> models::RoutinesRun200Response routines_run(routine_id)
Start a run now. The schedule stays where it was; a run still going is a 409.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**routine_id** | **String** |  | [required] |

### Return type

[**models::RoutinesRun200Response**](routines_run_200_response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## routines_update

> models::InlineObject1 routines_update(routine_id, routine_patch)
Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.

Switching one back on, or moving its schedule, starts it from now; the runs it missed while off are not owed.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**routine_id** | **String** |  | [required] |
**routine_patch** | [**RoutinePatch**](RoutinePatch.md) |  | [required] |

### Return type

[**models::InlineObject1**](inline_object_1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

