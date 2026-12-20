# TasksFollowUpRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Text** | **string** | The follow-up — \&quot;and next week?\&quot;, \&quot;carry on\&quot;. | 
**Model** | Pointer to **string** | Move the task to another model for this turn and after. | [optional] 
**Budget** | Pointer to [**TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md) |  | [optional] 

## Methods

### NewTasksFollowUpRequest

`func NewTasksFollowUpRequest(text string, ) *TasksFollowUpRequest`

NewTasksFollowUpRequest instantiates a new TasksFollowUpRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTasksFollowUpRequestWithDefaults

`func NewTasksFollowUpRequestWithDefaults() *TasksFollowUpRequest`

NewTasksFollowUpRequestWithDefaults instantiates a new TasksFollowUpRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetText

`func (o *TasksFollowUpRequest) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *TasksFollowUpRequest) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *TasksFollowUpRequest) SetText(v string)`

SetText sets Text field to given value.


### GetModel

`func (o *TasksFollowUpRequest) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *TasksFollowUpRequest) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *TasksFollowUpRequest) SetModel(v string)`

SetModel sets Model field to given value.

### HasModel

`func (o *TasksFollowUpRequest) HasModel() bool`

HasModel returns a boolean if a field has been set.

### GetBudget

`func (o *TasksFollowUpRequest) GetBudget() TasksFollowUpRequestBudget`

GetBudget returns the Budget field if non-nil, zero value otherwise.

### GetBudgetOk

`func (o *TasksFollowUpRequest) GetBudgetOk() (*TasksFollowUpRequestBudget, bool)`

GetBudgetOk returns a tuple with the Budget field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBudget

`func (o *TasksFollowUpRequest) SetBudget(v TasksFollowUpRequestBudget)`

SetBudget sets Budget field to given value.

### HasBudget

`func (o *TasksFollowUpRequest) HasBudget() bool`

HasBudget returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


