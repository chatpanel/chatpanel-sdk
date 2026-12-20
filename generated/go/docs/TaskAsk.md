# TaskAsk

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Text** | Pointer to **string** |  | [optional] 
**At** | Pointer to **int64** |  | [optional] 
**From** | Pointer to **int32** | The log line this turn began at. | [optional] 

## Methods

### NewTaskAsk

`func NewTaskAsk() *TaskAsk`

NewTaskAsk instantiates a new TaskAsk object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTaskAskWithDefaults

`func NewTaskAskWithDefaults() *TaskAsk`

NewTaskAskWithDefaults instantiates a new TaskAsk object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetText

`func (o *TaskAsk) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *TaskAsk) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *TaskAsk) SetText(v string)`

SetText sets Text field to given value.

### HasText

`func (o *TaskAsk) HasText() bool`

HasText returns a boolean if a field has been set.

### GetAt

`func (o *TaskAsk) GetAt() int64`

GetAt returns the At field if non-nil, zero value otherwise.

### GetAtOk

`func (o *TaskAsk) GetAtOk() (*int64, bool)`

GetAtOk returns a tuple with the At field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAt

`func (o *TaskAsk) SetAt(v int64)`

SetAt sets At field to given value.

### HasAt

`func (o *TaskAsk) HasAt() bool`

HasAt returns a boolean if a field has been set.

### GetFrom

`func (o *TaskAsk) GetFrom() int32`

GetFrom returns the From field if non-nil, zero value otherwise.

### GetFromOk

`func (o *TaskAsk) GetFromOk() (*int32, bool)`

GetFromOk returns a tuple with the From field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFrom

`func (o *TaskAsk) SetFrom(v int32)`

SetFrom sets From field to given value.

### HasFrom

`func (o *TaskAsk) HasFrom() bool`

HasFrom returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


