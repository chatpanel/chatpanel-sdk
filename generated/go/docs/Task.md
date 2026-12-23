# Task

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Goal** | **string** |  | 
**Title** | Pointer to **string** |  | [optional] 
**Status** | [**TaskStatus**](TaskStatus.md) |  | 
**Result** | Pointer to **string** |  | [optional] 
**Reason** | Pointer to **string** |  | [optional] 
**Approvals** | Pointer to [**TaskApprovals**](TaskApprovals.md) |  | [optional] [default to ASK]
**Browser** | Pointer to [**TaskBrowser**](TaskBrowser.md) |  | [optional] [default to SEPARATE]
**Sources** | Pointer to **string** | Whose material the whole task answers from, since gateway 0.247.0 (&#x60;takes&#x60; lists &#x60;sources&#x60;): &#x60;mine-only&#x60; closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; &#x60;mine-first&#x60; looks in the person&#39;s material first; &#x60;web-first&#x60; leads with the web. Absent or empty: the person&#39;s setting, as it stands while the task runs. A caller other than the person&#39;s own client can only narrow it to &#x60;mine-only&#x60;, and a value that is not one of the three reads as &#x60;mine-only&#x60;. When it is absent the &#x60;x-chatpanel-sources&#x60; header of the request is read instead. | [optional] 
**Log** | [**[]TaskLogLine**](TaskLogLine.md) |  | 
**Turns** | Pointer to [**[]TaskTurnsInner**](TaskTurnsInner.md) | Gateway 0.228.0+: the exchanges before the one now, oldest first. &#x60;goal&#x60; stays the first request and &#x60;result&#x60; the latest answer. | [optional] 
**Ask** | Pointer to [**TaskAsk**](TaskAsk.md) |  | [optional] 
**Summary** | Pointer to [**TaskSummary**](TaskSummary.md) |  | [optional] 

## Methods

### NewTask

`func NewTask(id string, goal string, status TaskStatus, log []TaskLogLine, ) *Task`

NewTask instantiates a new Task object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTaskWithDefaults

`func NewTaskWithDefaults() *Task`

NewTaskWithDefaults instantiates a new Task object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *Task) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *Task) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *Task) SetId(v string)`

SetId sets Id field to given value.


### GetGoal

`func (o *Task) GetGoal() string`

GetGoal returns the Goal field if non-nil, zero value otherwise.

### GetGoalOk

`func (o *Task) GetGoalOk() (*string, bool)`

GetGoalOk returns a tuple with the Goal field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGoal

`func (o *Task) SetGoal(v string)`

SetGoal sets Goal field to given value.


### GetTitle

`func (o *Task) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *Task) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *Task) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *Task) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetStatus

`func (o *Task) GetStatus() TaskStatus`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *Task) GetStatusOk() (*TaskStatus, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *Task) SetStatus(v TaskStatus)`

SetStatus sets Status field to given value.


### GetResult

`func (o *Task) GetResult() string`

GetResult returns the Result field if non-nil, zero value otherwise.

### GetResultOk

`func (o *Task) GetResultOk() (*string, bool)`

GetResultOk returns a tuple with the Result field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetResult

`func (o *Task) SetResult(v string)`

SetResult sets Result field to given value.

### HasResult

`func (o *Task) HasResult() bool`

HasResult returns a boolean if a field has been set.

### GetReason

`func (o *Task) GetReason() string`

GetReason returns the Reason field if non-nil, zero value otherwise.

### GetReasonOk

`func (o *Task) GetReasonOk() (*string, bool)`

GetReasonOk returns a tuple with the Reason field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReason

`func (o *Task) SetReason(v string)`

SetReason sets Reason field to given value.

### HasReason

`func (o *Task) HasReason() bool`

HasReason returns a boolean if a field has been set.

### GetApprovals

`func (o *Task) GetApprovals() TaskApprovals`

GetApprovals returns the Approvals field if non-nil, zero value otherwise.

### GetApprovalsOk

`func (o *Task) GetApprovalsOk() (*TaskApprovals, bool)`

GetApprovalsOk returns a tuple with the Approvals field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApprovals

`func (o *Task) SetApprovals(v TaskApprovals)`

SetApprovals sets Approvals field to given value.

### HasApprovals

`func (o *Task) HasApprovals() bool`

HasApprovals returns a boolean if a field has been set.

### GetBrowser

`func (o *Task) GetBrowser() TaskBrowser`

GetBrowser returns the Browser field if non-nil, zero value otherwise.

### GetBrowserOk

`func (o *Task) GetBrowserOk() (*TaskBrowser, bool)`

GetBrowserOk returns a tuple with the Browser field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBrowser

`func (o *Task) SetBrowser(v TaskBrowser)`

SetBrowser sets Browser field to given value.

### HasBrowser

`func (o *Task) HasBrowser() bool`

HasBrowser returns a boolean if a field has been set.

### GetSources

`func (o *Task) GetSources() string`

GetSources returns the Sources field if non-nil, zero value otherwise.

### GetSourcesOk

`func (o *Task) GetSourcesOk() (*string, bool)`

GetSourcesOk returns a tuple with the Sources field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSources

`func (o *Task) SetSources(v string)`

SetSources sets Sources field to given value.

### HasSources

`func (o *Task) HasSources() bool`

HasSources returns a boolean if a field has been set.

### GetLog

`func (o *Task) GetLog() []TaskLogLine`

GetLog returns the Log field if non-nil, zero value otherwise.

### GetLogOk

`func (o *Task) GetLogOk() (*[]TaskLogLine, bool)`

GetLogOk returns a tuple with the Log field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLog

`func (o *Task) SetLog(v []TaskLogLine)`

SetLog sets Log field to given value.


### GetTurns

`func (o *Task) GetTurns() []TaskTurnsInner`

GetTurns returns the Turns field if non-nil, zero value otherwise.

### GetTurnsOk

`func (o *Task) GetTurnsOk() (*[]TaskTurnsInner, bool)`

GetTurnsOk returns a tuple with the Turns field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTurns

`func (o *Task) SetTurns(v []TaskTurnsInner)`

SetTurns sets Turns field to given value.

### HasTurns

`func (o *Task) HasTurns() bool`

HasTurns returns a boolean if a field has been set.

### GetAsk

`func (o *Task) GetAsk() TaskAsk`

GetAsk returns the Ask field if non-nil, zero value otherwise.

### GetAskOk

`func (o *Task) GetAskOk() (*TaskAsk, bool)`

GetAskOk returns a tuple with the Ask field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAsk

`func (o *Task) SetAsk(v TaskAsk)`

SetAsk sets Ask field to given value.

### HasAsk

`func (o *Task) HasAsk() bool`

HasAsk returns a boolean if a field has been set.

### GetSummary

`func (o *Task) GetSummary() TaskSummary`

GetSummary returns the Summary field if non-nil, zero value otherwise.

### GetSummaryOk

`func (o *Task) GetSummaryOk() (*TaskSummary, bool)`

GetSummaryOk returns a tuple with the Summary field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSummary

`func (o *Task) SetSummary(v TaskSummary)`

SetSummary sets Summary field to given value.

### HasSummary

`func (o *Task) HasSummary() bool`

HasSummary returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


