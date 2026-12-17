# KbAddRunning

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Running** | **bool** |  | 
**Message** | **string** | How far it is, as a sentence to pass on. | 
**Progress** | Pointer to [**VideoProgress**](VideoProgress.md) |  | [optional] 
**Added** | **[]map[string]interface{}** | Empty: nothing has been added yet. | 
**Skipped** | Pointer to **[]map[string]interface{}** |  | [optional] 

## Methods

### NewKbAddRunning

`func NewKbAddRunning(running bool, message string, added []map[string]interface{}, ) *KbAddRunning`

NewKbAddRunning instantiates a new KbAddRunning object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbAddRunningWithDefaults

`func NewKbAddRunningWithDefaults() *KbAddRunning`

NewKbAddRunningWithDefaults instantiates a new KbAddRunning object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetRunning

`func (o *KbAddRunning) GetRunning() bool`

GetRunning returns the Running field if non-nil, zero value otherwise.

### GetRunningOk

`func (o *KbAddRunning) GetRunningOk() (*bool, bool)`

GetRunningOk returns a tuple with the Running field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRunning

`func (o *KbAddRunning) SetRunning(v bool)`

SetRunning sets Running field to given value.


### GetMessage

`func (o *KbAddRunning) GetMessage() string`

GetMessage returns the Message field if non-nil, zero value otherwise.

### GetMessageOk

`func (o *KbAddRunning) GetMessageOk() (*string, bool)`

GetMessageOk returns a tuple with the Message field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMessage

`func (o *KbAddRunning) SetMessage(v string)`

SetMessage sets Message field to given value.


### GetProgress

`func (o *KbAddRunning) GetProgress() VideoProgress`

GetProgress returns the Progress field if non-nil, zero value otherwise.

### GetProgressOk

`func (o *KbAddRunning) GetProgressOk() (*VideoProgress, bool)`

GetProgressOk returns a tuple with the Progress field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProgress

`func (o *KbAddRunning) SetProgress(v VideoProgress)`

SetProgress sets Progress field to given value.

### HasProgress

`func (o *KbAddRunning) HasProgress() bool`

HasProgress returns a boolean if a field has been set.

### GetAdded

`func (o *KbAddRunning) GetAdded() []map[string]interface{}`

GetAdded returns the Added field if non-nil, zero value otherwise.

### GetAddedOk

`func (o *KbAddRunning) GetAddedOk() (*[]map[string]interface{}, bool)`

GetAddedOk returns a tuple with the Added field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAdded

`func (o *KbAddRunning) SetAdded(v []map[string]interface{})`

SetAdded sets Added field to given value.


### GetSkipped

`func (o *KbAddRunning) GetSkipped() []map[string]interface{}`

GetSkipped returns the Skipped field if non-nil, zero value otherwise.

### GetSkippedOk

`func (o *KbAddRunning) GetSkippedOk() (*[]map[string]interface{}, bool)`

GetSkippedOk returns a tuple with the Skipped field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSkipped

`func (o *KbAddRunning) SetSkipped(v []map[string]interface{})`

SetSkipped sets Skipped field to given value.

### HasSkipped

`func (o *KbAddRunning) HasSkipped() bool`

HasSkipped returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


