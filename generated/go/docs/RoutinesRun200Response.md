# RoutinesRun200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Routine** | [**Routine**](Routine.md) |  | 
**Task** | [**TaskSummary**](TaskSummary.md) |  | 

## Methods

### NewRoutinesRun200Response

`func NewRoutinesRun200Response(ok bool, routine Routine, task TaskSummary, ) *RoutinesRun200Response`

NewRoutinesRun200Response instantiates a new RoutinesRun200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRoutinesRun200ResponseWithDefaults

`func NewRoutinesRun200ResponseWithDefaults() *RoutinesRun200Response`

NewRoutinesRun200ResponseWithDefaults instantiates a new RoutinesRun200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *RoutinesRun200Response) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *RoutinesRun200Response) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *RoutinesRun200Response) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetRoutine

`func (o *RoutinesRun200Response) GetRoutine() Routine`

GetRoutine returns the Routine field if non-nil, zero value otherwise.

### GetRoutineOk

`func (o *RoutinesRun200Response) GetRoutineOk() (*Routine, bool)`

GetRoutineOk returns a tuple with the Routine field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRoutine

`func (o *RoutinesRun200Response) SetRoutine(v Routine)`

SetRoutine sets Routine field to given value.


### GetTask

`func (o *RoutinesRun200Response) GetTask() TaskSummary`

GetTask returns the Task field if non-nil, zero value otherwise.

### GetTaskOk

`func (o *RoutinesRun200Response) GetTaskOk() (*TaskSummary, bool)`

GetTaskOk returns a tuple with the Task field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTask

`func (o *RoutinesRun200Response) SetTask(v TaskSummary)`

SetTask sets Task field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


