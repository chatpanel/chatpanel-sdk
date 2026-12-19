# \RoutinesAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**RoutinesCreate**](RoutinesAPI.md#RoutinesCreate) | **Post** /v1/routines | Make a routine — a goal the task host starts as a fresh task on a schedule.
[**RoutinesDelete**](RoutinesAPI.md#RoutinesDelete) | **Delete** /v1/routines/{routineId} | Delete a routine. The tasks it started stay.
[**RoutinesGet**](RoutinesAPI.md#RoutinesGet) | **Get** /v1/routines/{routineId} | One routine, with its goal.
[**RoutinesList**](RoutinesAPI.md#RoutinesList) | **Get** /v1/routines | Routines, oldest first, as list rows — no goal.
[**RoutinesRun**](RoutinesAPI.md#RoutinesRun) | **Post** /v1/routines/{routineId}/run | Start a run now. The schedule stays where it was; a run still going is a 409.
[**RoutinesUpdate**](RoutinesAPI.md#RoutinesUpdate) | **Post** /v1/routines/{routineId} | Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.



## RoutinesCreate

> InlineObject1 RoutinesCreate(ctx).RoutineCreate(routineCreate).Execute()

Make a routine — a goal the task host starts as a fresh task on a schedule.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	routineCreate := *openapiclient.NewRoutineCreate("Goal_example", *openapiclient.NewSchedule("Kind_example")) // RoutineCreate | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RoutinesAPI.RoutinesCreate(context.Background()).RoutineCreate(routineCreate).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RoutinesAPI.RoutinesCreate``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RoutinesCreate`: InlineObject1
	fmt.Fprintf(os.Stdout, "Response from `RoutinesAPI.RoutinesCreate`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiRoutinesCreateRequest struct via the builder pattern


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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RoutinesDelete

> PrefsDelete200Response RoutinesDelete(ctx, routineId).Execute()

Delete a routine. The tasks it started stay.

### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	routineId := "routineId_example" // string | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RoutinesAPI.RoutinesDelete(context.Background(), routineId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RoutinesAPI.RoutinesDelete``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RoutinesDelete`: PrefsDelete200Response
	fmt.Fprintf(os.Stdout, "Response from `RoutinesAPI.RoutinesDelete`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**routineId** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiRoutinesDeleteRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**PrefsDelete200Response**](PrefsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RoutinesGet

> InlineObject1 RoutinesGet(ctx, routineId).Execute()

One routine, with its goal.

### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	routineId := "routineId_example" // string | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RoutinesAPI.RoutinesGet(context.Background(), routineId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RoutinesAPI.RoutinesGet``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RoutinesGet`: InlineObject1
	fmt.Fprintf(os.Stdout, "Response from `RoutinesAPI.RoutinesGet`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**routineId** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiRoutinesGetRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RoutinesList

> RoutinesList200Response RoutinesList(ctx).Execute()

Routines, oldest first, as list rows — no goal.

### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RoutinesAPI.RoutinesList(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RoutinesAPI.RoutinesList``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RoutinesList`: RoutinesList200Response
	fmt.Fprintf(os.Stdout, "Response from `RoutinesAPI.RoutinesList`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiRoutinesListRequest struct via the builder pattern


### Return type

[**RoutinesList200Response**](RoutinesList200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RoutinesRun

> RoutinesRun200Response RoutinesRun(ctx, routineId).Execute()

Start a run now. The schedule stays where it was; a run still going is a 409.

### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	routineId := "routineId_example" // string | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RoutinesAPI.RoutinesRun(context.Background(), routineId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RoutinesAPI.RoutinesRun``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RoutinesRun`: RoutinesRun200Response
	fmt.Fprintf(os.Stdout, "Response from `RoutinesAPI.RoutinesRun`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**routineId** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiRoutinesRunRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**RoutinesRun200Response**](RoutinesRun200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## RoutinesUpdate

> InlineObject1 RoutinesUpdate(ctx, routineId).RoutinePatch(routinePatch).Execute()

Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	openapiclient "github.com/chatpanel/chatpanel-sdk"
)

func main() {
	routineId := "routineId_example" // string | 
	routinePatch := *openapiclient.NewRoutinePatch() // RoutinePatch | 

	configuration := openapiclient.NewConfiguration()
	apiClient := openapiclient.NewAPIClient(configuration)
	resp, r, err := apiClient.RoutinesAPI.RoutinesUpdate(context.Background(), routineId).RoutinePatch(routinePatch).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `RoutinesAPI.RoutinesUpdate``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `RoutinesUpdate`: InlineObject1
	fmt.Fprintf(os.Stdout, "Response from `RoutinesAPI.RoutinesUpdate`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**routineId** | **string** |  | 

### Other Parameters

Other parameters are passed through a pointer to a apiRoutinesUpdateRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **routinePatch** | [**RoutinePatch**](RoutinePatch.md) |  | 

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

