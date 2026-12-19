# RoutinesList200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Routines** | [**[]Routine**](Routine.md) |  | 

## Methods

### NewRoutinesList200Response

`func NewRoutinesList200Response(ok bool, routines []Routine, ) *RoutinesList200Response`

NewRoutinesList200Response instantiates a new RoutinesList200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRoutinesList200ResponseWithDefaults

`func NewRoutinesList200ResponseWithDefaults() *RoutinesList200Response`

NewRoutinesList200ResponseWithDefaults instantiates a new RoutinesList200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *RoutinesList200Response) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *RoutinesList200Response) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *RoutinesList200Response) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetRoutines

`func (o *RoutinesList200Response) GetRoutines() []Routine`

GetRoutines returns the Routines field if non-nil, zero value otherwise.

### GetRoutinesOk

`func (o *RoutinesList200Response) GetRoutinesOk() (*[]Routine, bool)`

GetRoutinesOk returns a tuple with the Routines field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRoutines

`func (o *RoutinesList200Response) SetRoutines(v []Routine)`

SetRoutines sets Routines field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


