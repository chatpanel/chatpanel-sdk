# TasksList200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Tasks** | [**[]TaskSummary**](TaskSummary.md) |  | 
**Browser** | Pointer to [**AgentBrowserStatus**](AgentBrowserStatus.md) |  | [optional] 

## Methods

### NewTasksList200Response

`func NewTasksList200Response(ok bool, tasks []TaskSummary, ) *TasksList200Response`

NewTasksList200Response instantiates a new TasksList200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTasksList200ResponseWithDefaults

`func NewTasksList200ResponseWithDefaults() *TasksList200Response`

NewTasksList200ResponseWithDefaults instantiates a new TasksList200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *TasksList200Response) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *TasksList200Response) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *TasksList200Response) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetTasks

`func (o *TasksList200Response) GetTasks() []TaskSummary`

GetTasks returns the Tasks field if non-nil, zero value otherwise.

### GetTasksOk

`func (o *TasksList200Response) GetTasksOk() (*[]TaskSummary, bool)`

GetTasksOk returns a tuple with the Tasks field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTasks

`func (o *TasksList200Response) SetTasks(v []TaskSummary)`

SetTasks sets Tasks field to given value.


### GetBrowser

`func (o *TasksList200Response) GetBrowser() AgentBrowserStatus`

GetBrowser returns the Browser field if non-nil, zero value otherwise.

### GetBrowserOk

`func (o *TasksList200Response) GetBrowserOk() (*AgentBrowserStatus, bool)`

GetBrowserOk returns a tuple with the Browser field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBrowser

`func (o *TasksList200Response) SetBrowser(v AgentBrowserStatus)`

SetBrowser sets Browser field to given value.

### HasBrowser

`func (o *TasksList200Response) HasBrowser() bool`

HasBrowser returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


