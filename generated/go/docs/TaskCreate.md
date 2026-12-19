# TaskCreate

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Goal** | **string** | The person&#39;s own words. | 
**Model** | Pointer to **string** | The model to run it with; absent means the gateway&#39;s tasks.model. | [optional] 
**From** | Pointer to **string** |  | [optional] [default to "panel"]
**Approvals** | Pointer to [**TaskApprovals**](TaskApprovals.md) |  | [optional] [default to ASK]
**Browser** | Pointer to [**TaskBrowser**](TaskBrowser.md) |  | [optional] [default to SEPARATE]
**Budget** | Pointer to [**TaskCreateBudget**](TaskCreateBudget.md) |  | [optional] 

## Methods

### NewTaskCreate

`func NewTaskCreate(goal string, ) *TaskCreate`

NewTaskCreate instantiates a new TaskCreate object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTaskCreateWithDefaults

`func NewTaskCreateWithDefaults() *TaskCreate`

NewTaskCreateWithDefaults instantiates a new TaskCreate object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetGoal

`func (o *TaskCreate) GetGoal() string`

GetGoal returns the Goal field if non-nil, zero value otherwise.

### GetGoalOk

`func (o *TaskCreate) GetGoalOk() (*string, bool)`

GetGoalOk returns a tuple with the Goal field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGoal

`func (o *TaskCreate) SetGoal(v string)`

SetGoal sets Goal field to given value.


### GetModel

`func (o *TaskCreate) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *TaskCreate) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *TaskCreate) SetModel(v string)`

SetModel sets Model field to given value.

### HasModel

`func (o *TaskCreate) HasModel() bool`

HasModel returns a boolean if a field has been set.

### GetFrom

`func (o *TaskCreate) GetFrom() string`

GetFrom returns the From field if non-nil, zero value otherwise.

### GetFromOk

`func (o *TaskCreate) GetFromOk() (*string, bool)`

GetFromOk returns a tuple with the From field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFrom

`func (o *TaskCreate) SetFrom(v string)`

SetFrom sets From field to given value.

### HasFrom

`func (o *TaskCreate) HasFrom() bool`

HasFrom returns a boolean if a field has been set.

### GetApprovals

`func (o *TaskCreate) GetApprovals() TaskApprovals`

GetApprovals returns the Approvals field if non-nil, zero value otherwise.

### GetApprovalsOk

`func (o *TaskCreate) GetApprovalsOk() (*TaskApprovals, bool)`

GetApprovalsOk returns a tuple with the Approvals field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApprovals

`func (o *TaskCreate) SetApprovals(v TaskApprovals)`

SetApprovals sets Approvals field to given value.

### HasApprovals

`func (o *TaskCreate) HasApprovals() bool`

HasApprovals returns a boolean if a field has been set.

### GetBrowser

`func (o *TaskCreate) GetBrowser() TaskBrowser`

GetBrowser returns the Browser field if non-nil, zero value otherwise.

### GetBrowserOk

`func (o *TaskCreate) GetBrowserOk() (*TaskBrowser, bool)`

GetBrowserOk returns a tuple with the Browser field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBrowser

`func (o *TaskCreate) SetBrowser(v TaskBrowser)`

SetBrowser sets Browser field to given value.

### HasBrowser

`func (o *TaskCreate) HasBrowser() bool`

HasBrowser returns a boolean if a field has been set.

### GetBudget

`func (o *TaskCreate) GetBudget() TaskCreateBudget`

GetBudget returns the Budget field if non-nil, zero value otherwise.

### GetBudgetOk

`func (o *TaskCreate) GetBudgetOk() (*TaskCreateBudget, bool)`

GetBudgetOk returns a tuple with the Budget field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBudget

`func (o *TaskCreate) SetBudget(v TaskCreateBudget)`

SetBudget sets Budget field to given value.

### HasBudget

`func (o *TaskCreate) HasBudget() bool`

HasBudget returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


