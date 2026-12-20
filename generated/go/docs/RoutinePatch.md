# RoutinePatch

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Goal** | Pointer to **string** |  | [optional] 
**Schedule** | Pointer to [**Schedule**](Schedule.md) |  | [optional] 
**Approvals** | Pointer to [**TaskApprovals**](TaskApprovals.md) |  | [optional] [default to ASK]
**Model** | Pointer to **string** |  | [optional] 
**OnMissed** | Pointer to **string** |  | [optional] 
**Enabled** | Pointer to **bool** |  | [optional] 
**Budget** | Pointer to [**TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md) |  | [optional] 

## Methods

### NewRoutinePatch

`func NewRoutinePatch() *RoutinePatch`

NewRoutinePatch instantiates a new RoutinePatch object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRoutinePatchWithDefaults

`func NewRoutinePatchWithDefaults() *RoutinePatch`

NewRoutinePatchWithDefaults instantiates a new RoutinePatch object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetGoal

`func (o *RoutinePatch) GetGoal() string`

GetGoal returns the Goal field if non-nil, zero value otherwise.

### GetGoalOk

`func (o *RoutinePatch) GetGoalOk() (*string, bool)`

GetGoalOk returns a tuple with the Goal field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGoal

`func (o *RoutinePatch) SetGoal(v string)`

SetGoal sets Goal field to given value.

### HasGoal

`func (o *RoutinePatch) HasGoal() bool`

HasGoal returns a boolean if a field has been set.

### GetSchedule

`func (o *RoutinePatch) GetSchedule() Schedule`

GetSchedule returns the Schedule field if non-nil, zero value otherwise.

### GetScheduleOk

`func (o *RoutinePatch) GetScheduleOk() (*Schedule, bool)`

GetScheduleOk returns a tuple with the Schedule field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSchedule

`func (o *RoutinePatch) SetSchedule(v Schedule)`

SetSchedule sets Schedule field to given value.

### HasSchedule

`func (o *RoutinePatch) HasSchedule() bool`

HasSchedule returns a boolean if a field has been set.

### GetApprovals

`func (o *RoutinePatch) GetApprovals() TaskApprovals`

GetApprovals returns the Approvals field if non-nil, zero value otherwise.

### GetApprovalsOk

`func (o *RoutinePatch) GetApprovalsOk() (*TaskApprovals, bool)`

GetApprovalsOk returns a tuple with the Approvals field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApprovals

`func (o *RoutinePatch) SetApprovals(v TaskApprovals)`

SetApprovals sets Approvals field to given value.

### HasApprovals

`func (o *RoutinePatch) HasApprovals() bool`

HasApprovals returns a boolean if a field has been set.

### GetModel

`func (o *RoutinePatch) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *RoutinePatch) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *RoutinePatch) SetModel(v string)`

SetModel sets Model field to given value.

### HasModel

`func (o *RoutinePatch) HasModel() bool`

HasModel returns a boolean if a field has been set.

### GetOnMissed

`func (o *RoutinePatch) GetOnMissed() string`

GetOnMissed returns the OnMissed field if non-nil, zero value otherwise.

### GetOnMissedOk

`func (o *RoutinePatch) GetOnMissedOk() (*string, bool)`

GetOnMissedOk returns a tuple with the OnMissed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOnMissed

`func (o *RoutinePatch) SetOnMissed(v string)`

SetOnMissed sets OnMissed field to given value.

### HasOnMissed

`func (o *RoutinePatch) HasOnMissed() bool`

HasOnMissed returns a boolean if a field has been set.

### GetEnabled

`func (o *RoutinePatch) GetEnabled() bool`

GetEnabled returns the Enabled field if non-nil, zero value otherwise.

### GetEnabledOk

`func (o *RoutinePatch) GetEnabledOk() (*bool, bool)`

GetEnabledOk returns a tuple with the Enabled field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEnabled

`func (o *RoutinePatch) SetEnabled(v bool)`

SetEnabled sets Enabled field to given value.

### HasEnabled

`func (o *RoutinePatch) HasEnabled() bool`

HasEnabled returns a boolean if a field has been set.

### GetBudget

`func (o *RoutinePatch) GetBudget() TasksFollowUpRequestBudget`

GetBudget returns the Budget field if non-nil, zero value otherwise.

### GetBudgetOk

`func (o *RoutinePatch) GetBudgetOk() (*TasksFollowUpRequestBudget, bool)`

GetBudgetOk returns a tuple with the Budget field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBudget

`func (o *RoutinePatch) SetBudget(v TasksFollowUpRequestBudget)`

SetBudget sets Budget field to given value.

### HasBudget

`func (o *RoutinePatch) HasBudget() bool`

HasBudget returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


