# TaskSummary

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Title** | **string** |  | 
**From** | Pointer to **string** |  | [optional] 
**Status** | [**TaskStatus**](TaskStatus.md) |  | 
**Reason** | Pointer to **string** |  | [optional] 
**Approvals** | Pointer to [**TaskApprovals**](TaskApprovals.md) |  | [optional] [default to ASK]
**Browser** | Pointer to [**TaskBrowser**](TaskBrowser.md) |  | [optional] [default to SEPARATE]
**Need** | Pointer to [**TaskNeed**](TaskNeed.md) |  | [optional] 
**Steps** | **int32** |  | 
**Budget** | Pointer to [**RoutineBudget**](RoutineBudget.md) |  | [optional] 
**ActiveMs** | Pointer to **int64** |  | [optional] 
**CreatedAt** | Pointer to **int64** |  | [optional] 
**UpdatedAt** | Pointer to **int64** |  | [optional] 

## Methods

### NewTaskSummary

`func NewTaskSummary(id string, title string, status TaskStatus, steps int32, ) *TaskSummary`

NewTaskSummary instantiates a new TaskSummary object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTaskSummaryWithDefaults

`func NewTaskSummaryWithDefaults() *TaskSummary`

NewTaskSummaryWithDefaults instantiates a new TaskSummary object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *TaskSummary) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *TaskSummary) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *TaskSummary) SetId(v string)`

SetId sets Id field to given value.


### GetTitle

`func (o *TaskSummary) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *TaskSummary) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *TaskSummary) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetFrom

`func (o *TaskSummary) GetFrom() string`

GetFrom returns the From field if non-nil, zero value otherwise.

### GetFromOk

`func (o *TaskSummary) GetFromOk() (*string, bool)`

GetFromOk returns a tuple with the From field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFrom

`func (o *TaskSummary) SetFrom(v string)`

SetFrom sets From field to given value.

### HasFrom

`func (o *TaskSummary) HasFrom() bool`

HasFrom returns a boolean if a field has been set.

### GetStatus

`func (o *TaskSummary) GetStatus() TaskStatus`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *TaskSummary) GetStatusOk() (*TaskStatus, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *TaskSummary) SetStatus(v TaskStatus)`

SetStatus sets Status field to given value.


### GetReason

`func (o *TaskSummary) GetReason() string`

GetReason returns the Reason field if non-nil, zero value otherwise.

### GetReasonOk

`func (o *TaskSummary) GetReasonOk() (*string, bool)`

GetReasonOk returns a tuple with the Reason field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReason

`func (o *TaskSummary) SetReason(v string)`

SetReason sets Reason field to given value.

### HasReason

`func (o *TaskSummary) HasReason() bool`

HasReason returns a boolean if a field has been set.

### GetApprovals

`func (o *TaskSummary) GetApprovals() TaskApprovals`

GetApprovals returns the Approvals field if non-nil, zero value otherwise.

### GetApprovalsOk

`func (o *TaskSummary) GetApprovalsOk() (*TaskApprovals, bool)`

GetApprovalsOk returns a tuple with the Approvals field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApprovals

`func (o *TaskSummary) SetApprovals(v TaskApprovals)`

SetApprovals sets Approvals field to given value.

### HasApprovals

`func (o *TaskSummary) HasApprovals() bool`

HasApprovals returns a boolean if a field has been set.

### GetBrowser

`func (o *TaskSummary) GetBrowser() TaskBrowser`

GetBrowser returns the Browser field if non-nil, zero value otherwise.

### GetBrowserOk

`func (o *TaskSummary) GetBrowserOk() (*TaskBrowser, bool)`

GetBrowserOk returns a tuple with the Browser field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBrowser

`func (o *TaskSummary) SetBrowser(v TaskBrowser)`

SetBrowser sets Browser field to given value.

### HasBrowser

`func (o *TaskSummary) HasBrowser() bool`

HasBrowser returns a boolean if a field has been set.

### GetNeed

`func (o *TaskSummary) GetNeed() TaskNeed`

GetNeed returns the Need field if non-nil, zero value otherwise.

### GetNeedOk

`func (o *TaskSummary) GetNeedOk() (*TaskNeed, bool)`

GetNeedOk returns a tuple with the Need field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNeed

`func (o *TaskSummary) SetNeed(v TaskNeed)`

SetNeed sets Need field to given value.

### HasNeed

`func (o *TaskSummary) HasNeed() bool`

HasNeed returns a boolean if a field has been set.

### GetSteps

`func (o *TaskSummary) GetSteps() int32`

GetSteps returns the Steps field if non-nil, zero value otherwise.

### GetStepsOk

`func (o *TaskSummary) GetStepsOk() (*int32, bool)`

GetStepsOk returns a tuple with the Steps field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSteps

`func (o *TaskSummary) SetSteps(v int32)`

SetSteps sets Steps field to given value.


### GetBudget

`func (o *TaskSummary) GetBudget() RoutineBudget`

GetBudget returns the Budget field if non-nil, zero value otherwise.

### GetBudgetOk

`func (o *TaskSummary) GetBudgetOk() (*RoutineBudget, bool)`

GetBudgetOk returns a tuple with the Budget field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBudget

`func (o *TaskSummary) SetBudget(v RoutineBudget)`

SetBudget sets Budget field to given value.

### HasBudget

`func (o *TaskSummary) HasBudget() bool`

HasBudget returns a boolean if a field has been set.

### GetActiveMs

`func (o *TaskSummary) GetActiveMs() int64`

GetActiveMs returns the ActiveMs field if non-nil, zero value otherwise.

### GetActiveMsOk

`func (o *TaskSummary) GetActiveMsOk() (*int64, bool)`

GetActiveMsOk returns a tuple with the ActiveMs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetActiveMs

`func (o *TaskSummary) SetActiveMs(v int64)`

SetActiveMs sets ActiveMs field to given value.

### HasActiveMs

`func (o *TaskSummary) HasActiveMs() bool`

HasActiveMs returns a boolean if a field has been set.

### GetCreatedAt

`func (o *TaskSummary) GetCreatedAt() int64`

GetCreatedAt returns the CreatedAt field if non-nil, zero value otherwise.

### GetCreatedAtOk

`func (o *TaskSummary) GetCreatedAtOk() (*int64, bool)`

GetCreatedAtOk returns a tuple with the CreatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCreatedAt

`func (o *TaskSummary) SetCreatedAt(v int64)`

SetCreatedAt sets CreatedAt field to given value.

### HasCreatedAt

`func (o *TaskSummary) HasCreatedAt() bool`

HasCreatedAt returns a boolean if a field has been set.

### GetUpdatedAt

`func (o *TaskSummary) GetUpdatedAt() int64`

GetUpdatedAt returns the UpdatedAt field if non-nil, zero value otherwise.

### GetUpdatedAtOk

`func (o *TaskSummary) GetUpdatedAtOk() (*int64, bool)`

GetUpdatedAtOk returns a tuple with the UpdatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUpdatedAt

`func (o *TaskSummary) SetUpdatedAt(v int64)`

SetUpdatedAt sets UpdatedAt field to given value.

### HasUpdatedAt

`func (o *TaskSummary) HasUpdatedAt() bool`

HasUpdatedAt returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


