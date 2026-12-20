# RoutineCreate

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Goal** | **string** | The person&#39;s own words — each run&#39;s goal. | 
**Schedule** | [**Schedule**](Schedule.md) |  | 
**Approvals** | Pointer to [**TaskApprovals**](TaskApprovals.md) |  | [optional] [default to ASK]
**Model** | Pointer to **string** | The model each run uses; absent means the gateway&#39;s tasks.model. | [optional] 
**OnMissed** | Pointer to **string** |  | [optional] [default to "runOnce"]
**Budget** | Pointer to [**TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md) |  | [optional] 

## Methods

### NewRoutineCreate

`func NewRoutineCreate(goal string, schedule Schedule, ) *RoutineCreate`

NewRoutineCreate instantiates a new RoutineCreate object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRoutineCreateWithDefaults

`func NewRoutineCreateWithDefaults() *RoutineCreate`

NewRoutineCreateWithDefaults instantiates a new RoutineCreate object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetGoal

`func (o *RoutineCreate) GetGoal() string`

GetGoal returns the Goal field if non-nil, zero value otherwise.

### GetGoalOk

`func (o *RoutineCreate) GetGoalOk() (*string, bool)`

GetGoalOk returns a tuple with the Goal field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGoal

`func (o *RoutineCreate) SetGoal(v string)`

SetGoal sets Goal field to given value.


### GetSchedule

`func (o *RoutineCreate) GetSchedule() Schedule`

GetSchedule returns the Schedule field if non-nil, zero value otherwise.

### GetScheduleOk

`func (o *RoutineCreate) GetScheduleOk() (*Schedule, bool)`

GetScheduleOk returns a tuple with the Schedule field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSchedule

`func (o *RoutineCreate) SetSchedule(v Schedule)`

SetSchedule sets Schedule field to given value.


### GetApprovals

`func (o *RoutineCreate) GetApprovals() TaskApprovals`

GetApprovals returns the Approvals field if non-nil, zero value otherwise.

### GetApprovalsOk

`func (o *RoutineCreate) GetApprovalsOk() (*TaskApprovals, bool)`

GetApprovalsOk returns a tuple with the Approvals field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApprovals

`func (o *RoutineCreate) SetApprovals(v TaskApprovals)`

SetApprovals sets Approvals field to given value.

### HasApprovals

`func (o *RoutineCreate) HasApprovals() bool`

HasApprovals returns a boolean if a field has been set.

### GetModel

`func (o *RoutineCreate) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *RoutineCreate) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *RoutineCreate) SetModel(v string)`

SetModel sets Model field to given value.

### HasModel

`func (o *RoutineCreate) HasModel() bool`

HasModel returns a boolean if a field has been set.

### GetOnMissed

`func (o *RoutineCreate) GetOnMissed() string`

GetOnMissed returns the OnMissed field if non-nil, zero value otherwise.

### GetOnMissedOk

`func (o *RoutineCreate) GetOnMissedOk() (*string, bool)`

GetOnMissedOk returns a tuple with the OnMissed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOnMissed

`func (o *RoutineCreate) SetOnMissed(v string)`

SetOnMissed sets OnMissed field to given value.

### HasOnMissed

`func (o *RoutineCreate) HasOnMissed() bool`

HasOnMissed returns a boolean if a field has been set.

### GetBudget

`func (o *RoutineCreate) GetBudget() TasksFollowUpRequestBudget`

GetBudget returns the Budget field if non-nil, zero value otherwise.

### GetBudgetOk

`func (o *RoutineCreate) GetBudgetOk() (*TasksFollowUpRequestBudget, bool)`

GetBudgetOk returns a tuple with the Budget field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBudget

`func (o *RoutineCreate) SetBudget(v TasksFollowUpRequestBudget)`

SetBudget sets Budget field to given value.

### HasBudget

`func (o *RoutineCreate) HasBudget() bool`

HasBudget returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


