# Routine

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Title** | **string** |  | 
**Goal** | Pointer to **string** | Only when one routine is read (routines.get). | [optional] 
**Schedule** | [**Schedule**](Schedule.md) |  | 
**When** | **string** | The schedule in words | 
**Enabled** | **bool** |  | 
**NextAt** | Pointer to **int64** |  | [optional] 
**Approvals** | [**TaskApprovals**](TaskApprovals.md) |  | [default to ASK]
**Model** | Pointer to **string** |  | [optional] 
**Budget** | Pointer to [**RoutineBudget**](RoutineBudget.md) |  | [optional] 
**OnMissed** | Pointer to **string** |  | [optional] 
**Runs** | **int32** |  | 
**LastAt** | Pointer to **int64** |  | [optional] 
**LastTaskId** | Pointer to **string** |  | [optional] 
**Note** | Pointer to **string** | Why the last occurrence did not run; empty when it did. | [optional] 
**CreatedAt** | Pointer to **int64** |  | [optional] 
**UpdatedAt** | Pointer to **int64** |  | [optional] 

## Methods

### NewRoutine

`func NewRoutine(id string, title string, schedule Schedule, when string, enabled bool, approvals TaskApprovals, runs int32, ) *Routine`

NewRoutine instantiates a new Routine object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRoutineWithDefaults

`func NewRoutineWithDefaults() *Routine`

NewRoutineWithDefaults instantiates a new Routine object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *Routine) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *Routine) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *Routine) SetId(v string)`

SetId sets Id field to given value.


### GetTitle

`func (o *Routine) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *Routine) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *Routine) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetGoal

`func (o *Routine) GetGoal() string`

GetGoal returns the Goal field if non-nil, zero value otherwise.

### GetGoalOk

`func (o *Routine) GetGoalOk() (*string, bool)`

GetGoalOk returns a tuple with the Goal field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGoal

`func (o *Routine) SetGoal(v string)`

SetGoal sets Goal field to given value.

### HasGoal

`func (o *Routine) HasGoal() bool`

HasGoal returns a boolean if a field has been set.

### GetSchedule

`func (o *Routine) GetSchedule() Schedule`

GetSchedule returns the Schedule field if non-nil, zero value otherwise.

### GetScheduleOk

`func (o *Routine) GetScheduleOk() (*Schedule, bool)`

GetScheduleOk returns a tuple with the Schedule field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSchedule

`func (o *Routine) SetSchedule(v Schedule)`

SetSchedule sets Schedule field to given value.


### GetWhen

`func (o *Routine) GetWhen() string`

GetWhen returns the When field if non-nil, zero value otherwise.

### GetWhenOk

`func (o *Routine) GetWhenOk() (*string, bool)`

GetWhenOk returns a tuple with the When field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhen

`func (o *Routine) SetWhen(v string)`

SetWhen sets When field to given value.


### GetEnabled

`func (o *Routine) GetEnabled() bool`

GetEnabled returns the Enabled field if non-nil, zero value otherwise.

### GetEnabledOk

`func (o *Routine) GetEnabledOk() (*bool, bool)`

GetEnabledOk returns a tuple with the Enabled field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEnabled

`func (o *Routine) SetEnabled(v bool)`

SetEnabled sets Enabled field to given value.


### GetNextAt

`func (o *Routine) GetNextAt() int64`

GetNextAt returns the NextAt field if non-nil, zero value otherwise.

### GetNextAtOk

`func (o *Routine) GetNextAtOk() (*int64, bool)`

GetNextAtOk returns a tuple with the NextAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNextAt

`func (o *Routine) SetNextAt(v int64)`

SetNextAt sets NextAt field to given value.

### HasNextAt

`func (o *Routine) HasNextAt() bool`

HasNextAt returns a boolean if a field has been set.

### GetApprovals

`func (o *Routine) GetApprovals() TaskApprovals`

GetApprovals returns the Approvals field if non-nil, zero value otherwise.

### GetApprovalsOk

`func (o *Routine) GetApprovalsOk() (*TaskApprovals, bool)`

GetApprovalsOk returns a tuple with the Approvals field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApprovals

`func (o *Routine) SetApprovals(v TaskApprovals)`

SetApprovals sets Approvals field to given value.


### GetModel

`func (o *Routine) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *Routine) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *Routine) SetModel(v string)`

SetModel sets Model field to given value.

### HasModel

`func (o *Routine) HasModel() bool`

HasModel returns a boolean if a field has been set.

### GetBudget

`func (o *Routine) GetBudget() RoutineBudget`

GetBudget returns the Budget field if non-nil, zero value otherwise.

### GetBudgetOk

`func (o *Routine) GetBudgetOk() (*RoutineBudget, bool)`

GetBudgetOk returns a tuple with the Budget field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBudget

`func (o *Routine) SetBudget(v RoutineBudget)`

SetBudget sets Budget field to given value.

### HasBudget

`func (o *Routine) HasBudget() bool`

HasBudget returns a boolean if a field has been set.

### GetOnMissed

`func (o *Routine) GetOnMissed() string`

GetOnMissed returns the OnMissed field if non-nil, zero value otherwise.

### GetOnMissedOk

`func (o *Routine) GetOnMissedOk() (*string, bool)`

GetOnMissedOk returns a tuple with the OnMissed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOnMissed

`func (o *Routine) SetOnMissed(v string)`

SetOnMissed sets OnMissed field to given value.

### HasOnMissed

`func (o *Routine) HasOnMissed() bool`

HasOnMissed returns a boolean if a field has been set.

### GetRuns

`func (o *Routine) GetRuns() int32`

GetRuns returns the Runs field if non-nil, zero value otherwise.

### GetRunsOk

`func (o *Routine) GetRunsOk() (*int32, bool)`

GetRunsOk returns a tuple with the Runs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRuns

`func (o *Routine) SetRuns(v int32)`

SetRuns sets Runs field to given value.


### GetLastAt

`func (o *Routine) GetLastAt() int64`

GetLastAt returns the LastAt field if non-nil, zero value otherwise.

### GetLastAtOk

`func (o *Routine) GetLastAtOk() (*int64, bool)`

GetLastAtOk returns a tuple with the LastAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastAt

`func (o *Routine) SetLastAt(v int64)`

SetLastAt sets LastAt field to given value.

### HasLastAt

`func (o *Routine) HasLastAt() bool`

HasLastAt returns a boolean if a field has been set.

### GetLastTaskId

`func (o *Routine) GetLastTaskId() string`

GetLastTaskId returns the LastTaskId field if non-nil, zero value otherwise.

### GetLastTaskIdOk

`func (o *Routine) GetLastTaskIdOk() (*string, bool)`

GetLastTaskIdOk returns a tuple with the LastTaskId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastTaskId

`func (o *Routine) SetLastTaskId(v string)`

SetLastTaskId sets LastTaskId field to given value.

### HasLastTaskId

`func (o *Routine) HasLastTaskId() bool`

HasLastTaskId returns a boolean if a field has been set.

### GetNote

`func (o *Routine) GetNote() string`

GetNote returns the Note field if non-nil, zero value otherwise.

### GetNoteOk

`func (o *Routine) GetNoteOk() (*string, bool)`

GetNoteOk returns a tuple with the Note field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNote

`func (o *Routine) SetNote(v string)`

SetNote sets Note field to given value.

### HasNote

`func (o *Routine) HasNote() bool`

HasNote returns a boolean if a field has been set.

### GetCreatedAt

`func (o *Routine) GetCreatedAt() int64`

GetCreatedAt returns the CreatedAt field if non-nil, zero value otherwise.

### GetCreatedAtOk

`func (o *Routine) GetCreatedAtOk() (*int64, bool)`

GetCreatedAtOk returns a tuple with the CreatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCreatedAt

`func (o *Routine) SetCreatedAt(v int64)`

SetCreatedAt sets CreatedAt field to given value.

### HasCreatedAt

`func (o *Routine) HasCreatedAt() bool`

HasCreatedAt returns a boolean if a field has been set.

### GetUpdatedAt

`func (o *Routine) GetUpdatedAt() int64`

GetUpdatedAt returns the UpdatedAt field if non-nil, zero value otherwise.

### GetUpdatedAtOk

`func (o *Routine) GetUpdatedAtOk() (*int64, bool)`

GetUpdatedAtOk returns a tuple with the UpdatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUpdatedAt

`func (o *Routine) SetUpdatedAt(v int64)`

SetUpdatedAt sets UpdatedAt field to given value.

### HasUpdatedAt

`func (o *Routine) HasUpdatedAt() bool`

HasUpdatedAt returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


