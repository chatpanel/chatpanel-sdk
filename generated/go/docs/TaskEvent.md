# TaskEvent

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Type** | **string** |  | 
**Task** | [**Task**](Task.md) |  | 
**Summary** | [**TaskSummary**](TaskSummary.md) |  | 

## Methods

### NewTaskEvent

`func NewTaskEvent(type_ string, task Task, summary TaskSummary, ) *TaskEvent`

NewTaskEvent instantiates a new TaskEvent object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTaskEventWithDefaults

`func NewTaskEventWithDefaults() *TaskEvent`

NewTaskEventWithDefaults instantiates a new TaskEvent object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetType

`func (o *TaskEvent) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *TaskEvent) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *TaskEvent) SetType(v string)`

SetType sets Type field to given value.


### GetTask

`func (o *TaskEvent) GetTask() Task`

GetTask returns the Task field if non-nil, zero value otherwise.

### GetTaskOk

`func (o *TaskEvent) GetTaskOk() (*Task, bool)`

GetTaskOk returns a tuple with the Task field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTask

`func (o *TaskEvent) SetTask(v Task)`

SetTask sets Task field to given value.


### GetSummary

`func (o *TaskEvent) GetSummary() TaskSummary`

GetSummary returns the Summary field if non-nil, zero value otherwise.

### GetSummaryOk

`func (o *TaskEvent) GetSummaryOk() (*TaskSummary, bool)`

GetSummaryOk returns a tuple with the Summary field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSummary

`func (o *TaskEvent) SetSummary(v TaskSummary)`

SetSummary sets Summary field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


