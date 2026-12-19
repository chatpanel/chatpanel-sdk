# TasksAnswerRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**NeedId** | **string** |  | 
**Choice** | **string** |  | 
**Text** | Pointer to **string** |  | [optional] 
**Via** | Pointer to **string** | The answer came from a chat app; see above. | [optional] 

## Methods

### NewTasksAnswerRequest

`func NewTasksAnswerRequest(needId string, choice string, ) *TasksAnswerRequest`

NewTasksAnswerRequest instantiates a new TasksAnswerRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTasksAnswerRequestWithDefaults

`func NewTasksAnswerRequestWithDefaults() *TasksAnswerRequest`

NewTasksAnswerRequestWithDefaults instantiates a new TasksAnswerRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetNeedId

`func (o *TasksAnswerRequest) GetNeedId() string`

GetNeedId returns the NeedId field if non-nil, zero value otherwise.

### GetNeedIdOk

`func (o *TasksAnswerRequest) GetNeedIdOk() (*string, bool)`

GetNeedIdOk returns a tuple with the NeedId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNeedId

`func (o *TasksAnswerRequest) SetNeedId(v string)`

SetNeedId sets NeedId field to given value.


### GetChoice

`func (o *TasksAnswerRequest) GetChoice() string`

GetChoice returns the Choice field if non-nil, zero value otherwise.

### GetChoiceOk

`func (o *TasksAnswerRequest) GetChoiceOk() (*string, bool)`

GetChoiceOk returns a tuple with the Choice field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChoice

`func (o *TasksAnswerRequest) SetChoice(v string)`

SetChoice sets Choice field to given value.


### GetText

`func (o *TasksAnswerRequest) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *TasksAnswerRequest) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *TasksAnswerRequest) SetText(v string)`

SetText sets Text field to given value.

### HasText

`func (o *TasksAnswerRequest) HasText() bool`

HasText returns a boolean if a field has been set.

### GetVia

`func (o *TasksAnswerRequest) GetVia() string`

GetVia returns the Via field if non-nil, zero value otherwise.

### GetViaOk

`func (o *TasksAnswerRequest) GetViaOk() (*string, bool)`

GetViaOk returns a tuple with the Via field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVia

`func (o *TasksAnswerRequest) SetVia(v string)`

SetVia sets Via field to given value.

### HasVia

`func (o *TasksAnswerRequest) HasVia() bool`

HasVia returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


