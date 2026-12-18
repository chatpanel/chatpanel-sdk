# TaskChoice

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Choice** | **string** |  | 
**Label** | **string** | The card&#39;s words: I&#39;m done, Skip, Allow, Deny, Reply, Stop task. | 

## Methods

### NewTaskChoice

`func NewTaskChoice(choice string, label string, ) *TaskChoice`

NewTaskChoice instantiates a new TaskChoice object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTaskChoiceWithDefaults

`func NewTaskChoiceWithDefaults() *TaskChoice`

NewTaskChoiceWithDefaults instantiates a new TaskChoice object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetChoice

`func (o *TaskChoice) GetChoice() string`

GetChoice returns the Choice field if non-nil, zero value otherwise.

### GetChoiceOk

`func (o *TaskChoice) GetChoiceOk() (*string, bool)`

GetChoiceOk returns a tuple with the Choice field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChoice

`func (o *TaskChoice) SetChoice(v string)`

SetChoice sets Choice field to given value.


### GetLabel

`func (o *TaskChoice) GetLabel() string`

GetLabel returns the Label field if non-nil, zero value otherwise.

### GetLabelOk

`func (o *TaskChoice) GetLabelOk() (*string, bool)`

GetLabelOk returns a tuple with the Label field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLabel

`func (o *TaskChoice) SetLabel(v string)`

SetLabel sets Label field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


