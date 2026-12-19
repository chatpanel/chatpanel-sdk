# TasksStreamEvent

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Type** | **string** | &#x60;text&#x60; (gateway 0.191.0+) is what a running task&#39;s model is writing now — live, never stored; skip it if you only need moves. | 
**At** | Pointer to **int64** | On &#x60;hello&#x60;. | [optional] 
**Id** | Pointer to **string** | The task that changed | [optional] 
**Removed** | Pointer to **bool** |  | [optional] 
**Text** | Pointer to **string** | On &#x60;text&#x60;: the words so far in the model&#39;s current reply — its narration, or the answer it is writing. Each frame replaces the last. | [optional] 

## Methods

### NewTasksStreamEvent

`func NewTasksStreamEvent(type_ string, ) *TasksStreamEvent`

NewTasksStreamEvent instantiates a new TasksStreamEvent object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTasksStreamEventWithDefaults

`func NewTasksStreamEventWithDefaults() *TasksStreamEvent`

NewTasksStreamEventWithDefaults instantiates a new TasksStreamEvent object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetType

`func (o *TasksStreamEvent) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *TasksStreamEvent) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *TasksStreamEvent) SetType(v string)`

SetType sets Type field to given value.


### GetAt

`func (o *TasksStreamEvent) GetAt() int64`

GetAt returns the At field if non-nil, zero value otherwise.

### GetAtOk

`func (o *TasksStreamEvent) GetAtOk() (*int64, bool)`

GetAtOk returns a tuple with the At field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAt

`func (o *TasksStreamEvent) SetAt(v int64)`

SetAt sets At field to given value.

### HasAt

`func (o *TasksStreamEvent) HasAt() bool`

HasAt returns a boolean if a field has been set.

### GetId

`func (o *TasksStreamEvent) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *TasksStreamEvent) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *TasksStreamEvent) SetId(v string)`

SetId sets Id field to given value.

### HasId

`func (o *TasksStreamEvent) HasId() bool`

HasId returns a boolean if a field has been set.

### GetRemoved

`func (o *TasksStreamEvent) GetRemoved() bool`

GetRemoved returns the Removed field if non-nil, zero value otherwise.

### GetRemovedOk

`func (o *TasksStreamEvent) GetRemovedOk() (*bool, bool)`

GetRemovedOk returns a tuple with the Removed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRemoved

`func (o *TasksStreamEvent) SetRemoved(v bool)`

SetRemoved sets Removed field to given value.

### HasRemoved

`func (o *TasksStreamEvent) HasRemoved() bool`

HasRemoved returns a boolean if a field has been set.

### GetText

`func (o *TasksStreamEvent) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *TasksStreamEvent) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *TasksStreamEvent) SetText(v string)`

SetText sets Text field to given value.

### HasText

`func (o *TasksStreamEvent) HasText() bool`

HasText returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


