# TasksSetApprovalsRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Mode** | [**TaskApprovals**](TaskApprovals.md) |  | [default to ASK]

## Methods

### NewTasksSetApprovalsRequest

`func NewTasksSetApprovalsRequest(mode TaskApprovals, ) *TasksSetApprovalsRequest`

NewTasksSetApprovalsRequest instantiates a new TasksSetApprovalsRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTasksSetApprovalsRequestWithDefaults

`func NewTasksSetApprovalsRequestWithDefaults() *TasksSetApprovalsRequest`

NewTasksSetApprovalsRequestWithDefaults instantiates a new TasksSetApprovalsRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetMode

`func (o *TasksSetApprovalsRequest) GetMode() TaskApprovals`

GetMode returns the Mode field if non-nil, zero value otherwise.

### GetModeOk

`func (o *TasksSetApprovalsRequest) GetModeOk() (*TaskApprovals, bool)`

GetModeOk returns a tuple with the Mode field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMode

`func (o *TasksSetApprovalsRequest) SetMode(v TaskApprovals)`

SetMode sets Mode field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


